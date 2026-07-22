## Context

This change executes the residual cleanup itemized in
`cluster-a-resolution-report.md` after the parent change
`fix-actiongroup-cluster-a-debounce-race` brought the ActionGroupTest
e2e suite to 67 passed / 21 failed / 2 skipped at retries=0. The
template snapshots (React `4d151beb`, e2e `802f2a5d`) are already
pinned. The pattern for empty-label locator fixes is already established
and verified end-to-end by `PlanetOperations.spec.ts:prepareTest`.

The work is split into four classes (A, B, C, D) with distinct cost
profiles:

- **Class A + B are mechanical.** Pattern is known, fix is local to the
  test site, verification is per-spec at `retries=0` (~30 s/spec).
- **Class C + D are investigative.** Each failing test requires a trace
  to identify the root cause. Some may be Class A in disguise; some
  may be genuine upstream bugs that need template-side fixes.

**Constraints**
- The deployed Karaf+Keycloak stack on port 8181 currently serves
  ActionGroupTest. Running the full suite at `retries=0 --workers=4`
  takes ~10–15 minutes. Per-spec re-runs take ~15–60 seconds each.
- The full ActionGroupTest e2e suite has 90 tests; the parent change's
  baseline is 67/21/2. We must not regress any of the 67.
- Per project rules in `AGENTS.md`: TDD (failing test exists, write
  minimal fix to make it pass), DRY (no per-spec copies of the locator
  pattern; if a pattern repeats >2× extract a helper), simplicity
  (smallest possible diff per fix).

**Stakeholders**
- ActionGroupTest e2e suite (primary).
- Other 4 e2e-enabled models (must not regress; covered by separate
  non-regression sweep — task 5).

## Goals / Non-Goals

**Goals**
- Drive Class A residuals to 0 failures.
- Drive Class B residuals to 0 failures.
- Investigate every Class C / Class D residual; either fix or
  document with a precise upstream-change pointer.
- Update `cluster-a-resolution-report.md` with the post-change
  pass-count delta and a "Closed-out residuals" section.

**Non-Goals**
- Modifying upstream `judo-ui-react-template` or
  `judo-ui-e2e-template`. If a Class C / Class D residual requires
  upstream changes, this change documents the requirement and defers
  the work to a follow-up change against the upstream repo.
- Refactoring helper utilities beyond what is required to scope
  `selecAllRowsOnTable` to the correct embedded table (Class C).
- Running 20× stability sweeps. Acceptance is single-pass at
  `retries=0` (consistent with the parent change's relaxed gate, R7
  in the parent design).
- Touching specs in other 4 models. Non-regression is verified by a
  single-pass `retries=0` sweep (task 5) and by the existing
  `playwright-e2e.yml` CI on PR.

## Decisions

### D1: Inline the locator pattern; do not introduce a generic helper yet

**Decision.** For Class A fixes, inline the
`page.getByRole('dialog').last().getByTestId('<wrapper-testid>').locator('input')`
pattern at each test site, with a brief comment pointing at the
parent change's resolution report. Do not introduce a
`fillByDataTestId` or `dialogInput` helper.

**Rationale.** Each Class A fix uses a different wrapper testid (per
entity attribute). A generic helper would require passing the testid
as a string argument, saving zero locator-construction lines and
adding helper-import boilerplate. The repetition is across ~10 sites,
which is below the threshold where extraction earns its keep — and
the parent change's design (D6) already considered and rejected this
helper.

**Alternative considered.** Add a `fillEmptyLabelInput(page, testid,
value)` helper to `helpers/utils.ts`. Rejected because (a) `utils.ts`
is generated from `judo-ui-e2e-template` and adding to it would be
overwritten on next regen; (b) the inline pattern is 3 lines and
self-documenting.

### D2: Class B uses `checkPrimitiveFieldHasValue` for assertions

**Decision.** For Class B fixes, replace direct
`expect(page.getByPlaceholder('MM/DD/YYYY')).toHaveValue(...)` calls
with `checkPrimitiveFieldHasValue(page, '<FieldName>', '<expectedValue>')`
helper calls (the helper is regenerated and now handles MUI v8's
segmented `role="group"` + `role="spinbutton"` DatePicker DOM).

**Rationale.** The helper exists, is regenerated, and is the
documented contract for DatePicker assertions. Direct placeholder-
based assertions break whenever the underlying DOM changes; helper-
based assertions are insulated from MUI version drift.

**Alternative considered.** Patch the test specs to query the
segmented DatePicker DOM directly. Rejected because it duplicates the
helper's logic and breaks again on the next MUI version bump.

### D3: Class C `selecAllRowsOnTable` scoping — investigate before refactoring

**Decision.** Before refactoring `selecAllRowsOnTable` to accept a
table-scoping parameter, investigate whether the embedded Stars
table's row labels actually use a different format from the
top-level Galaxies table. If the difference is purely structural
(both use the same row-label regex but the embedded table is nested
deeper), prefer scoping `selecAllRowsOnTable` via a `tableLocator`
parameter at the helper level. If the difference is in the row-label
text itself (the embedded table really emits different labels), fix
at the test site with per-row `.check()` calls and document the
divergence.

**Rationale.** The helper lives in `utils.ts` which is regenerated
from `judo-ui-e2e-template`. Modifying it locally would be reverted
on next regen. If the helper truly needs a scoping parameter, that's
an upstream template change (deferred to follow-up). For this change,
the test-side fix is to either inline per-row checks or use a
different aggregation strategy.

### D4: Class C / D residuals that need upstream changes are documented, not forced

**Decision.** If a Class C or Class D residual requires changes to
`judo-ui-react-template` or `judo-ui-e2e-template`, this change
itemizes the residual in the resolution report's "Open follow-up
changes" section with:
1. The failing test name and reason.
2. The minimum upstream change required.
3. A pointer to a placeholder openspec change directory (or a TODO
   note that one should be created).

**Rationale.** Forcing upstream changes through this change would
violate the cross-repo scope rule established by the parent change
(parent design D1). Documenting the requirement is enough to unblock
the next iteration without inflating this change's scope.

### D5: Single-pass acceptance, retries=0

**Decision.** Acceptance is a single-pass full-suite run at
`retries=0`. Class A + B failures = 0; Class C + D failures = either
0 or itemized.

**Rationale.** Consistent with parent change R7. The 20× gate is
prohibitive for this scope (90 × 20 = 1800 executions, ~4 hours).

### D6: Per-class commits with per-batch verification

**Decision.** One commit per class (or per logical sub-batch within a
class), with a single-pass full-suite re-run between commits to
verify pass count is monotonically non-decreasing.

**Rationale.** Per-batch verification catches regressions at the
batch boundary instead of at the end. Single-class commits also keep
git history readable and revertible.

## Risks / Trade-offs

**[R1: Class A fix doesn't generalize to all 5 specs]** The pattern
that worked for `PlanetOperations.spec.ts` may not apply directly to
specs where the empty-label field is in a non-dialog context (e.g.,
inline form). → **Mitigation:** Per-spec investigation before applying
the pattern. If `getByRole('dialog').last()` returns nothing,
fall back to a different scoping (`getByRole('main')`,
`getByTestId('<form-testid>')`, etc.). Document the variant in the
spec's inline comment.

**[R2: Class C `selecAllRowsOnTable` is an upstream bug]** The helper
itself may need a scoping parameter. → **Mitigation:** Per D3,
document the upstream requirement and apply a test-site workaround
(per-row `.check()`) for now.

**[R3: Class D residuals reveal genuine app bugs]** A test failure
that isn't a locator drift might point at a real app regression. →
**Mitigation:** If a Class D residual cannot be made to pass with
test-side changes alone, file the bug in the resolution report with
a clear "needs upstream investigation" tag and skip the test (with
a TODO comment) so the suite reaches a clean baseline.

**[R4: Re-running the full suite between batches is expensive]**
~15 min/run × 4 batches = ~1 hour just on verification. →
**Mitigation:** Run only the affected specs' subset between batches;
run the full suite once at the end of each batch to confirm no
regression.

## Migration Plan

1. **Pre-flight:** Verify baseline is 67/21/2 by running the full
   suite once.
2. **Batch 1 (Class A — mechanical, ~10 tests):** Apply dialog-scope
   + testid pattern to 5 specs. Per-spec smoke run, then full-suite
   re-run. Target: ~77/11/2.
3. **Batch 2 (Class B — mechanical, ~3 tests):** Replace
   `getByPlaceholder` assertions with `checkPrimitiveFieldHasValue`.
   Per-spec smoke run, then full-suite re-run. Target: ~80/8/2.
4. **Batch 3 (Class C — investigative, ~6 tests):** Trace each
   failing test, classify (true Class C vs disguised Class A), apply
   fix or document upstream requirement. Per-spec smoke run, then
   full-suite re-run.
5. **Batch 4 (Class D — investigative, ~2 tests):** Same as Batch 3.
6. **Final verification:** Single-pass full-suite run at retries=0.
   Capture totals. Update resolution report.
7. **Non-regression spot check:** Run DebateTest, RelationTest,
   OperationParametersTest, CRUDActionsTest e2e suites at retries=0
   if the deployed stack permits; otherwise defer to
   `playwright-e2e.yml` CI.
8. **Archive:** Mark this change ready-to-archive once the resolution
   report is updated.

**Rollback strategy.** Each batch is one commit. Reverting a single
batch reverts only its test changes; the prior commits stay
intact. The parent change's pom.xml bumps and PlanetOperations fix
are not touched by this change.
