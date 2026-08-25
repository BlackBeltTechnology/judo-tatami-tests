#!/usr/bin/env node
/*
 * Diff two drawer-resize perf runs produced by DrawerResizePerf.spec.ts.
 *
 * Usage:
 *   node compare-drawer-resize-perf.mjs <old.json> <new.json> [> report.md]
 *
 * Emits a markdown report: per breakpoint step and direction, the median and p95 of
 * each metric for both arms plus the OLD -> NEW delta. Metrics are all
 * lower-is-better, so a negative delta is an improvement.
 */

import { readFileSync } from 'node:fs';

const METRICS = [
    { key: 'settleMs', label: 'settle (ms)' },
    { key: 'maxPingGapMs', label: 'max ping gap (ms)' },
    { key: 'maxFrameGapMs', label: 'max frame gap (ms)' },
    { key: 'totalBlockingMs', label: 'blocking (ms)' },
    { key: 'longTasks', label: 'long tasks' },
    { key: 'droppedFrames', label: 'dropped frames' },
    { key: 'cls', label: 'CLS' },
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

function percentile(values, p) {
    if (values.length === 0) {
        return NaN;
    }
    const sorted = [...values].sort((a, b) => a - b);
    // Nearest-rank; with the small iteration counts here interpolation would
    // imply more precision than the samples carry.
    const index = Math.min(sorted.length - 1, Math.ceil((p / 100) * sorted.length) - 1);
    return sorted[Math.max(0, index)];
}

/** Group samples by "<label> <direction>", preserving first-seen walk order. */
function groupSteps(run) {
    const groups = new Map();
    for (const sample of run.samples) {
        const key = `${sample.label} ${sample.direction}`;
        if (!groups.has(key)) {
            groups.set(key, []);
        }
        groups.get(key).push(sample);
    }
    return groups;
}

function fmt(value, digits = 1) {
    if (Number.isNaN(value)) {
        return 'n/a';
    }
    return Number.isInteger(value) ? String(value) : value.toFixed(digits);
}

function fmtDelta(oldValue, newValue, digits = 1) {
    if (Number.isNaN(oldValue) || Number.isNaN(newValue)) {
        return 'n/a';
    }
    const delta = newValue - oldValue;
    const sign = delta > 0 ? '+' : '';
    const absolute = `${sign}${fmt(delta, digits)}`;
    if (oldValue === 0) {
        return delta === 0 ? '0' : absolute;
    }
    const pct = Math.round((delta / oldValue) * 100);
    return `${absolute} (${pct > 0 ? '+' : ''}${pct}%)`;
}

const [oldPath, newPath] = process.argv.slice(2);
if (!oldPath || !newPath) {
    die('usage: compare-drawer-resize-perf.mjs <old.json> <new.json>');
}

const oldRun = load(oldPath);
const newRun = load(newPath);
const oldGroups = groupSteps(oldRun);
const newGroups = groupSteps(newRun);

const lines = [];
lines.push('# Drawer resize performance: OLD vs NEW judo-ui-react-template');
lines.push('');
lines.push(`- **OLD** arm \`${oldRun.arm}\`, template \`${oldRun.templateVersion}\`, ${oldRun.iterations} iterations, recorded ${oldRun.recordedAt}`);
lines.push(`- **NEW** arm \`${newRun.arm}\`, template \`${newRun.templateVersion}\`, ${newRun.iterations} iterations, recorded ${newRun.recordedAt}`);
lines.push('');
lines.push('All metrics are lower-is-better, so a negative delta is an improvement.');
lines.push('`max ping gap` is the main-thread freeze signal: a 16 ms heartbeat that');
lines.push('cannot be serviced reports the length of the wedge.');
lines.push('');

const unsettledOld = oldRun.samples.filter((s) => !s.settled).length;
const unsettledNew = newRun.samples.filter((s) => !s.settled).length;
lines.push('## Steps that never settled');
lines.push('');
lines.push(`- OLD: ${unsettledOld} / ${oldRun.samples.length}`);
lines.push(`- NEW: ${unsettledNew} / ${newRun.samples.length}`);
lines.push('');

for (const [step, oldSamples] of oldGroups) {
    const newSamples = newGroups.get(step);
    if (!newSamples) {
        lines.push(`## ${step}`, '', '_missing from the NEW run_', '');
        continue;
    }

    lines.push(`## ${step}`);
    lines.push('');
    lines.push('| metric | OLD median | NEW median | Δ median | OLD p95 | NEW p95 | Δ p95 |');
    lines.push('| --- | --- | --- | --- | --- | --- | --- |');

    for (const { key, label } of METRICS) {
        const digits = key === 'cls' ? 4 : 1;
        const oldValues = oldSamples.map((s) => s[key]);
        const newValues = newSamples.map((s) => s[key]);
        const oldMedian = percentile(oldValues, 50);
        const newMedian = percentile(newValues, 50);
        const oldP95 = percentile(oldValues, 95);
        const newP95 = percentile(newValues, 95);
        lines.push(
            `| ${label} | ${fmt(oldMedian, digits)} | ${fmt(newMedian, digits)} | ${fmtDelta(oldMedian, newMedian, digits)} | ${fmt(oldP95, digits)} | ${fmt(newP95, digits)} | ${fmtDelta(oldP95, newP95, digits)} |`,
        );
    }
    lines.push('');
}

process.stdout.write(`${lines.join('\n')}\n`);
