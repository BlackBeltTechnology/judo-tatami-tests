## Why

The driving change `fix-actiongroup-cluster-a-debounce-race` (committed
as `223ceb3a` on `feature/JNG-6391_Test_Data-TestId`) brought the
ActionGroupTest e2e suite from 46 passed / 42 failed (retries=4) to
**67 passed / 21 failed / 2 skipped** at retries=0. The 21 residual
failures are itemized in
`models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright/tests/test-reports/cluster-a-resolution-report.md`
under sections **Class A** (~10), **Class B** (~3), **Class C** (~7),
and **Class D** (~3).

The original change explicitly scoped these residuals as out-of-scope
follow-up work (tasks 9.1 – 9.10). This change executes that follow-up
work in a single openspec scope so the suite reaches a clean baseline
under the JNG-6391-line template versions.

## What Changes

- **Class A — i18n empty-label locator drift (mechanical)**. Apply the
  dialog-scope + stable `data-testid` pattern (established by
  `PlanetOperations.spec.ts:prepareTest` in the parent change) to the
  remaining 5 affected specs:
  - `MatterAssociationRelationTablePage.spec.ts` × 5 tests (zero-width-
    space label `getByLabel('​', { exact: true })` no longer matches)
  - `PlanetOperationCreateInputModal.spec.ts` × 3 tests
  - `PlanetSingleAssociationViewPage.spec.ts` × 1 test
  - `ActionGroupMainFunctionality.spec.ts` × 1 test
  - `GodGalaxiesAccessViewPage.spec.ts` × 1 test (nested validation)
- **Class B — Direct DatePicker placeholder assertions (mechanical)**.
  Replace `expect(page.getByPlaceholder('MM/DD/YYYY')).toHaveValue(...)`
  with `checkPrimitiveFieldHasValue(...)` helper calls in:
  - `SpaceProbesEntityInFrontend.spec.ts` × 1 test
  - `SpaceShipReadonly.spec.ts` × 2 tests (Space Probe date checks +
    read-only DateTime field)
- **Class C — Filter / sort / aggregation specifics (investigative)**.
  Trace-level inspection per spec; fix or document.
  - `StarsAggregationTable.spec.ts` × 3 tests — embedded Stars table's
    row checkboxes don't match `/^Select row /` regex used by
    `selecAllRowsOnTable`. Either scope helper to the right table or
    use per-row `.check()` patterns.
  - `GodGalaxiesAccessTablePage.spec.ts` × 2 tests (Number filters,
    Sort) — investigate whether MUI v8 filter UX changes broke the
    test interactions.
  - `StarSystemAccessViewPage.spec.ts` × 1 test (Stars Composition).
- **Class D — Operation / fault flows (investigative)**.
  - `OperationFaultTest.spec.ts` × 1 test (Test operation faults).
  - `SpaceShipReadonly.spec.ts` × 1 test (min/max range numeric
    values), if not absorbed into Class B.

This change does **not** modify any source under `judo-ui-react-template`
or `judo-ui-e2e-template`. The pinned snapshots from the parent change
are reused. No new helpers are introduced unless a Class C residual
proves a missing helper is the right abstraction (deferred call;
default to inlining the locator pattern at the test site).

## Capabilities

### Modified Capabilities
- `actiongroup-nested-form-stability` (introduced by parent change) —
  this change strengthens the empty-label locator and DatePicker
  helper-call scenarios from per-spec to suite-wide, and adds new
  scenarios for the Class C / Class D residuals once their root causes
  are identified.

### New Capabilities
None. All requirements live under the existing capability.

## Impact

**Code**
- ~10 hand-edited test specs under
  `models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright/tests/`.
- `cluster-a-resolution-report.md` updated with a new pass-count delta
  row and a "Closed-out residuals" section.
- No frontend or generator changes.

**Dependencies**
- No new dependencies. Reuses `judo-ui-react-template` and
  `judo-ui-e2e-template` pins from the parent change.

**APIs / breaking changes**
- None. Test-side changes only.

**Test coverage**
- Net positive. Target: ≥ 87/90 passing at retries=0 (Class A + B
  fully closed = +13 passes). Class C / D depend on investigation
  outcomes; passes that genuinely cannot be fixed without upstream
  changes are documented in the resolution report and re-flagged as
  follow-up changes against the upstream templates.

**Risk**
- Low for Class A + B (mechanical; pattern is established and verified
  by the parent change). Medium for Class C + D (investigative; some
  may turn out to be upstream bugs requiring template work).

**Acceptance gate**
- Single-pass full-suite run at `retries=0` on
  `models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright`.
- Class A and Class B residuals: **0 failures** remaining.
- Class C and Class D residuals: either fixed, or documented in the
  resolution report with a precise upstream-change pointer.
