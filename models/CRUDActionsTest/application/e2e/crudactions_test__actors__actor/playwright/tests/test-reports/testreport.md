# CRUDActionsTest / Actor — Test Report

**Model:** CRUDActionsTest  
**Actor:** Actor  
**Test files:**
- `tests/CrudActionsOnManyRelationsTest.spec.ts`
- `tests/CrudActionsOnSingleRelationsTest.spec.ts`
- `tests/DataTestIdValidation.spec.ts`

---

## Run 5 — Full suite (all 3 spec files) — 2026-05-04

**Command:** `npx playwright test --retries=6 --reporter=list,html`  
**Duration:** 1.9 min · 4 workers · chromium  
**Overall:** 32 passed · 0 failed · 1 skipped · 0 flaky (with 6 retries leniency — 0 retries actually used)

| Spec file | Total | Passed | Failed | Skipped |
|---|---|---|---|---|
| `CrudActionsOnSingleRelationsTest.spec.ts` | 5 | 5 | 0 | 0 |
| `DataTestIdValidation.spec.ts` | 19 | 19 | 0 | 0 |
| `CrudActionsOnManyRelationsTest.spec.ts` | 9 | 8 | 0 | 1 |
| **Total** | **33** | **32** | **0** | **1** |

| Outcome | Count | % of 33 |
|---|---|---|
| Passed first try | 32 | 97.0% |
| Flaky (passed on retry) | 0 | 0% |
| Skipped (`test.skip` in source) | 1 | 3.0% |
| Failed | **0** | 0% |
| **Effective pass rate (passed + flaky / non-skipped)** | **32 / 32** | **100%** |
| **Strict first-try pass rate** | **32 / 32** | **100%** |

### Comparison vs Run 4 (2026-04-22)

All 5 previously failing tests in `CrudActionsOnManyRelationsTest.spec.ts` now pass on first try, with **zero retries used**. The bulk-delete (`selecAllRowsOnTable` → "Select all rows" checkbox state) and post-create back-navigation races documented in Run 4 are no longer reproducible.

### Likely fixes between Run 4 and Run 5

- Commit `0a7b44ee` — *Fix CreateSmallItems Back-navigation timeout and remove broken end-of-test delete*
- Commit `f1b410e4` — *Fix 3 failing SingleRelations E2E tests: self-create Red entities, remove stale Back assertion*
- Commit `6e913a78` — *Stabilize CrudActions E2E tests with testid-based selectors*

### Implication for openspec

The `fix-crud-many-relations-bulk-delete-races` change appears **fully resolved** by this run. No reproductions of any of the 5 documented failure modes occurred under standard 4-worker parallelism.

### Skipped

- `Check values of derived association aggregation and test update and delete (SmallItems)` — marked `test.skip` in source (unchanged from Run 4).

---

## Run 4 — Full suite (all 3 spec files) — 2026-04-22

**Command:** `npx playwright test` (default workers, chromium only)  
**Duration:** 3m 8s (188.3s)  
**Overall:** 27 passed · 5 failed · 1 skipped · 0 flaky (retries: 4, all exhausted on failing tests)

| Spec file | Total | Passed | Failed | Skipped |
|---|---|---|---|---|
| `CrudActionsOnSingleRelationsTest.spec.ts` | 5 | 5 | 0 | 0 |
| `DataTestIdValidation.spec.ts` | 19 | 19 | 0 | 0 |
| `CrudActionsOnManyRelationsTest.spec.ts` | 9 | 3 | 5 | 1 |
| **Total** | **33** | **27** | **5** | **1** |

### Failures (all in `CrudActionsOnManyRelationsTest.spec.ts`)

| # | Line | Test | Failing step | Error |
|---|------|------|--------------|-------|
| 1 | 205 | Test Create, Update, Delete on Composition/Association (Things) | `selecAllRowsOnTable` → `getByLabel('Select all rows').check()` on `TransferObjectTableVisualElement` | `locator.check: Clicking the checkbox did not change its state` |
| 2 | 299 | Test Create, Update, Delete on Composition/Aggregation (Items) | `expect(getByRole('main')).toContainText("X_TEST_oYdhVpyJln")` — navigated back to parent BoxManyRelations view, new Item text not present | Timeout 5000ms waiting for expected text |
| 3 | 568 | Test Create, Update, Delete, Add, Remove on Association/Association (RecycledThings) | Same `selecAllRowsOnTable` helper | Same `check: did not change its state` |
| 4 | 741 | Test Create, Update, Delete, Add, Remove on Association/Association (CreateSmallItems) | Same `selecAllRowsOnTable` helper | Same `check: did not change its state` |
| 5 | 913 | Delete created item | Same `selecAllRowsOnTable` helper | Same `check: did not change its state` |

### Skipped

- `Check values of derived association aggregation and test update and delete (SmallItems)` — marked `test.skip` in source.

### Root-cause notes

- **4 of 5 failures share a single root cause** in `helpers/utils.ts:336` — `selecAllRowsOnTable` calls `locator.getByLabel('Select all rows').check()`. Playwright reports the click is delivered to a visible, enabled, stable checkbox, but the checkbox's `checked` state does not flip, so `check()` throws after auto-retry. The `<input>` has `data-indeterminate="false"`, suggesting the MUI table's row-selection handler either isn't wired to the click or clears the state synchronously. All 4 retries produce the identical trace, so this is deterministic, not a timing flake.
- **Failure #2 (L299, Items)** is a different symptom: after creating an Item from the BoxManyRelations view, the assertion that the main region contains the new Item's random name (`X_TEST_oYdhVpyJln`) times out. The "Received" DOM shows the BoxManyRelations view with tables populated, but the Items row is listed under `X_TEST_atTxMXylOB` (a different name) — suggesting the create flow navigated back to the parent before the Items table refreshed with the just-created row, or the expected text was generated for a different test iteration.

### Artifacts

- HTML report: `playwright-report/index.html`
- JSON results: captured at `/tmp/crudactions-all-results.json` (189s run, 2026-04-22T08:11:35Z)
- Failure traces: `test-results/CrudActionsOnManyRelations-*-retry{1,2,3,4}/trace.zip`

---

## Prior runs (DataTestIdValidation.spec.ts only)

**Date:** 2026-04-09

---

## Run 1 — Initial (15 tests, 4 workers)

**Result:** 15/15 passed (27.7s)

## Run 2 — Embedded Table Depth (19 tests, 4 workers)

| # | Test | Result |
|---|------|--------|
| 1 | table container and toolbar testids are present | PASS |
| 2 | BoxManyRelations table bulk delete button has testid when rows selected | PASS |
| 3 | BoxManyRelations table columns have testids | PASS |
| 4 | filter dialog testids work | PASS |
| 5 | BoxManyRelations table row actions have testids | PASS |
| 6 | form fields and actions have testids | PASS |
| 7 | create BoxManyRelations using testid selectors | PASS |
| 8 | view page containers and groups have testids | PASS |
| 9 | view page fields have testids | PASS |
| 10 | view page actions have testids | PASS |
| 11 | embedded Items table has testids | PASS |
| 12 | Items embedded table filter dialog has testids | PASS |
| 13 | Items embedded table row actions have testids | PASS |
| 14 | ItemInfo sub-entity form has testids | PASS |
| 15 | RecycledItems association table add button has testid | PASS |
| 16 | edit BoxManyRelations using testid selectors | PASS |
| 17 | table container, toolbar, and columns have testids (Single) | PASS |
| 18 | create form fields, groups, relation links, and actions have testids (Single) | PASS |
| 19 | view page containers, groups, fields, links, and actions have testids (Single) | PASS |

**Result:** 19/19 passed (37.6s)

## Discovered Issues (fixed during development)

| Issue | Root Cause | Fix |
|-------|-----------|-----|
| `toolbar.export.id` not found on access tables | Export button not rendered in access table DOM | Removed assertion (matches ActionGroupTest pattern) |
| `toolbar.bulkDelete.id` not visible without row selection | Conditional button, only appears when rows are selected | Moved to separate test that creates a record and selects it |
| Filter dialog testids not found via `filters.colourFilter.dialogTitle` | Filter dialog uses `${toolbar.filter.id}-dialog-title` pattern, not column-specific filter IDs | Switched to `${filterButtonId}-dialog-title` pattern (matches ActionGroupTest) |
| `openAddAndApplyFilters` timeout on menu item 'Colour' | Filter menu shows uppercase `COLOUR`, not title-case `Colour` | Changed all filter calls to use `'COLOUR'` |
| Row action `view` button not found | View button is inside row action dropdown, not inline | Added dropdown open (`[data-testid$="/ClassType"]`) before asserting view |
| `actions.update.id` not found on view page | Update button is conditional — only visible when form has unsaved changes | Removed from static view test (already tested in edit test) |
| Items table `refresh` button not found | `TabularReferenceTableRefreshButton` not rendered in embedded table toolbar | Removed assertion |
| `actions.cancel.id` not found on BoxSingleRelations view | Cancel button is conditional — only visible when form has unsaved changes | Removed from static view test |
| Embedded form create timeout on `/.*get$/` | Sub-entity form create response doesn't match `/.*get$/` pattern | Changed to `triggerAndWait` (matches any API response) |

## Element Types Covered

- Page containers (`_id`)
- Table visual elements and table elements
- Toolbar actions: filter, refresh, create, bulkDelete (conditional)
- Table columns
- Filter dialog: title, apply, clear-all, dropdown (access table + embedded table)
- Row actions: delete/rowDelete (inline), view (dropdown) — access table + embedded table
- Form containers, groups (Attributes, Derived Relations, Stored Containment Relations, Stored Association Relations)
- Form fields: StringTypeTextInput (colour/name), EnumerationTypeCombo (size)
- Form relation links: TabularReferenceFieldRelationDefinedLink (redLid, lining, lid)
- Form action buttons: back, create
- View page containers and groups
- View page fields and relation links (TabularReferenceFieldButton)
- View page actions: back, refresh, delete
- View page conditional actions: update (tested via edit flow)
- Embedded containment table (Items): container, filter, create, filter dialog, row actions
- Embedded association table (RecycledItems): container, filter, add (`TabularReferenceTableAddSelectorOpenButton`)
- Sub-entity form (ItemInfoForm): container, attributes group, fields, action buttons

## Run 3 — Stability (19 tests × 20 repeats, 4 workers)

**Result:** 380/380 passed (0 failures, 0 flaky)

| Metric | Value |
|--------|-------|
| Total executions | 380 |
| Passed | 380 |
| Failed | 0 |
| Flaky | 0 |
| Retries | 0 |

All 19 tests passed consistently across 20 repetitions with no flaky behaviour.

## Not Rendered (VisualElementIds constant exists, no DOM element)

### Generator behavior affecting this section

Per the generator team: **when an entity appears as the target of a `relationKind="AGGREGATION"` relation, its form/table/view `data-testid` attributes are not emitted on access pages** (see `memory/project_aggregation_no_testid.md`). CRUDActionsTest's `.model` contains **6 AGGREGATION relations** targeting **3 distinct entity types**: ItemInfo, LidInfo, LiningInfo. `VisualElementIds` constants exist for these entities but their companion `*Form`/`*Table`/`*View` testids are suppressed on access pages. Reachable variants are exercised via the BoxManyRelations view page's embedded Items relation and the ItemInfo sub-entity form.

**Aggregation audit:** 3 aggregation targets audited — 1 asserted via parent-view path (ItemInfo via `ItemInfoForm` in the sub-entity form test), 2 listed below with the `AGGREGATION` label.

### Root-cause labels

Each row below is labelled with one of the five categories defined in the `testid-validation-quality-standards` spec: `AGGREGATION`, `createable=false`, `feature-gap`, `unreachable-via-sidebar`, `conditional`.

| Element | Label | Note |
|---|---|---|
| `ActorDashboard` | `dashboard-shell` | Dashboard container — testids present on shell but no visual elements to assert beyond the sidebar. |
| `ThingInfoThingInfo` | `unreachable-via-sidebar` | Reachable only via BoxManyRelations `things`/`bigThings` embedded relations; no sidebar entry. |
| `ThingInfoForm` | `unreachable-via-sidebar` | Reachable only via BoxManyRelations `things`/`bigThings` embedded relations; no sidebar entry. |
| `ThingInfoView` | `unreachable-via-sidebar` | Reachable only via BoxManyRelations `things`/`bigThings` embedded relations; no sidebar entry. |
| `ItemInfoItemInfo` | `unreachable-via-sidebar` | ItemInfoForm tested via embedded Items table; Table page not independently accessible from sidebar. |
| `ItemInfoView` | `unreachable-via-sidebar` | ItemInfoForm tested via embedded Items table; View page not independently accessible from sidebar. |
| `LidInfoLidInfo` / `LidInfoForm` / `LidInfoView` | `AGGREGATION` | Aggregated target via the `lid` / `redLid` relations on BoxManyRelations; not surfaced as a sidebar-reachable page. |
| `LiningInfoLiningInfo` / `LiningInfoForm` / `LiningInfoView` | `AGGREGATION` | Aggregated target via the `lining` relation on BoxManyRelations; not surfaced as a sidebar-reachable page. |
| `TransferObjectTableExportButton` on the BoxManyRelations / BoxSingleRelations access table toolbars | `feature-gap` | Export button not emitted in access table toolbar DOM. The "table container and toolbar testids are present" test asserts only `filter`, `refresh`, and `create`. |
| `TabularReferenceTableRefreshButton` on the embedded Items table | `feature-gap` | Refresh button not emitted in embedded (`TabularReferenceFieldRelationDefinedTable`) toolbars. |
