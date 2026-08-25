#!/usr/bin/env node
/*
 * Diff two drawer-resize perf runs produced by DrawerResizePerf.spec.ts.
 *
 * Usage:
 *   node compare-drawer-resize-perf.mjs <old.json> <new.json> [> report.md]
 *
 * Emits a markdown report. Every metric is lower-is-better, so a negative delta is an
 * improvement. Results are grouped by CPU throttle rate, because on an unthrottled
 * machine both arms bottom out at zero and only the throttled pass discriminates.
 */

import { readFileSync } from 'node:fs';

/** Metric accessors over a ladder sample. */
const METRICS = [
    { key: 'settleMs', label: 'settle (ms)', get: (s) => s.settleMs },
    { key: 'taskMs', label: 'CDP task (ms)', get: (s) => s.cdp?.taskMs ?? 0 },
    { key: 'scriptMs', label: 'CDP script (ms)', get: (s) => s.cdp?.scriptMs ?? 0 },
    { key: 'layoutMs', label: 'CDP layout (ms)', get: (s) => s.cdp?.layoutMs ?? 0 },
    { key: 'recalcStyleMs', label: 'CDP recalc style (ms)', get: (s) => s.cdp?.recalcStyleMs ?? 0 },
    { key: 'layoutCount', label: 'layout count', get: (s) => s.cdp?.layoutCount ?? 0 },
    { key: 'recalcStyleCount', label: 'recalc style count', get: (s) => s.cdp?.recalcStyleCount ?? 0 },
    { key: 'pingMax', label: 'ping gap max (ms)', get: (s) => s.ping?.max ?? 0 },
    { key: 'pingP99', label: 'ping gap p99 (ms)', get: (s) => s.ping?.p99 ?? 0 },
    { key: 'pingOver32', label: 'ping gaps >32ms', get: (s) => s.ping?.over32 ?? 0 },
    { key: 'pingOver50', label: 'ping gaps >50ms', get: (s) => s.ping?.over50 ?? 0 },
    { key: 'frameMax', label: 'frame gap max (ms)', get: (s) => s.frame?.max ?? 0 },
    { key: 'frameDropped', label: 'dropped frames', get: (s) => s.frame?.dropped ?? 0 },
    { key: 'longTasks', label: 'long tasks', get: (s) => s.longTasks ?? 0 },
    { key: 'totalBlockingMs', label: 'blocking (ms)', get: (s) => s.totalBlockingMs ?? 0 },
    { key: 'mutationRecords', label: 'DOM mutation records', get: (s) => s.mutationRecords ?? 0 },
    { key: 'nodesAdded', label: 'DOM nodes added', get: (s) => s.nodesAdded ?? 0 },
    { key: 'cls', label: 'CLS', get: (s) => s.cls ?? 0, digits: 4 },
];

function die(message) {
    process.stderr.write(`${message}\n`);
    process.exit(1);
}

function load(path) {
    try {
        const run = JSON.parse(readFileSync(path, 'utf8'));
        if (!Array.isArray(run.samples) || run.samples.length === 0) {
            die(`${path}: no samples`);
        }
        return run;
    } catch (error) {
        die(`${path}: ${error.message}`);
    }
}

/** Nearest-rank percentile. */
function pct(values, p) {
    if (values.length === 0) return NaN;
    const sorted = [...values].sort((a, b) => a - b);
    const index = Math.min(sorted.length - 1, Math.max(0, Math.ceil((p / 100) * sorted.length) - 1));
    return sorted[index];
}

function fmt(value, digits = 1) {
    if (value === undefined || value === null || Number.isNaN(value)) return 'n/a';
    return Number.isInteger(value) ? String(value) : value.toFixed(digits);
}

function fmtDelta(a, b, digits = 1) {
    if (Number.isNaN(a) || Number.isNaN(b)) return 'n/a';
    const delta = b - a;
    if (delta === 0) return '0';
    const abs = `${delta > 0 ? '+' : ''}${fmt(delta, digits)}`;
    if (a === 0) return abs;
    const p = Math.round((delta / a) * 100);
    return `${abs} (${p > 0 ? '+' : ''}${p}%)`;
}

const [oldPath, newPath] = process.argv.slice(2);
if (!oldPath || !newPath) die('usage: compare-drawer-resize-perf.mjs <old.json> <new.json>');

const O = load(oldPath);
const N = load(newPath);

const lines = [];
const push = (...l) => lines.push(...l);

push('# Drawer resize performance: OLD vs NEW judo-ui-react-template', '');
push(`- **OLD** \`${O.arm}\` template \`${O.templateVersion}\` — ${O.iterations} iterations, throttles ${(O.throttles || []).join('/')}, recorded ${O.recordedAt}`);
push(`- **NEW** \`${N.arm}\` template \`${N.templateVersion}\` — ${N.iterations} iterations, throttles ${(N.throttles || []).join('/')}, recorded ${N.recordedAt}`);
push('');
push('All metrics are lower-is-better; a negative delta favours NEW.');
push('`ping gap` is the main-thread freeze signal — a 16 ms heartbeat that cannot be');
push('serviced reports the length of the wedge. CDP rows come from');
push('`Performance.getMetrics`, which has sub-millisecond resolution and so can see');
push('differences the 50 ms long-task threshold cannot.');
push('');

const unsettledO = O.samples.filter((s) => !s.settled).length;
const unsettledN = N.samples.filter((s) => !s.settled).length;
push('## Steps that never settled', '');
push(`- OLD: ${unsettledO} / ${O.samples.length}`);
push(`- NEW: ${unsettledN} / ${N.samples.length}`);
push('');

const throttles = [...new Set([...O.samples, ...N.samples].map((s) => s.throttle ?? 1))].sort((a, b) => a - b);

// ---- aggregate per throttle ----
for (const t of throttles) {
    const o = O.samples.filter((s) => (s.throttle ?? 1) === t);
    const n = N.samples.filter((s) => (s.throttle ?? 1) === t);
    if (o.length === 0 || n.length === 0) continue;

    push(`## CPU throttle ${t}x — all steps aggregated (OLD n=${o.length}, NEW n=${n.length})`, '');
    push('| metric | OLD med | NEW med | Δ med | OLD p95 | NEW p95 | Δ p95 | OLD max | NEW max |');
    push('| --- | --- | --- | --- | --- | --- | --- | --- | --- |');
    for (const m of METRICS) {
        const d = m.digits ?? 1;
        const ov = o.map(m.get), nv = n.map(m.get);
        const om = pct(ov, 50), nm = pct(nv, 50);
        const o95 = pct(ov, 95), n95 = pct(nv, 95);
        push(
            `| ${m.label} | ${fmt(om, d)} | ${fmt(nm, d)} | ${fmtDelta(om, nm, d)} | ${fmt(o95, d)} | ${fmt(n95, d)} | ${fmtDelta(o95, n95, d)} | ${fmt(Math.max(...ov), d)} | ${fmt(Math.max(...nv), d)} |`,
        );
    }
    push('');
}

// ---- per-step detail, throttled pass only (the discriminating one) ----
const worstThrottle = throttles[throttles.length - 1];
push(`## Per-step detail at ${worstThrottle}x throttle`, '');
push('Medians. `settle` / `CDP task` / `ping max` / `mutations`.');
push('');
push('| step | settle O→N | CDP task O→N | ping max O→N | mutations O→N |');
push('| --- | --- | --- | --- | --- |');
const stepKey = (s) => `${s.label} ${s.direction}`;
const stepsAt = (run) => run.samples.filter((s) => (s.throttle ?? 1) === worstThrottle);
const groups = [...new Set(stepsAt(O).map(stepKey))];
for (const g of groups) {
    const o = stepsAt(O).filter((s) => stepKey(s) === g);
    const n = stepsAt(N).filter((s) => stepKey(s) === g);
    if (o.length === 0 || n.length === 0) continue;
    const cell = (get, d = 1) => `${fmt(pct(o.map(get), 50), d)} → ${fmt(pct(n.map(get), 50), d)}`;
    push(
        `| ${g} | ${cell((s) => s.settleMs)} | ${cell((s) => s.cdp?.taskMs ?? 0, 2)} | ${cell((s) => s.ping?.max ?? 0)} | ${cell((s) => s.mutationRecords ?? 0)} |`,
    );
}
push('');

// ---- stress phase ----
if (Array.isArray(O.stress) && Array.isArray(N.stress) && O.stress.length && N.stress.length) {
    push('## Stress: rapid sm ↔ xs tier-boundary oscillation', '');
    push('| throttle | metric | OLD | NEW | Δ |');
    push('| --- | --- | --- | --- | --- |');
    for (const t of throttles) {
        const o = O.stress.find((s) => s.throttle === t);
        const n = N.stress.find((s) => s.throttle === t);
        if (!o || !n) continue;
        const row = (label, get, d = 1) => push(`| ${t}x | ${label} | ${fmt(get(o), d)} | ${fmt(get(n), d)} | ${fmtDelta(get(o), get(n), d)} |`);
        row('cycles', (s) => s.cycles, 0);
        row('burst wall time (ms)', (s) => s.burstMs);
        row('recovery to quiescence (ms)', (s) => s.recoveryMs);
        row('recovered', (s) => (s.recovered ? 1 : 0), 0);
        row('ping gap max (ms)', (s) => s.ping?.max ?? 0);
        row('ping gaps >50ms', (s) => s.ping?.over50 ?? 0, 0);
        row('dropped frames', (s) => s.frame?.dropped ?? 0, 0);
        row('long tasks', (s) => s.longTasks ?? 0, 0);
        row('blocking (ms)', (s) => s.totalBlockingMs ?? 0);
        row('CDP task (ms)', (s) => s.cdp?.taskMs ?? 0, 2);
        row('CDP script (ms)', (s) => s.cdp?.scriptMs ?? 0, 2);
    }
    push('');
}

// ---- leak phase ----
if (O.leak && N.leak) {
    push('## Leak check across the whole run', '');
    push('| metric | OLD | NEW | Δ |');
    push('| --- | --- | --- | --- |');
    const lrow = (label, key, d = 1) => push(`| ${label} | ${fmt(O.leak[key], d)} | ${fmt(N.leak[key], d)} | ${fmtDelta(O.leak[key], N.leak[key], d)} |`);
    lrow('DOM nodes before', 'nodesBefore', 0);
    lrow('DOM nodes after', 'nodesAfter', 0);
    lrow('DOM nodes delta', 'nodesDelta', 0);
    lrow('JS heap before (MB)', 'jsHeapMBBefore', 2);
    lrow('JS heap after (MB)', 'jsHeapMBAfter', 2);
    lrow('JS heap delta (MB)', 'jsHeapMBDelta', 2);
    lrow('listeners before', 'listenersBefore', 0);
    lrow('listeners after', 'listenersAfter', 0);
    lrow('listeners delta', 'listenersDelta', 0);
    push('');
}

process.stdout.write(`${lines.join('\n')}\n`);
