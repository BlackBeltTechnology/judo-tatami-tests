import { test } from '@playwright/test';
import { mkdirSync, writeFileSync } from 'node:fs';
import { dirname, resolve } from 'node:path';

/**
 * Measures how expensive a breakpoint crossing is in the generated React frontend,
 * so the old and the new judo-ui-react-template drawer logic can be compared.
 *
 * Self-contained on purpose: no imports from ../helpers, because the generated
 * models/DebateTest/.gitignore only un-ignores playwright/tests/**, so a helper file
 * next to it would not be tracked.
 *
 * Background (JNG-6416): the drawer state in
 * `actor/src/layout/Drawer/index.tsx.hbs` used to be decided by a partial 5x5 if/else
 * chain over (previous, current) breakpoint pairs. Unmatched pairs kept the previous
 * `miniDrawer`, and that flag means two different things -- "permanent drawer collapsed
 * to the mini rail" at md/lg/xl, but "temporary overlay drawer closed" at xs. So a
 * value written under one meaning could latch into a breakpoint reading it under the
 * other; `sm -> xs` opened the overlay with no user action and could strand the MUI
 * Modal in an `exited` state, wedging the main thread. It is now a three-tier rule
 * (compact = xs|sm, medium = md, wide = lg|xl) plus a render-time guard.
 *
 * This test asserts NOTHING about the resulting layout -- it must run unchanged against
 * both templates, and the drawer carries no data-testid. It measures cost only.
 *
 * Run it (against whichever build is currently deployed):
 *
 *   cd models/DebateTest/application/e2e/debate_test__actor/playwright
 *   PERF_ARM=old pnpm exec playwright test tests/DrawerResizePerf.spec.ts --reporter=list
 *
 * Then deploy the other template version and run it again with PERF_ARM=new, and diff:
 *
 *   node ../../../../../../compare-drawer-resize-perf.mjs \
 *     perf-results/old.json perf-results/new.json > perf-results/comparison.md
 *
 * Env: PERF_ARM (result file name, default 'unlabelled'), PERF_VERSION (provenance),
 *      PERF_ITERATIONS (default 5), PERF_OUT_DIR (default <playwright>/perf-results).
 */

const ARM = process.env.PERF_ARM || 'unlabelled';
const VERSION = process.env.PERF_VERSION || 'unknown';
const ITERATIONS = Number(process.env.PERF_ITERATIONS || 5);
const OUT_DIR = process.env.PERF_OUT_DIR || resolve(__dirname, '..', 'perf-results');

/** Frame budget at 60fps, in milliseconds. */
const FRAME_BUDGET_MS = 1000 / 60;
/** A frame counts as dropped once it overruns the budget by half again. */
const DROPPED_FRAME_THRESHOLD_MS = FRAME_BUDGET_MS * 1.5;
/** Period of the main-thread heartbeat. */
const PING_PERIOD_MS = 16;
/** No DOM mutation for this long means the step has settled. */
const QUIESCENCE_MS = 200;
/** Give up waiting for quiescence after this long and record settled=false. */
const SETTLE_TIMEOUT_MS = 5000;

interface Breakpoint {
    label: string;
    width: number;
    height: number;
}

/**
 * One width per MUI breakpoint band as used by `useLayoutHelper`
 * (xs < 600 <= sm < 900 <= md < 1200 <= lg < 1536 <= xl).
 */
const LADDER: Breakpoint[] = [
    { label: 'xl', width: 1920, height: 1080 },
    { label: 'lg', width: 1440, height: 900 },
    { label: 'md', width: 1024, height: 800 },
    { label: 'sm', width: 800, height: 800 },
    { label: 'xs', width: 500, height: 800 },
];

/** Walk down (shrinking) then back up, so both crossing directions are sampled. */
const WALK: Breakpoint[] = [...LADDER, ...[...LADDER].reverse().slice(1)];

interface StepSample {
    label: string;
    width: number;
    height: number;
    iteration: number;
    direction: 'shrink' | 'grow';
    /** Viewport change -> DOM mutation-free for QUIESCENCE_MS. */
    settleMs: number;
    /** False if quiescence was never reached in SETTLE_TIMEOUT_MS -- itself a finding. */
    settled: boolean;
    longTasks: number;
    totalBlockingMs: number;
    cls: number;
    droppedFrames: number;
    maxFrameGapMs: number;
    /**
     * Longest gap in the heartbeat. The most direct freeze signal: a wedged main
     * thread cannot service the interval, so the gap balloons past its period.
     */
    maxPingGapMs: number;
}

declare global {
    interface Window {
        __resizePerf?: {
            longTasks: number;
            totalBlockingMs: number;
            cls: number;
            frameGaps: number[];
            pingGaps: number[];
            lastMutationAt: number;
            stop: () => void;
        };
    }
}

function round(value: number, digits = 1): number {
    const factor = 10 ** digits;
    return Math.round(value * factor) / factor;
}

test.describe('Drawer resize performance', () => {
    // A full ladder walk per iteration is slow; give the whole spec room.
    test.setTimeout(10 * 60 * 1000);

    // Keep this title a plain single-quoted literal: refresh-playwright-test.sh greps
    // for exactly that shape when it regenerates PlaywrightTests.md.
    test('Measure breakpoint-crossing cost while shrinking and growing', async ({ page }) => {
        const samples: StepSample[] = [];

        await page.goto('', { waitUntil: 'networkidle' });
        // Wait for the layout shell, not for data: the drawer is what we measure.
        await page.locator('nav[aria-label="mailbox folders"]').first().waitFor({ state: 'attached' });

        /** Install the collectors. Runs before every step so each step reports its own window. */
        const startStep = async (): Promise<void> => {
            await page.evaluate(({ pingPeriodMs }) => {
                window.__resizePerf?.stop();

                const state: NonNullable<Window['__resizePerf']> = {
                    longTasks: 0,
                    totalBlockingMs: 0,
                    cls: 0,
                    frameGaps: [],
                    pingGaps: [],
                    lastMutationAt: performance.now(),
                    stop: () => {},
                };

                const observers: PerformanceObserver[] = [];
                const observe = (type: string, cb: PerformanceObserverCallback) => {
                    try {
                        const observer = new PerformanceObserver(cb);
                        observer.observe({ type, buffered: false } as PerformanceObserverInit);
                        observers.push(observer);
                    } catch {
                        // Entry type unsupported here; the metric stays at zero.
                    }
                };

                observe('longtask', (list) => {
                    for (const entry of list.getEntries()) {
                        state.longTasks += 1;
                        state.totalBlockingMs += Math.max(0, entry.duration - 50);
                    }
                });

                observe('layout-shift', (list) => {
                    for (const entry of list.getEntries() as any[]) {
                        if (!entry.hadRecentInput) {
                            state.cls += entry.value;
                        }
                    }
                });

                const mutationObserver = new MutationObserver(() => {
                    state.lastMutationAt = performance.now();
                });
                mutationObserver.observe(document.body, { childList: true, subtree: true, attributes: true });

                let running = true;
                let lastFrameAt = performance.now();
                const onFrame = () => {
                    if (!running) {
                        return;
                    }
                    const now = performance.now();
                    state.frameGaps.push(now - lastFrameAt);
                    lastFrameAt = now;
                    requestAnimationFrame(onFrame);
                };
                requestAnimationFrame(onFrame);

                let lastPingAt = performance.now();
                const pingTimer = setInterval(() => {
                    const now = performance.now();
                    state.pingGaps.push(now - lastPingAt);
                    lastPingAt = now;
                }, pingPeriodMs);

                state.stop = () => {
                    running = false;
                    clearInterval(pingTimer);
                    mutationObserver.disconnect();
                    observers.forEach((observer) => observer.disconnect());
                };

                window.__resizePerf = state;
            }, { pingPeriodMs: PING_PERIOD_MS });
        };

        for (let iteration = 1; iteration <= ITERATIONS; iteration += 1) {
            // Re-enter the widest breakpoint so every iteration walks the same
            // sequence of tier crossings from the same starting tier.
            await page.setViewportSize({ width: LADDER[0].width, height: LADDER[0].height });
            await page.waitForTimeout(500);

            let previousWidth = LADDER[0].width;

            for (const breakpoint of WALK) {
                const shrinking = breakpoint.width <= previousWidth;
                previousWidth = breakpoint.width;

                await startStep();

                const startedAt = Date.now();
                await page.setViewportSize({ width: breakpoint.width, height: breakpoint.height });

                const settled = await page
                    .waitForFunction(
                        ({ quiescenceMs }) => {
                            const state = window.__resizePerf;
                            return state ? performance.now() - state.lastMutationAt > quiescenceMs : false;
                        },
                        { quiescenceMs: QUIESCENCE_MS },
                        { timeout: SETTLE_TIMEOUT_MS, polling: 50 },
                    )
                    .then(() => true)
                    .catch(() => false);
                const settleMs = Date.now() - startedAt;

                const collected = await page.evaluate(({ droppedFrameThresholdMs }) => {
                    const state = window.__resizePerf;
                    if (!state) {
                        return null;
                    }
                    state.stop();
                    return {
                        longTasks: state.longTasks,
                        totalBlockingMs: state.totalBlockingMs,
                        cls: state.cls,
                        droppedFrames: state.frameGaps.filter((gap) => gap > droppedFrameThresholdMs).length,
                        maxFrameGapMs: state.frameGaps.length ? Math.max(...state.frameGaps) : 0,
                        maxPingGapMs: state.pingGaps.length ? Math.max(...state.pingGaps) : 0,
                    };
                }, { droppedFrameThresholdMs: DROPPED_FRAME_THRESHOLD_MS });

                samples.push({
                    label: breakpoint.label,
                    width: breakpoint.width,
                    height: breakpoint.height,
                    iteration,
                    direction: shrinking ? 'shrink' : 'grow',
                    settleMs,
                    settled,
                    longTasks: collected?.longTasks ?? 0,
                    totalBlockingMs: round(collected?.totalBlockingMs ?? 0),
                    cls: round(collected?.cls ?? 0, 4),
                    droppedFrames: collected?.droppedFrames ?? 0,
                    maxFrameGapMs: round(collected?.maxFrameGapMs ?? 0),
                    maxPingGapMs: round(collected?.maxPingGapMs ?? 0),
                });
            }
        }

        const outFile = resolve(OUT_DIR, `${ARM}.json`);
        mkdirSync(dirname(outFile), { recursive: true });
        writeFileSync(
            outFile,
            `${JSON.stringify(
                { arm: ARM, templateVersion: VERSION, recordedAt: new Date().toISOString(), iterations: ITERATIONS, samples },
                null,
                2,
            )}\n`,
            'utf8',
        );

        // Surface the unsettled steps in the report: a step that never reached
        // quiescence is the freeze this change was about.
        const unsettled = samples.filter((sample) => !sample.settled).length;
        test.info().annotations.push({
            type: 'perf',
            description: `arm=${ARM} version=${VERSION} samples=${samples.length} unsettled=${unsettled} out=${outFile}`,
        });
    });
});
