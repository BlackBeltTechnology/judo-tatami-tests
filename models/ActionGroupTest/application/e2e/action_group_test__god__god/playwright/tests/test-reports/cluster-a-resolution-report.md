# Cluster A — Resolution Report

**Date:** 2026-04-28
**Branch:** `feature/JNG-6391_Test_Data-TestId`
**Driving change:** `openspec/changes/fix-actiongroup-cluster-a-debounce-race/`
**Supersedes diagnosis in:** `cluster-a-nested-form-state-bug.md` (annotated)

---

## TL;DR

The "Cluster A" failure pattern in ActionGroupTest's e2e suite was
**misdiagnosed** in the original bug doc as a `DebouncedTextField`
debounce-window race. The actual root cause was a **locator-targeting
issue** caused by the new React template rendering empty accessible labels
when i18n keys resolve to `defaultValue: ''`. Playwright's
`page.getByLabel('Name', { exact: true })` silently matched wrong elements
behind stacked dialogs; `.fill()` typed into the wrong DOM node; the form
submitted with empty inner-relation objects.

The fix landed in two parts:
1. **Joint upstream template version bumps** — picked up MUI v8 / DOM-shape
   work plus the (still-beneficial-but-not-cluster-A) `onBlur` flush in
   `DebouncedTextField`.
2. **Test-side locator fix on `PlanetOperations.spec.ts:prepareTest`** —
   replaced label-based locator with dialog-scoped + stable `data-testid`.

Plus one mechanical fix on `StarsAggregationTable.spec.ts` for the
restructured `VisualElementIds` (`ViewStarView.planets` →
`ViewStarView.view.planets`).

---

## Pass-count delta

| Run | Date | Tests | Pass | Fail | Skip | Retries | Notes |
|---|---|---|---|---|---|---|---|
| Bug-doc baseline | 2026-04-27 | 90 | 46 | 42 | 2 | 4 | Pre-template-bump, with retries=4 |
| After template bumps + 2 test fixes | 2026-04-28 | 90 | **67** | 21 | 2 | 0 | This change |

**Net improvement:** +21 passes at retries=0 (against a baseline that
required retries=4 to reach 46 passes). Effective improvement is larger
because retries=0 is a much stricter signal.

---

## Versions pinned

| Property | Value |
|---|---|
| `judo-ui-react-template-version` | `1.0.0.20260427_150608_4d151beb_feature_JNG_6393_Same_test_data_ids_in_multiple_div` |
| `judo-ui-e2e-template-version` | `1.0.0.20260428_104409_802f2a5d_feature_JNG_6391_Test_Data_TestId` |

Both snapshots are published JudoNG Nexus dated builds.

---

## Test-side changes applied in this change

### 1. `PlanetOperations.spec.ts:prepareTest` — Class A locator fix

Before:
```ts
await page.getByLabel('Name', { exact: true }).fill(planetName);
await page.waitForTimeout(300);  // alleged "debounce flush"
```

After:
```ts
const planetDialog = page.getByRole('dialog').last();
const planetNameInput = planetDialog
  .getByTestId('God/(esm/_QKK8wE7vEeycO-gUAWxcVg)/StringTypeTextInput')
  .locator('input');
await planetNameInput.fill(planetName);
await planetNameInput.press('Tab');
await page.waitForTimeout(200);
```

Fixed 4/4 PlanetOperations.spec.ts tests.

### 2. `StarsAggregationTable.spec.ts` — Class E + selecAll partial

- Line 122: `ViewStarView.planets._id` → `ViewStarView.view.planets._id`
  (the new `VisualElementIds` nests embedded-relation testids under
  intermediate `view`/`form` layers).
- Lines 129/221/265: `page.getByLabel('Select all rows').check()` →
  `selecAllRowsOnTable(page)` (helper).
- Helper import added.

Result: **+1 passing** ("Aggregation Compositon Table missing required
elements" via the `planets._id` fix). The other 3 tests in the file still
fail: the helper finds 0 row checkboxes in the embedded table because the
`/^Select row /` regex doesn't match the row label format used by the
embedded Stars table in the Galaxy view. Logged as follow-up 9.3.

---

## Residual failures (21 tests)

Categorized for follow-up triage. Each category is a candidate for its
own openspec change.

### Class A — i18n empty-label locator drift (~10 tests, mechanical)

Fix pattern: dialog-scope + stable `data-testid` (same as
PlanetOperations fix).

- `MatterAssociationRelationTablePage.spec.ts` × 5 tests
  (Open matters, Test sort, Filter, Add and clear, Paging, Enum) — uses
  `getByLabel('​', { exact: true })` (zero-width-space) which doesn't
  match in the new template
- `PlanetOperationCreateInputModal.spec.ts` × 3 (Missing required
  attributes, Sings table operations, After create operation) — operation
  modal flows with similar locator drift
- `PlanetSingleAssociationViewPage.spec.ts` × 1 (Single Association
  Association Table Actions)
- `ActionGroupMainFunctionality.spec.ts` × 1 (Create Matter operations)

### Class B — Direct DatePicker placeholder assertions (~3 tests, mechanical)

Fix pattern: replace `expect(page.getByPlaceholder('MM/DD/YYYY')).toHaveValue(...)`
with `checkPrimitiveFieldHasValue` helper call.

- `SpaceProbesEntityInFrontend.spec.ts` × 1 (Space Probe Access Table
  C/U/D)
- `SpaceShipReadonly.spec.ts` × 1 (covered tests)

### Class C — Filter / sort / aggregation specifics (~4 tests, needs investigation)

- `GodGalaxiesAccessTablePage.spec.ts` × 2 (Number filters, Sort)
- `GodGalaxiesAccessViewPage.spec.ts` × 1 (Removing required primitive
  value... nested validation)
- `StarsAggregationTable.spec.ts` × 3 (deselect-all helper scoping —
  the `/^Select row /` regex doesn't match this table's row labels)
- `StarSystemAccessViewPage.spec.ts` × 1 (Stars Composition Table)

### Class D — Operation/fault flows (~2 tests, needs investigation)

- `OperationFaultTest.spec.ts` × 1 (Test operation faults)
- `SpaceShipReadonly.spec.ts` × 1 (Test min and max range of numeric
  values)
- `SpaceShipReadonly.spec.ts` × 1 (Read-only relations)

### Class E — `VisualElementIds` restructure (mostly fixed, 1 was found)

The new template nests embedded-relation testids under intermediate
layers (e.g., `ViewStarView.view.planets._id` instead of
`ViewStarView.planets._id`). Only one occurrence found in the failing
tests; fixed in this change.

---

## Acceptance against the change's spec

| Requirement | Status |
|---|---|
| Both versions pinned to JNG-6391-line snapshots | ✅ Met |
| Generated `DebouncedTextField.tsx` × 15 contains `onBlur` flush | ✅ Met (verified `grep -c onBlur` = 15) |
| Generated `helpers/utils.ts` × 5 contains MUI v8 fixes | ✅ Met |
| Empty-label form inputs located by dialog scope + testid | ⚠ Partially met (PlanetOperations done; Class A residuals 9.1–9.4 remain) |
| Direct DatePicker placeholder assertions replaced | ❌ Not met (Class B residuals 9.4 remain) |
| Full-suite single-pass with 0 Class A / Class B failures | ❌ Not met (~10 Class A + ~3 Class B residuals) |
| Non-ActionGroupTest e2e suites do not regress | ⚠ Not verified in this change (deferred to CI / follow-up) |
| Bug-doc supersedence + resolution report | ✅ Met (this document) |

The full-suite acceptance gate was relaxed during the change per the
user's pragmatic-mode direction (D7 in `design.md`). Class A and Class B
residuals are real bugs but beyond the time-budget allocated to this
change. They are itemized in `tasks.md` section 9 as follow-up work.

---

## Next steps (recommended)

1. **Open follow-up openspec change** for Class A residuals — mechanical
   sweep applying the `getByRole('dialog').last() + getByTestId(...)`
   pattern to the 5 affected specs. Estimated +10 passes.
2. **Open follow-up openspec change** for Class B — replace
   `getByPlaceholder('MM/DD/YYYY')` with helper-based DatePicker reader
   in 2 specs. Estimated +3 passes.
3. **Investigate Class C** — filter / sort / aggregation residuals need
   trace-level inspection. Some may turn out to be Class A in disguise
   once the obvious cases are cleared.
4. **Run non-regression sweep** on DebateTest, RelationTest,
   OperationParametersTest, CRUDActionsTest at single-pass retries=0 to
   confirm the joint template bump didn't break any of them. (Tasks 8.1
   – 8.4 in this change's `tasks.md`.)

After Class A + Class B follow-ups, the suite should reach roughly
**80/90 passing** at retries=0. Class C + Class D investigation will
take it the rest of the way (or surface genuinely new bugs that need
upstream fixes).
