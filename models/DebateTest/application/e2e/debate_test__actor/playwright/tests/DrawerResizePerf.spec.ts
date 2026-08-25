import { test, type CDPSession, type Page } from '@playwright/test';
import { mkdirSync, writeFileSync } from 'node:fs';
import { dirname, resolve } from 'node:path';

/**
 * Detailed A/B performance harness for the JNG-6416 drawer-tier change in
 * judo-ui-react-template. Measures the cost of a breakpoint crossing so the old
 * transition-chain template and the new tier-rule template can be compared.
 *
 * Self-contained on purpose: no imports from ../helpers, because the generated
 * models/DebateTest/.gitignore only un-ignores playwright/tests/**.
 *
 * Background (JNG-6416): drawer state used to be decided by a partial 5x5 if/else chain
 * over (previous, current) breakpoint pairs, where unmatched pairs kept the previous
 * `miniDrawer`. That flag means "permanent drawer collapsed" at md/lg/xl but "overlay
 * drawer closed" at xs, so a value written under one meaning could latch into a
 * breakpoint reading it under the other. It is now a three-tier rule
 * (compact = xs|sm, medium = md, wide = lg|xl) plus a render-time guard.
 *
 * Asserts NOTHING about layout: it must run unchanged against both templates, and the
 * drawer carries no data-testid. It measures cost only.
 *
 * WHY CPU THROTTLING: on an unthrottled machine both arms register zero long tasks and
 * zero blocking time, so the harness bottoms out and cannot discriminate. Each ladder is
 * therefore walked once per CPU throttle rate; the throttled pass is where a real
 * difference would show up.
 *
 * Three phases:
 *   1. ladder  - 9 breakpoint crossings (down then up), per throttle rate, N iterations
 *   2. stress  - rapid oscillation across the sm<->xs tier boundary, no settle wait
 *   3. leak    - node / heap / listener growth measured across the whole run
 *
 * Env: PERF_ARM (result file name), PERF_VERSION (provenance), PERF_ITERATIONS (default 5),
 *      PERF_THROTTLES (comma list, default "1,4"), PERF_STRESS_CYCLES (default 24),
 *      PERF_OUT_DIR (default <playwright>/perf-results).
 */

const ARM = process.env.PERF_ARM || 'unlabelled';
const VERSION = process.env.PERF_VERSION || 'unknown';
const ITERATIONS = Number(process.env.PERF_ITERATIONS || 5);
const THROTTLES = (process.env.PERF_THROTTLES || '1,4')
    .split(',')
    .map((t) => Number(t.trim()))
    .filter((t) => Number.isFinite(t) && t >= 1);
const STRESS_CYCLES = Number(process.env.PERF_STRESS_CYCLES || 24);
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
const SETTLE_TIMEOUT_MS = 8000;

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

/** Raw in-page collector output. */
interface Collected {
    longTasks: number;
    totalBlockingMs: number;
    maxLongTaskMs: number;
    cls: number;
    frameGaps: number[];
    pingGaps: number[];
    mutationRecords: number;
    nodesAdded: number;
    nodesRemoved: number;
}

/** Chrome DevTools Protocol counters, deltas over one step. */
interface CdpDelta {
    scriptMs: number;
    layoutMs: number;
    recalcStyleMs: number;
    taskMs: number;
    layoutCount: number;
    recalcStyleCount: number;
}

interface Distribution {
    p50: number;
    p95: number;
    p99: number;
    max: number;
}

interface StepSample {
    phase: 'ladder';
    throttle: number;
    iteration: number;
    label: string;
    width: number;
    direction: 'shrink' | 'grow';
    settleMs: number;
    settled: boolean;
    longTasks: number;
    totalBlockingMs: number;
    maxLongTaskMs: number;
    cls: number;
    frame: Distribution & { dropped: number };
    /** Heartbeat gaps. The most direct freeze signal: a wedged main thread cannot service it. */
    ping: Distribution & { over32: number; over50: number };
    mutationRecords: number;
    nodesAdded: number;
    nodesRemoved: number;
    cdp: CdpDelta;
    nodes: number;
    jsHeapMB: number;
    listeners: number;
}

interface StressResult {
    throttle: number;
    cycles: number;
    /** Wall time for the whole oscillation burst. */
    burstMs: number;
    /** Time to reach quiescence after the burst stopped. */
    recoveryMs: number;
    recovered: boolean;
    ping: Distribution & { over32: number; over50: number };
    frame: Distribution & { dropped: number };
    longTasks: number;
    totalBlockingMs: number;
    cdp: CdpDelta;
}

interface LeakResult {
    nodesBefore: number;
    nodesAfter: number;
    nodesDelta: number;
    jsHeapMBBefore: number;
    jsHeapMBAfter: number;
    jsHeapMBDelta: number;
    listenersBefore: number;
    listenersAfter: number;
    listenersDelta: number;
}

declare global {
    interface Window {
        __resizePerf?: {
            longTasks: number;
            totalBlockingMs: number;
            maxLongTaskMs: number;
            cls: number;
            frameGaps: number[];
            pingGaps: number[];
            mutationRecords: number;
            nodesAdded: number;
            nodesRemoved: number;
            lastMutationAt: number;
            stop: () => void;
        };
    }
}

function round(value: number, digits = 1): number {
    const factor = 10 ** digits;
    return Math.round(value * factor) / factor;
}

/** Nearest-rank percentile; interpolation would imply precision these samples lack. */
function pct(values: number[], p: number): number {
    if (values.length === 0) {
        return 0;
    }
    const sorted = [...values].sort((a, b) => a - b);
    const index = Math.min(sorted.length - 1, Math.max(0, Math.ceil((p / 100) * sorted.length) - 1));
    return sorted[index];
}

function distribution(values: number[]): Distribution {
    return {
        p50: round(pct(values, 50)),
        p95: round(pct(values, 95)),
        p99: round(pct(values, 99)),
        max: round(values.length ? Math.max(...values) : 0),
    };
}

/** Install the in-page collectors. Runs before every step so each step reports its own window. */
async function startCollectors(page: Page): Promise<void> {
    await page.evaluate(({ pingPeriodMs }) => {
        window.__resizePerf?.stop();

        const state: NonNullable<Window['__resizePerf']> = {
            longTasks: 0,
            totalBlockingMs: 0,
            maxLongTaskMs: 0,
            cls: 0,
            frameGaps: [],
            pingGaps: [],
            mutationRecords: 0,
            nodesAdded: 0,
            nodesRemoved: 0,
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
                state.maxLongTaskMs = Math.max(state.maxLongTaskMs, entry.duration);
            }
        });

        observe('layout-shift', (list) => {
            for (const entry of list.getEntries() as any[]) {
                if (!entry.hadRecentInput) {
                    state.cls += entry.value;
                }
            }
        });

        const mutationObserver = new MutationObserver((records) => {
            state.lastMutationAt = performance.now();
            state.mutationRecords += records.length;
            for (const record of records) {
                state.nodesAdded += record.addedNodes.length;
                state.nodesRemoved += record.removedNodes.length;
            }
        });
        mutationObserver.observe(document.body, {
            childList: true,
            subtree: true,
            attributes: true,
        });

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
}

async function stopCollectors(page: Page): Promise<Collected> {
    const collected = await page.evaluate(() => {
        const state = window.__resizePerf;
        if (!state) {
            return null;
        }
        state.stop();
        return {
            longTasks: state.longTasks,
            totalBlockingMs: state.totalBlockingMs,
            maxLongTaskMs: state.maxLongTaskMs,
            cls: state.cls,
            frameGaps: state.frameGaps,
            pingGaps: state.pingGaps,
            mutationRecords: state.mutationRecords,
            nodesAdded: state.nodesAdded,
            nodesRemoved: state.nodesRemoved,
        };
    });
    return (
        collected ?? {
            longTasks: 0,
            totalBlockingMs: 0,
            maxLongTaskMs: 0,
            cls: 0,
            frameGaps: [],
            pingGaps: [],
            mutationRecords: 0,
            nodesAdded: 0,
            nodesRemoved: 0,
        }
    );
}

/** Wait until the DOM has been mutation-free for QUIESCENCE_MS. False on timeout. */
async function waitForQuiescence(page: Page, timeout = SETTLE_TIMEOUT_MS): Promise<boolean> {
    return page
        .waitForFunction(
            ({ quiescenceMs }) => {
                const state = window.__resizePerf;
                return state ? performance.now() - state.lastMutationAt > quiescenceMs : false;
            },
            { quiescenceMs: QUIESCENCE_MS },
            { timeout, polling: 50 },
        )
        .then(() => true)
        .catch(() => false);
}

/** Raw CDP Performance counters. Durations arrive in seconds. */
async function cdpMetrics(client: CDPSession): Promise<Record<string, number>> {
    const result = (await client.send('Performance.getMetrics')) as unknown as {
        metrics: { name: string; value: number }[];
    };
    const out: Record<string, number> = {};
    for (const metric of result.metrics) {
        out[metric.name] = metric.value;
    }
    return out;
}

function cdpDelta(before: Record<string, number>, after: Record<string, number>): CdpDelta {
    const d = (key: string) => (after[key] ?? 0) - (before[key] ?? 0);
    return {
        scriptMs: round(d('ScriptDuration') * 1000, 2),
        layoutMs: round(d('LayoutDuration') * 1000, 2),
        recalcStyleMs: round(d('RecalcStyleDuration') * 1000, 2),
        taskMs: round(d('TaskDuration') * 1000, 2),
        layoutCount: d('LayoutCount'),
        recalcStyleCount: d('RecalcStyleCount'),
    };
}

test.describe('Drawer resize performance', () => {
    // Three phases across several throttle rates; give the whole spec room.
    test.setTimeout(30 * 60 * 1000);

    // Keep this title a plain single-quoted literal: refresh-playwright-test.sh greps
    // for exactly that shape when it regenerates PlaywrightTests.md.
    test('Measure breakpoint-crossing cost while shrinking and growing', async ({ page }) => {
        const samples: StepSample[] = [];
        const stress: StressResult[] = [];

        const client = await page.context().newCDPSession(page);
        await client.send('Performance.enable');

        await page.goto('', { waitUntil: 'networkidle' });
        // Wait for the layout shell, not for data: the drawer is what we measure.
        await page.locator('nav[aria-label="mailbox folders"]').first().waitFor({ state: 'attached' });

        const baseline = await cdpMetrics(client);
        const leakBefore = {
            nodes: baseline.Nodes ?? 0,
            heap: (baseline.JSHeapUsedSize ?? 0) / (1024 * 1024),
            listeners: baseline.JSEventListeners ?? 0,
        };

        for (const throttle of THROTTLES) {
            await client.send('Emulation.setCPUThrottlingRate', { rate: throttle });

            // ---- phase 1: the ladder ----
            for (let iteration = 1; iteration <= ITERATIONS; iteration += 1) {
                // Re-enter the widest breakpoint so every iteration walks the same
                // sequence of tier crossings from the same starting tier.
                await page.setViewportSize({ width: LADDER[0].width, height: LADDER[0].height });
                await page.waitForTimeout(500);

                let previousWidth = LADDER[0].width;

                for (const breakpoint of WALK) {
                    const shrinking = breakpoint.width <= previousWidth;
                    previousWidth = breakpoint.width;

                    await startCollectors(page);
                    const before = await cdpMetrics(client);

                    const startedAt = Date.now();
                    await page.setViewportSize({ width: breakpoint.width, height: breakpoint.height });
                    const settled = await waitForQuiescence(page);
                    const settleMs = Date.now() - startedAt;

                    const after = await cdpMetrics(client);
                    const collected = await stopCollectors(page);

                    samples.push({
                        phase: 'ladder',
                        throttle,
                        iteration,
                        label: breakpoint.label,
                        width: breakpoint.width,
                        direction: shrinking ? 'shrink' : 'grow',
                        settleMs,
                        settled,
                        longTasks: collected.longTasks,
                        totalBlockingMs: round(collected.totalBlockingMs),
                        maxLongTaskMs: round(collected.maxLongTaskMs),
                        cls: round(collected.cls, 4),
                        frame: {
                            ...distribution(collected.frameGaps),
                            dropped: collected.frameGaps.filter((g) => g > DROPPED_FRAME_THRESHOLD_MS).length,
                        },
                        ping: {
                            ...distribution(collected.pingGaps),
                            over32: collected.pingGaps.filter((g) => g > 32).length,
                            over50: collected.pingGaps.filter((g) => g > 50).length,
                        },
                        mutationRecords: collected.mutationRecords,
                        nodesAdded: collected.nodesAdded,
                        nodesRemoved: collected.nodesRemoved,
                        cdp: cdpDelta(before, after),
                        nodes: after.Nodes ?? 0,
                        jsHeapMB: round((after.JSHeapUsedSize ?? 0) / (1024 * 1024), 2),
                        listeners: after.JSEventListeners ?? 0,
                    });
                }
            }

            // ---- phase 2: stress the sm <-> xs tier boundary with no settle wait ----
            const sm = LADDER.find((b) => b.label === 'sm')!;
            const xs = LADDER.find((b) => b.label === 'xs')!;
            await page.setViewportSize({ width: sm.width, height: sm.height });
            await page.waitForTimeout(600);

            await startCollectors(page);
            const stressBefore = await cdpMetrics(client);
            const burstStart = Date.now();
            for (let c = 0; c < STRESS_CYCLES; c += 1) {
                const target = c % 2 === 0 ? xs : sm;
                await page.setViewportSize({ width: target.width, height: target.height });
                // Deliberately short: the point is to interleave crossings faster than
                // the effect + transition can settle.
                await page.waitForTimeout(60);
            }
            const burstMs = Date.now() - burstStart;
            const recoveryStart = Date.now();
            const recovered = await waitForQuiescence(page, 15000);
            const recoveryMs = Date.now() - recoveryStart;
            const stressAfter = await cdpMetrics(client);
            const stressCollected = await stopCollectors(page);

            stress.push({
                throttle,
                cycles: STRESS_CYCLES,
                burstMs,
                recoveryMs,
                recovered,
                ping: {
                    ...distribution(stressCollected.pingGaps),
                    over32: stressCollected.pingGaps.filter((g) => g > 32).length,
                    over50: stressCollected.pingGaps.filter((g) => g > 50).length,
                },
                frame: {
                    ...distribution(stressCollected.frameGaps),
                    dropped: stressCollected.frameGaps.filter((g) => g > DROPPED_FRAME_THRESHOLD_MS).length,
                },
                longTasks: stressCollected.longTasks,
                totalBlockingMs: round(stressCollected.totalBlockingMs),
                cdp: cdpDelta(stressBefore, stressAfter),
            });
        }

        await client.send('Emulation.setCPUThrottlingRate', { rate: 1 });

        // ---- phase 3: leak check over the whole run ----
        // Best-effort GC so the heap delta is not just uncollected garbage.
        await client.send('HeapProfiler.enable').catch(() => undefined);
        await client.send('HeapProfiler.collectGarbage').catch(() => undefined);
        await page.waitForTimeout(1200);
        const finalMetrics = await cdpMetrics(client);
        const leak: LeakResult = {
            nodesBefore: leakBefore.nodes,
            nodesAfter: finalMetrics.Nodes ?? 0,
            nodesDelta: (finalMetrics.Nodes ?? 0) - leakBefore.nodes,
            jsHeapMBBefore: round(leakBefore.heap, 2),
            jsHeapMBAfter: round((finalMetrics.JSHeapUsedSize ?? 0) / (1024 * 1024), 2),
            jsHeapMBDelta: round((finalMetrics.JSHeapUsedSize ?? 0) / (1024 * 1024) - leakBefore.heap, 2),
            listenersBefore: leakBefore.listeners,
            listenersAfter: finalMetrics.JSEventListeners ?? 0,
            listenersDelta: (finalMetrics.JSEventListeners ?? 0) - leakBefore.listeners,
        };

        const outFile = resolve(OUT_DIR, `${ARM}.json`);
        mkdirSync(dirname(outFile), { recursive: true });
        writeFileSync(
            outFile,
            `${JSON.stringify(
                {
                    arm: ARM,
                    templateVersion: VERSION,
                    recordedAt: new Date().toISOString(),
                    iterations: ITERATIONS,
                    throttles: THROTTLES,
                    stressCycles: STRESS_CYCLES,
                    samples,
                    stress,
                    leak,
                },
                null,
                2,
            )}\n`,
            'utf8',
        );

        const unsettled = samples.filter((s) => !s.settled).length;
        test.info().annotations.push({
            type: 'perf',
            description: `arm=${ARM} version=${VERSION} samples=${samples.length} unsettled=${unsettled} throttles=${THROTTLES.join('/')} out=${outFile}`,
        });
    });
});
