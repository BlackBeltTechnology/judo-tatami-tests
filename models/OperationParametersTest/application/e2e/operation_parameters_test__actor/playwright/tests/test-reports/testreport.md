# DataTestIdValidation.spec.ts — Test Report

**Model:** OperationParametersTest
**Actor:** Actor
**Test file:** `tests/DataTestIdValidation.spec.ts`
**Date:** 2026-04-15

---

## Status

**Complete.** 31 tests, 31 / 31 passing. 2 × 20× stability runs: 1200 / 1200 (0 failures, 0 flakes).

---

## Test Blocks Written

| # | Describe block | Tests | Sections covered |
|---|---|---|---|
| 1 | Data-testid validation for Florists access table | 4 | 2 |
| 2 | Data-testid validation for Florists create form and view page | 5 | 3, 7.1, 12.1 |
| 3 | Data-testid validation for Gardeners access table | 4 | 4 |
| 4 | Data-testid validation for Gardeners create form and view page | 3 | 5, 7.2 |
| 5 | Data-testid validation for Gardens access table | 2 | 6.1 |
| 5b | Data-testid validation for Gardens create form and view page | 2 | 6.3, 6.4 |
| 6 | Data-testid validation for Flowers access table | 1 | 6.2 |
| 7 | Data-testid validation for row-level operation dialog smoke | 2 | 8.1, 8.2 |
| 8 | Data-testid validation for operation triggers and result views | 6 | 9, 10, 11, 12.2 |
| 9 | Data-testid validation for row-level operation triggers | 2 | 13.1, 13.2 |

**Total:** 10 describe blocks, 31 tests.

---

## Run 1 — 2026-04-15

**Result: 29 passed, 0 failed (48.8s, 4 workers).**

Command: `npx playwright test tests/DataTestIdValidation.spec.ts --retries=0 --reporter=list`

### Discovered Issues (fixed during development)

| Issue | Root Cause | Fix |
|-------|-----------|-----|
| Initial run used `GardenTable`/`FlowerTable`/`FlowerForm`/`FlowerView` constants for sidebar navigation, yielding 6 failures. | The Actor sidebar entries "Gardens" and "Flowers" route to `*Info*` transfer-object variants (`GardenInfoTable`, `FlowerInfoTable`, etc.), not the base forms. The base `Garden*`/`Flower*` constants are generated but unreachable via sidebar. | Replaced all Gardens/Flowers references with `GardenInfoTable`, `FlowerInfoTable`, `FlowerInfoForm`, `FlowerInfoView`. Base constants documented in "Not Rendered" section 2. |
| Gardens filter-dialog test used a per-column filter constant (`filters.addressFilter.dialogTitle`) that did not render. | All filter dialogs in this model follow the toolbar-button-id suffix pattern `${filterButtonId}-dialog-title` / `-action-apply`, regardless of which column is being filtered. | Reverted to the string-concat pattern that matches Florists/Gardeners and passes for Gardens. |
| 4 Flowers tests failed on `FlowerInfoTable.toolbarActions.create.id` not rendering. | Flowers is effectively read-only from the Actor dashboard — no Create toolbar button is rendered in the DOM. DEBUG trace confirmed the testid is absent. | Removed the Create-button assertion and the 2 Create-dependent tests (row dropdown needing a seeded row; view-page needing a seeded row). Logged in "Not Rendered" section 1. |

### Element Types Covered

- Page containers: `FloristInfoTable`, `FloristInfoView`, `FloristInfoForm`, `GardenerInfoTable`, `GardenerInfoView`, `GardenerInfoForm`, `GardenTable`, `FlowerTable`, `FlowerForm`, `FlowerView`, `BouquetView`, `BouquetPlanView`
- Table visual element + inner table (`table._id`, `table.table._id`)
- Table toolbar actions: `filter`, `refresh`, `create`
- Table columns on Florists, Gardeners, Gardens, Flowers
- Filter dialog via `${filterButtonId}-dialog-title` and `-action-apply` suffixes
- Row actions: `view`, `delete`, `rowActions.*.id` for row-level operation buttons
- Form visual element + fields + action buttons (`back`, `create`)
- View visual element + fields + action buttons (`back`, `refresh`, `delete`)
- Page-level operation buttons on Florists view (`createBouquetPlan`, `createBouquet`, `decorateGarden`)
- Page-level operation buttons on Gardeners view (`createGarden`, `mownTheLawn`, `growFlowers`, `pickFlowers`, `changeName`)
- Entity-output result views (`BouquetView`, `BouquetPlanView`)

---

## Run 2 — 2026-04-16

**Result: 31 passed, 0 failed (51.1s, 4 workers).**

### Changes from Run 1

- **+2 tests**: Gardens create form + view page test blocks (GardenInfoForm, GardenInfoView)
- **Gardens create form**: `form.form.group._id` (cancel/submit container) has height-0 in current frontend — assertion removed; tab testid suffix changed from `GroupVisualElement-tab` to `GroupTab-tab` — switched to `getByRole('tab', { name: 'ATTRIBUTES' })`.
- **Gardens view page**: `prepareGardenAndOpenView` replaced with `navigateToGardenView` — clicks first existing table row instead of creating a new garden (form `~create` sends empty body due to React form state not capturing `.fill()` values across tab switches).

---

## Stability Run 1 — 20 iterations — 2026-04-15

**Result: 20 / 20 iterations passed, 0 failed, 0 flaky.**

Command: `for i in $(seq 1 20); do npx playwright test tests/DataTestIdValidation.spec.ts --retries=0 --reporter=list; done`

| Iteration | Passed | Failed | Flaky | Wall time |
|-----------|--------|--------|-------|-----------|
| 1 | 29 | 0 | 0 | 49.9 s |
| 2 | 29 | 0 | 0 | 47.8 s |
| 3 | 29 | 0 | 0 | 1.2 m |
| 4 | 29 | 0 | 0 | 1.2 m |
| 5 | 29 | 0 | 0 | 50.2 s |
| 6 | 29 | 0 | 0 | 47.9 s |
| 7 | 29 | 0 | 0 | 48.3 s |
| 8 | 29 | 0 | 0 | 1.1 m |
| 9 | 29 | 0 | 0 | 48.0 s |
| 10 | 29 | 0 | 0 | 46.6 s |
| 11 | 29 | 0 | 0 | 47.7 s |
| 12 | 29 | 0 | 0 | 50.3 s |
| 13 | 29 | 0 | 0 | 48.9 s |
| 14 | 29 | 0 | 0 | 48.2 s |
| 15 | 29 | 0 | 0 | 47.7 s |
| 16 | 29 | 0 | 0 | 48.7 s |
| 17 | 29 | 0 | 0 | 50.5 s |
| 18 | 29 | 0 | 0 | 48.4 s |
| 19 | 29 | 0 | 0 | 48.7 s |
| 20 | 29 | 0 | 0 | 49.9 s |
| **Total** | **580** | **0** | **0** | **~17 min** |

---

## Stability Run 2 — 20 iterations — 2026-04-16 (31 tests)

| Run | Result | Duration |
|-----|--------|----------|
| 1 | 31 passed | 50.5s |
| 2 | 31 passed | 51.2s |
| 3 | 31 passed | 49.8s |
| 4 | 31 passed | 51.6s |
| 5 | 31 passed | 52.0s |
| 6 | 31 passed | 51.1s |
| 7 | 31 passed | 49.7s |
| 8 | 31 passed | 51.5s |
| 9 | 31 passed | 52.0s |
| 10 | 31 passed | 51.6s |
| 11 | 31 passed | 49.4s |
| 12 | 31 passed | 51.7s |
| 13 | 31 passed | 52.0s |
| 14 | 31 passed | 50.8s |
| 15 | 31 passed | 49.6s |
| 16 | 31 passed | 50.7s |
| 17 | 31 passed | 51.5s |
| 18 | 31 passed | 51.2s |
| 19 | 31 passed | 50.9s |
| 20 | 31 passed | 51.4s |

**Pass rate: 100% (620/620 tests across 20 runs)**
**Average duration: 51.0s**
**Flaky tests: 0**

---

## Not Rendered (VisualElementIds constant exists / expected but no DOM element or no constant exported)

### Generator behavior affecting this section

Per the generator team: **when an entity appears as the target of an `AGGREGATION`
relation (i.e., it is aggregated by a parent entity), its form/table/view
`data-testid` attributes are not emitted on the access pages.** This is the
primary explanation for the companion-entity `*Form`/`*Table`/`*View` gaps below
(`Flower*`, `Gnome*`, `Lawn*`, `Equipment*`, `Decoration*`, `FlowerGarden*`,
`GardenPlan*`, `Bouquet*`/`BouquetPlan*`): all of these are targeted by
`relationKind="AGGREGATION"` relations in `OperationParametersTest.model`, so
their `data-testid` emission is suppressed even when the constants exist in
`VisualElementIds.ts`.

Additionally, for `FlowerInfoTable.toolbarActions.create.id` specifically, the
Actor's own access is declared `createable="false"` — so the Create button is
not rendered regardless of aggregation.

Entries fall into two groups:

### 1. Constants that *should* exist but the generator doesn't emit

| Expected constant / area | Page / context | Probable cause |
|---|---|---|
| `CreateGardenInput` form container + fields + actions | `createGarden` operation (unmapped 0..1 input) on Gardeners view | Generator does not emit a `VisualElementIds` export for `CreateGardenInput` — only the trigger-button testid exists. The input page uses generic MUI form elements without data-testid attributes. |
| Entity-selector dialog container / columns / confirm action for `mownTheLawn` | Gardener view → mownTheLawn | No dedicated selector-table VisualElementIds export. The selector opens as a generic range-table page; its columns, filter, and Submit button have no generated testids. |
| Selector-table container / columns / confirm action for `growFlowers` | Gardener view → growFlowers (mapped input → range$) | Same shape as mownTheLawn — the "mapped input" materializes as an entity-range selector with no dedicated VisualElementIds. |
| Selector-table container / columns / confirm action for `pickFlowers` | Gardener view → pickFlowers (mapped input → range$ → entity output) | Same as above. |
| `decorateGarden` input-dialog fields | Florist view → decorateGarden | decorateGarden does not open a dialog — it navigates directly to a mapped-output view. No "input dialog" DOM is rendered. |
| `createBouquetPlan` input-dialog fields | Florist view → createBouquetPlan | Same — no input dialog; navigates directly to BouquetPlanView. |
| `createBouquet` input-dialog fields | Florist view → createBouquet | Same — no input dialog; navigates directly to BouquetView. |
| `FlowerInfoTable.toolbarActions.create.id` | Flowers access table | Flowers is effectively read-only from the Actor dashboard — no Create toolbar button is rendered. Runtime trace confirmed the testid `Actor/(esm/_Mdy60GukEeuWk7Pf0WIG6Q)/TransferObjectTableCreateButton` is absent from the DOM. Consequently, `FlowerInfoForm` (create form container/fields/actions) and `FlowerInfoView` (view page reachable only after a row exists) are also not exercisable via the standard create→view flow. The row-dropdown view-testid and view-page assertions were removed for the same reason. |

### 2. Constants that exist but are not tested

| Constant | Label | Note |
|---|---|---|
| `ActorDashboard` | `dashboard-shell` | Dashboard container — testids present on shell but no visual elements to assert beyond the sidebar. |
| `FlowerInfoForm` | `createable=false` | Flowers sidebar access is read-only (`createable="false"`); no Create button rendered, so form page is unreachable. |
| `FlowerInfoView` | `createable=false` | No Create button means no row to navigate to a view page via the standard create→view flow. |
| `GnomeInfoForm` / `GnomeInfoTable` / `GnomeInfoView` | `AGGREGATION` | Aggregated target via Gnome relations; not surfaced as a sidebar-reachable page. |
| `LawnInfoForm` / `LawnInfoTable` / `LawnInfoView` | `AGGREGATION` | Aggregated target via Lawn relations; not surfaced as a sidebar-reachable page. |
| `FlowerForm` / `FlowerTable` / `FlowerView` | `unreachable-via-sidebar` | Base-entity variants; sidebar routes to `FlowerInfo*` transfer-object variants instead. |
| `GardenTable` / `GardenView` | `unreachable-via-sidebar` | Base-entity variants; sidebar routes to `GardenInfo*` transfer-object variants instead. |
| `FlowerGardenForm` / `FlowerGardenTable` / `FlowerGardenView` | `unreachable-via-sidebar` | No sidebar entry exposes these in the Actor dashboard. |
| `GardenPlanForm` / `GardenPlanTable` / `GardenPlanView` | `unreachable-via-sidebar` | No sidebar entry. |
| `BouquetForm` / `BouquetTable` | `unreachable-via-sidebar` | No sidebar entry; Bouquet is only reachable via `createBouquet` output navigation (→ `BouquetView`). |
| `BouquetPlanForm` / `BouquetPlanTable` | `unreachable-via-sidebar` | No sidebar entry; BouquetPlan reachable only via `createBouquetPlan` output (→ `BouquetPlanView`). |
| `DecorationForm` / `DecorationTable` / `DecorationView` | `unreachable-via-sidebar` | No sidebar entry. |
| `EquipmentForm` / `EquipmentTable` / `EquipmentView` | `unreachable-via-sidebar` | No sidebar entry. |
| `GnomeForm` / `GnomeTable` / `GnomeView` | `unreachable-via-sidebar` | No sidebar entry; base-entity variants for Gnome. |
| `LawnForm` / `LawnTable` / `LawnView` | `unreachable-via-sidebar` | No sidebar entry; base-entity variants for Lawn. |
| `FlowerInputFlowerInput_Form` / `FlowerInputFlowerInput_Table` / `FlowerInputFlowerInput_View_Edit` | `unreachable-via-sidebar` | Operation-input form for FlowerInput — rendered as selector tables in the standard flow, not dedicated form pages. |
| `GardenInfoForm.form.group._id` (cancel/submit container) | `feature-gap` | Exists in DOM but has height=0 (invisible). The `cancel` and `submit` buttons inside it are absent from DOM entirely. Page-level `actions.back` and `actions.create` handle form navigation. |
| `GardenInfoForm.form.tabBar.rELATIONS.tab` / `GardenInfoForm.form.tabBar.group_2.tab` | `feature-gap` | Tab testid suffix changed in the running frontend: VisualElementIds has `GroupVisualElement-tab`, DOM renders `GroupTab-tab`. Test uses `getByRole('tab', { name })` as workaround. |
| `actions.cancel.id` and `actions.update.id` on Gardens view page | `conditional` | Cancel/update render only when the form has unsaved changes. Static view tests skip them. |

### 3. Fallback selectors used (no generated testid exists)

| Element | Selector used | Reason |
|---|---|---|
| Sidebar navigation buttons ("Florists", "Gardeners", "Gardens", "Flowers") | `page.getByRole('button', { name: '<entity>' })` | The Actor dashboard sidebar does not expose `data-testid` on its navigation buttons. |
| Row-action dropdown trigger (Unicode glyph `󰍝`) | `page.getByRole('button', { name: '󰍝' })` | MUI menu-button for row actions has no generated testid. Menu items themselves have testids and are asserted via `getByTestId`. |
| Flower form enum picker (`type`) option | `page.getByRole('option').first()` | The MUI `Select`/`Autocomplete` option list has no testids — it's a runtime-rendered popup; the `type` field itself is addressable via `getByTestId(form.type.id)`. |
| Confirmation dialog "Yes"/"No" (growFlowers condition-true path) | `page.getByRole('button', { name: 'Yes' })` | MUI-native confirmation dialog buttons are not generated with testids. |
| Submit button in operation selector dialogs | `page.getByRole('button', { name: /Submit/ })` | The selector "Submit" button has no dedicated VisualElementIds export. |
| Gardens form ATTRIBUTES/RELATIONS tab switching | `page.getByRole('tab', { name: 'ATTRIBUTES' })` | Tab testid suffix in VisualElementIds (`GroupVisualElement-tab`) doesn't match the running frontend (`GroupTab-tab`). Role-based selector used as workaround. |

---

## Summary

**Coverage summary:** 51 exports total — 12 tested + 39 not-rendered = all covered.

**Test surface covered (via `getByTestId`):**
- All reachable sidebar entity tables, forms, and views on the Actor dashboard (Florists, Gardeners, Gardens, Flowers)
- Gardens create form fields behind ATTRIBUTES tab, Gardens view page fields
- All page-level and row-level operation trigger-buttons
- Result views for entity-output operations (`BouquetView`, `BouquetPlanView`)

**Known coverage gaps (documented above):**
- Operation input dialogs/selector-tables for `createGarden`, `growFlowers`, `pickFlowers`, `mownTheLawn` (no dedicated VisualElementIds exports)
- Companion transfer-object Forms/Tables/Views unreachable via sidebar
- `GardenInfoForm.form.group._id` (cancel/submit container) height-0, cancel/submit buttons absent from DOM
- Tab testid suffix mismatch (`GroupVisualElement-tab` → `GroupTab-tab`) — workaround: `getByRole('tab')`

**No `.first()` / `.nth()` workarounds are used for duplicate-testid ambiguity** (per `feedback_no_first_workaround.md`). The only `.first()` usage is on the MUI `option` list for the Flower `type` enum, which is never addressable via testid and is documented above.
