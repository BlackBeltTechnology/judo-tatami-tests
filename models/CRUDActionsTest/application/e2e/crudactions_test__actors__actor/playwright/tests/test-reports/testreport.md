# DataTestIdValidation.spec.ts — Test Report

**Model:** CRUDActionsTest  
**Actor:** Actor  
**Test file:** `tests/DataTestIdValidation.spec.ts`  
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
