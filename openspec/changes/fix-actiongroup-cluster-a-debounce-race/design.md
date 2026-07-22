## Context

ActionGroupTest's e2e suite has ~22 "Cluster A" tests that fail because of a
debounce-window race in the generated React component
`DebouncedTextField.tsx`. The component buffers user input via a 200 ms
debounce before propagating it to the parent form's controlled state. At
two-level nested-form depth (Galaxy → Star → Planet) Playwright's `.fill()`
followed immediately by clicking Submit unmounts the inner form before the
debounce timer fires, the cleanup effect cancels the pending callback, and
the form submits with `stars[0].planets[0] = {}`. The full diagnosis is in
`models/ActionGroupTest/application/e2e/.../test-reports/cluster-a-nested-form-state-bug.md`.

The structural fix — flushing the pending value on `onBlur` — already exists
upstream in `judo-ui-react-template` as commit `4d151beb` (Apr 27, 2026,
branch `feature/JNG-6393_Same_test_data_ids_in_multiple_div`). A snapshot
built from that commit is published to JudoNG Nexus as
`1.0.0.20260427_150608_4d151beb_feature_JNG_6393_Same_test_data_ids_in_multiple_div`.
The bump of `judo-ui-react-template-version` in `pom.xml` is already in the
working tree.

**Discovered during initial verification (gate 2 smoke test):** the React
template snapshot also carries DOM-structure changes that break the e2e
helper. Specifically, `DebouncedNumericInput`'s rendered output no longer
produces two elements matching `getByLabel('<numeric-field>', { exact: true
})`, so the helper's `.nth(1)` workaround in
`fillPrimitiveField(..., hasModeledFilter=true)` resolves to nothing. The
fix is the companion JNG-6391 line on the e2e template (`utils.ts: MUI v8
fixes for DatePicker, deselect-all, lazy cells, dialog ambiguity`),
published to JudoNG Nexus as
`1.0.0.20260428_104409_802f2a5d_feature_JNG_6391_Test_Data_TestId`
(commit `802f2a5d`, descendant of the originally-identified `2edafb5`).

**Discovered during gate 2 / gate 3 iteration on Planet form:** the original
debounce-race hypothesis from the bug doc was wrong. Even with the
`onBlur` flush deployed in the bundle, the canonical Cluster A failure
persisted because the test's `page.getByLabel('Name', { exact: true }).fill(planetName)`
resolves to the **wrong element** entirely. In the new React template, the
Planet form's Name field renders without an accessible "Name" label
(i18n key `View.Planet.Form.name` returns `defaultValue: ''`). Playwright's
label locator silently matched an unrelated element behind the stacked
dialog, `.fill()` typed into that element, and the Planet's `<input>`
stayed empty. Validation 400'd; the dialog's draft-mode catch branch
added `{}` to the parent's `planets` array anyway; the embedded table
rendered an empty-name row; the test assertion timed out. The fix is
entirely test-side: dialog-scope + stable `data-testid` instead of label
text.

This change is therefore **integration plumbing across two upstream
templates** moving in lockstep: regenerate frontends and e2e helpers,
validate against the Cluster A failure baseline, simplify the test-side
workaround, and update the bug-report doc.

**Constraints**

- The full-build pipeline takes 15–40 minutes wall time depending on the
  machine. Verification cycles are expensive; we need a clear acceptance
  gate that minimizes re-runs.
- The `judo-ui-generator-maven-plugin` enforces checksum validation by
  default. Partial regenerations leave the on-disk source files inconsistent
  with the recorded checksums and cause `BUILD FAILURE: There are manual
  changes in the generated files`. All regeneration commands must pass
  `-DvalidateChecksum=false` (already the case for `full-build-parallel.sh`).
- Generated React frontends are committed to the repo. After regeneration
  the diff will include 15 `DebouncedTextField.tsx` files plus their
  checksum manifests.

**Stakeholders**

- ActionGroupTest e2e suite (primary beneficiary)
- All other model frontends (must not regress — DebateTest, RelationTest,
  CRUDActionsTest, OperationParametersTest, SimpleOrderManagement,
  ApplicationSelectionTest, CardsAndLabelsTest)

## Goals / Non-Goals

**Goals**

- Eliminate Cluster A failures attributable to the
  `DebouncedTextField` debounce-window race.
- Establish a deterministic Cluster A pass count, captured as a stability
  artifact (`testreport.md` update + new resolution report).
- Remove the test-side `waitForTimeout(300)` workaround in
  `PlanetOperations.spec.ts` and replace its comment with a
  pointer to the upstream fix.
- Preserve all currently-passing test counts in non-ActionGroupTest models.

**Non-Goals**

- Modifying `judo-ui-react-template` source. The fix is already committed
  upstream and pinned in this repo.
- Fixing the unrelated CRUDActionsTest `selecAllRowsOnTable` checkbox-state
  bug (covered by the separate active change
  `fix-crud-many-relations-bulk-delete-races`).
- Refactoring helper utilities or changing locator strategies beyond the
  one workaround removal.
- Bumping any other dependency versions.

## Decisions

### D1: Treat the upstream fixes as prerequisites, bumped jointly

**Decision.** This change does not modify any file under
`judo-ui-react-template` or `judo-ui-e2e-template`. The two upstream
artifacts (React `4d151beb` line and e2e `802f2a5d` line) are referenced
as prerequisite artifacts via the two snapshot version properties in
`pom.xml`. Both bumps are made in a single commit so they ship together.

**Rationale.** Modifying upstream from this change would cross repository
boundaries, require coordinated PRs across three CIFLOW pipelines, and
inflate scope. Both upstream commits were authored ahead of this change
and are reachable as published JudoNG Nexus snapshots. Bumping the two
in lockstep is required because the React DOM changes invalidate the
older e2e helper.

**Alternative considered.** Open this change against all three repos and
bundle the upstream commits. Rejected because OpenSpec changes are scoped
to one repo, and the upstream fixes were already merged-equivalent
(committed and pushed) before this change was created.

**Alternative considered.** Patch the e2e helper locally in tatami-tests
via `.generator-ignore`. Rejected because the next regeneration would
overwrite the patch, and the same DOM drift likely affects other helper
code paths we have not hit yet — the underlying fix belongs upstream.

### D2: Validate via 20× retries=0 stability run on `PlanetOperations.spec.ts`

**Decision.** The acceptance gate is 20 consecutive runs of
`PlanetOperations.spec.ts` (5 tests) at retries=0 with 0 failures. Total
execution count: 100 test runs. The broader 12-spec Cluster A sweep is
captured as a single full-suite run, not a 20× run.

**Rationale.** `PlanetOperations.spec.ts` is the canonical Cluster A spec —
it is the only one in the bug doc that contains a documented end-to-end
trace of the debounce race (Galaxy → Star → Planet, two-level nesting,
single-fill submit). The other 11 specs cascade-fail from the same root
cause, so once `PlanetOperations` passes deterministically, the rest are
expected to pass at their pre-existing baselines (subject to the
unrelated `selecAllRowsOnTable` failures already tracked elsewhere).
Existing 20× stability conventions in the test reports
(`DebateTest`, `OperationParametersTest`, `RelationTest`,
`CRUDActionsTest`) match this format, so the report is comparable.

**Alternative considered.** 20× run on all 12 Cluster A specs (~260 tests
× 20 = 5200 executions). Rejected as redundant: if `PlanetOperations`
passes 20× deterministically, the closure-capture race is gone; remaining
flakes in the broader sweep are by definition different bugs that this
change does not own.

### D3: Remove the `waitForTimeout(300)` workaround after fix is verified

**Decision.** The single-line workaround in
`PlanetOperations.spec.ts:prepareTest` is removed in the same change as
the version bump. The accompanying ~7-line comment is replaced with a
2-line comment pointing to the upstream commit.

**Rationale.** Leaving the wait in place would make the test pattern
diverge from neighbouring specs (DebateTest's bare `.fill()` works at
recursion depth N) and from the helper's documented contract. Future
maintainers seeing `waitForTimeout(300)` would assume it is required.
Removing it forces the test suite to genuinely exercise the upstream fix
on every CI run — if the version bump regresses, this spec breaks first.

**Alternative considered.** Leave the wait as a safety net. Rejected
because it suppresses the one signal that detects regression of the
upstream fix.

### D4: Do not invent a new test helper for nested-form creation

**Decision.** Reuse the existing `createCollectionRelationElement` helper
where appropriate. Do not introduce a new "deeply-nested-form" helper or
modify the helper signature.

**Rationale.** The Layer 1 fix in the bug doc already routes the Star
sub-form through this helper. With the Layer 2 fix landed upstream, the
Planet sub-form's bare `getByLabel('Name', { exact: true }).fill()` works
without any helper. Adding a new helper to encode "what worked" would be
premature abstraction. If a future test needs three-level nesting and
exposes a new race, that's the moment to abstract.

### D5: Annotate the bug doc as superseded; add a sibling resolution report

**Decision.** `cluster-a-nested-form-state-bug.md` is edited to mark the
original debounce-race diagnosis as **Superseded** with a pointer to the
corrected diagnosis (i18n-empty-label + locator targeting). The original
analysis is preserved intact for archaeological purposes (referenced
from upstream JNG-6391 commit messages). A new sibling file
`cluster-a-resolution-report.md` captures the single-pass full-suite run
output, date, and pass-count delta versus the bug doc's "before"
baseline (42 failed / 46 passed / 2 skipped with retries=4).

**Rationale.** The original bug doc spent significant effort tracing the
debounce race; deleting it would lose context. Annotating it as
superseded preserves the trail of reasoning and makes future debugging
of similar symptoms quicker.

### D6: Locator pattern is dialog-scope + testid for empty-label fields

**Decision.** When a form's accessible label resolves to empty (because
the i18n default value is `''`), tests SHALL locate the input via
`page.getByRole('dialog').last().getByTestId('<wrapper-testid>').locator('input')`
or an equivalent stable selector. The wrapper element carries a
`data-testid` of the form `<actor>/(esm/<UUID>)/<TypeIndicator>` that is
unique per entity attribute and stable across template regenerations.

**Rationale.** The label-based locator is the natural choice when labels
are present, but it fails silently when they're empty. Dialog-scope is
required because the Planet sub-form opens on top of the Star sub-form,
so multiple elements with the same locator can be present in the DOM;
`.last()` selects the most recently mounted dialog. The wrapper testid
is stable because it's derived from the entity's ESM UUID.

**Alternative considered.** Fix the i18n key to populate a default label
(`defaultValue: 'Name'`) at the React-template source. Rejected because
it's an upstream change blocking another publish-and-bump cycle, and the
empty default is intentional in the template (it makes missing
translations visible).

**Alternative considered.** Add a generic `fillByDataTestId` helper in
the e2e template. Rejected because each test currently uses
`getByLabel(...)` directly without going through a helper; introducing a
new helper requires a coordinated upstream change. Within this change,
inline `getByTestId(...)` is sufficient. A future refactor could fold
this into the helper.

## Risks / Trade-offs

**[R1: Upstream artifact regression]** Both new template versions may
include changes beyond commits `4d151beb` (React) and `802f2a5d` (e2e)
— e.g., other commits on their respective feature branches. Those
changes could introduce unrelated regressions in any of the 5
e2e-enabled models. This risk **already materialized twice during
development**: (a) the React template bump alone broke the
`fillPrimitiveField` `nth(1)` workaround at the gate-2 smoke test,
resolved by pulling in the companion e2e template bump; (b) the React
template's empty-label rendering exposed a latent locator-targeting
bug in `PlanetOperations.spec.ts` that the prior bug doc misdiagnosed
as a debounce race. Both materializations are now resolved.
→ **Mitigation:** The full Playwright e2e workflow run (existing CI job
`playwright-e2e.yml`) executes against all 5 e2e-enabled models. If any
non-ActionGroupTest model regresses, the workflow fails and surfaces the
issue before merge. As a manual safety check, the implementer SHOULD
run a single-pass retries=0 sweep against `DebateTest`, `RelationTest`,
`OperationParametersTest`, and `CRUDActionsTest` and confirm no new
failures versus their recorded baselines. The 20× stability sweep is
**not** part of this change's gate (R7).

**[R2: Cluster A residual failures]** The bug doc estimates ~22 affected
tests but does not enumerate a verified set. After the fix lands, some of
those tests may still fail for reasons unrelated to the debounce race
(e.g., the bug doc explicitly notes Layer 1 multi-form locator ambiguity
as a separate fix that has *not yet* been applied to many of the
affected specs).
→ **Mitigation:** The acceptance criterion is scoped to
`PlanetOperations.spec.ts` (20× pass) plus a single-pass full Cluster A
sweep with the residuals categorized by failure type. Residuals that are
provably *not* the debounce race are listed in the resolution report as
follow-up work, not blockers for this change.

**[R3: Checksum-mismatch trap]** A previous regen attempt (already noticed
in the working tree) left files in a state where checksums were stale,
causing the next build to fail with "manual changes in generated files".
→ **Mitigation:** Tasks include an explicit `git restore models/` step
before the clean rebuild, and use `./full-build-parallel.sh` (which sets
`-DvalidateChecksum=false` on every phase) rather than ad-hoc `mvnd`
invocations.

**[R4: Build duration]** Full build is 15–40 minutes; if the upstream
artifact is unavailable in Nexus, the build fails late in the pipeline.
→ **Mitigation:** First task is a quick artifact-resolution probe
(`mvn dependency:get`) before kicking off the full build, surfacing
"artifact not found" in seconds rather than minutes.

**[R5: Test-side workaround removal regresses if fix is incomplete]**
Removing `waitForTimeout(300)` in `PlanetOperations.spec.ts` before the
fix is fully verified would re-expose the race in a way that is harder
to diagnose (no remaining test-side fallback).
→ **Mitigation:** Workaround removal is sequenced *after* the 20×
stability run passes. If any failures occur on workaround removal that
did not occur with it in place, the change is reverted on the workaround
line only and re-investigated.

**[R6: — retired]** Originally raised because the e2e template was
consumed as `1.0.0-SNAPSHOT` from local m2. Retired on bump to dated
snapshot `1.0.0.20260428_104409_802f2a5d_feature_JNG_6391_Test_Data_TestId`,
resolving Q3.

## Migration Plan

This change has no runtime/data migration — it is a build-time and
test-asset change. Deployment sequencing:

1. **Pre-flight:** Verify both upstream snapshots are resolvable in JudoNG
   Nexus.
2. **Apply:** Set both pom version properties; `git restore models/`; run
   `./full-build-parallel.sh`.
3. **Verify (gate 1 — fast):** `grep -c "onBlur"` on the 15 generated
   `DebouncedTextField.tsx` files; expect 15. `grep -c "MUI v8 DatePicker"`
   on the 5 generated `helpers/utils.ts` files; expect each ≥1.
4. **Verify (gate 2 — single-spec smoke):** `npx playwright test
   tests/PlanetOperations.spec.ts --retries=0`. Must pass 4/4 after the
   locator fix is applied to `PlanetOperations.spec.ts:prepareTest`.
5. **Verify (gate 3 — broader sweep):** single-pass full-suite run on
   `action_group_test__god__god/playwright`. Categorize residuals as
   Class A (locator), Class B (DatePicker assertion), or Class C/D
   (other) per the proposal's residual analysis.
6. **Iterate:** Apply Class A pattern to remaining affected specs. Apply
   Class B pattern (helper-based DatePicker reader) to affected specs.
   Investigate Class C / Class D residuals; fix or document.
7. **Cleanup:** Update the test-side comment in `PlanetOperations.spec.ts`
   to reflect the locator root cause.
8. **Document:** Annotate the bug doc as superseded; create the resolution
   report capturing the final pass-count delta.

**Rollback strategy.** Single-revert: this change is essentially two pom
property bumps plus regenerated outputs plus ~6 hand-edited spec files.
Reverting the pom and re-running the build restores prior code
generation. The hand-edited spec files revert via `git restore`. The
bug doc and resolution report revert via `git revert` of their commits.

## Open Questions

- **Q1.** Should the 4 non-ActionGroupTest e2e stability suites
  (DebateTest 240/240, RelationTest 500/500, OperationParameters 620/620,
  CRUDActions 380/380) be re-run as part of this change's CI gate, or is
  the existing `playwright-e2e.yml` workflow run sufficient?
  → **Resolved:** Single-pass retries=0 sweep is sufficient. The 20×
  baselines are dropped from this change's gate per R7.
- **Q2.** What's the policy for the Layer 1 fix work the bug doc lists as
  "mechanical work" across ~22 specs (e.g., `PlanetRowOperations × 4`,
  `MatterAssociationRelationTablePage × 4`)? Does this change own that
  cleanup, or is it a separate change?
  → Out of scope for this change (Layer 2 only). The resolution report
  captures the residual count and points to a follow-up change for
  Layer 1 mechanical work. This is reflected in the proposal's
  Non-Goals.
- **Q3.** When does upstream `judo-ui-e2e-template` CI publish a dated
  snapshot of branch `feature/JNG-6391_Test_Data-TestId` so that
  `pom.xml` can be repinned away from `1.0.0-SNAPSHOT`?
  → **Resolved.** Snapshot
  `1.0.0.20260428_104409_802f2a5d_feature_JNG_6391_Test_Data_TestId`
  published Apr 28. Pom repinned. R6 retired.

**[R7: 20× stability gate is impractical at full-suite scale]** The
original change scoped a 20× retries=0 stability run on
`PlanetOperations.spec.ts` (5 tests × 20 = 100 executions, ~20 min). The
actual scope of the change widened to include test-side fixes across the
full 90-test ActionGroupTest suite. Running the broader gate at 20×
would be 1800 executions over ~4 hours per model, prohibitive given the
scope already in flight and the pragmatic mode the user opted into.
→ **Mitigation:** Drop the 20× gate. Acceptance is single-pass full-suite
run at retries=0 with 0 Class A or Class B failures. Class C / D
residuals are itemized in the resolution report. Periodic stability
verification can run later via `playwright-e2e.yml` CI.
