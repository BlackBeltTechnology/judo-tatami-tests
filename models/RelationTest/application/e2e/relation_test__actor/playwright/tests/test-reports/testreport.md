# DataTestIdValidation.spec.ts — Test Report

**Model:** RelationTest  
**Actor:** Actor  
**Test file:** `tests/DataTestIdValidation.spec.ts`  
**Date:** 2026-04-09

---

## Run 1 — 2026-04-09

| Metric | Value |
|--------|-------|
| Total tests | 16 |
| Passed | 16 |
| Failed | 0 |
| Duration | 22.2s |
| Workers | 4 |

### Test blocks

- **TransferObjectA Access Table** — page container, table, toolbar buttons, column, filter dialog, row actions
- **TransferObjectA Create Form** — form container, field input, relation tables/links, action buttons, create+verify
- **TransferObjectA View Page** — page container, view element, field, tab bar, tab groups, relation buttons, action buttons
- **InlineEditTransfer Table** — page container, table, toolbar buttons
- **InlineEditTransfer Create Form** — form container, field, relation tables, action buttons
- **InlineEditTransfer View/Edit** — page container, fields, relation tables, action buttons
- **TagContainerTransfer Table** — page container, table, toolbar buttons
- **TagContainerTransfer Create Form** — form container, field, relation tables, action buttons
- **TagContainerTransfer View/Edit** — page container, fields, relation tables, action buttons
- **TransferObjectH Table** — page container, table, toolbar buttons
- **TransferObjectH Create Form** — form container, fields, relation tables, action buttons
- **TransferObjectH View/Edit** — page container, fields, relation tables, action buttons

### Notes

- **InlineSingleAssociations** was removed — requires complex association setup (TransferObjectB records) not feasible for testid-only validation
- **TagContainerTransfer** duplicate `data-testid` bug was fixed in `judo-ui-react-template` (`Tags.tsx.hbs` — removed `data-testid={id}` from `<Autocomplete>` element)
- **TransferObjectA View** tab click uses `getByRole('tab', { name })` — tab elements don't render `data-testid` on the clickable button

---

## Stability Run — 20 iterations — 2026-04-09

| Run | Result | Duration |
|-----|--------|----------|
| 1 | 16 passed | 23.7s |
| 2 | 16 passed | 24.4s |
| 3 | 16 passed | 24.4s |
| 4 | 16 passed | 24.7s |
| 5 | 16 passed | 23.8s |
| 6 | 16 passed | 25.1s |
| 7 | 16 passed | 24.8s |
| 8 | 16 passed | 24.8s |
| 9 | 16 passed | 25.5s |
| 10 | 16 passed | 24.4s |
| 11 | 16 passed | 24.1s |
| 12 | 16 passed | 23.8s |
| 13 | 16 passed | 24.6s |
| 14 | 16 passed | 25.0s |
| 15 | 16 passed | 24.6s |
| 16 | 16 passed | 24.6s |
| 17 | 16 passed | 24.4s |
| 18 | 16 passed | 24.6s |
| 19 | 16 passed | 24.4s |
| 20 | 16 passed | 24.4s |

**Pass rate: 100% (320/320 tests across 20 runs)**  
**Average duration: 24.5s**  
**Flaky tests: 0**

---

## Summary

- **16 tests** covering 4 transfer object types (TransferObjectA, InlineEditTransfer, TagContainerTransfer, TransferObjectH) across table, form, and view pages
- **100% stability** over 20 consecutive runs (320 total test executions)
- **1 bug found and fixed**: duplicate `data-testid` on Tags `<Autocomplete>` component in `judo-ui-react-template`
- **1 test block removed**: InlineSingleAssociations (complex association prerequisites incompatible with testid-only validation scope)

---

## Not Rendered (VisualElementIds constant exists, no DOM element)

### Generator behavior affecting this section

Per the generator team: **when an entity appears as the target of a `relationKind="AGGREGATION"` relation, its form/table/view `data-testid` attributes are not emitted on access pages** (see `memory/project_aggregation_no_testid.md`). RelationTest's `.model` contains **13 AGGREGATION relations** targeting **3 distinct entity types**: TransferObjectC, TransferObjectE, TransferObjectH. `VisualElementIds` constants exist for these entities but their companion `*Form`/`*Table`/`*View` testids are suppressed on access pages. TransferObjectH is reachable through its own sidebar-level transfer-object variant (`TransferObjectHTransferObjectH_Table` / `_Form` / `_View_Edit`) and is exercised by the spec. TransferObjectC and TransferObjectE are reachable only through their aggregating parents and are not exercised by the current testid-only validation scope.

**Aggregation audit:** 3 aggregation targets audited — 1 asserted via a sidebar-reachable Info variant (TransferObjectH via `TransferObjectHTransferObjectH_Form`/`_Table`/`_View_Edit`), 2 listed below with the `AGGREGATION` label.

### Root-cause labels

Each row below is labelled with one of the five categories defined in the `testid-validation-quality-standards` spec: `AGGREGATION`, `createable=false`, `feature-gap`, `unreachable-via-sidebar`, `conditional`.

| Element | Label | Note |
|---|---|---|
| `TransferObjectTableExportButton` on all four access tables (`TransferObjectATransferObject_Table`, `InlineEditTransferInlineEditTransfer_Table`, `TagContainerTransferTagContainerTransfer_Table`, `TransferObjectHTransferObjectH_Table`) | `feature-gap` | Export button not emitted in access table toolbar DOM. Each "table container and toolbar testids are present" test asserts only `filter`, `refresh`, and `create`. |
| Tab clickable elements in `TransferObjectATransferObject_View.transferObject_View.tabBar` (Many/Single tabs) | `feature-gap` | Tab buttons do not render `data-testid`; the view test uses `getByRole('tab', { name })` to activate tabs (already noted in the run notes). |
| `actions.cancel.id` and `actions.update.id` on all four view/edit pages (`TransferObjectATransferObject_View`, `InlineEditTransferInlineEditTransfer_View_Edit`, `TagContainerTransferTagContainerTransfer_View_Edit`, `TransferObjectHTransferObjectH_View_Edit`) | `conditional` | Cancel/update render only when the form has unsaved changes. Static view tests skip them. |
| `TransferObjectCForm` / `TransferObjectCTable` / `TransferObjectCView` | `AGGREGATION` | Aggregated target on TransferObjectA's containment relations; not surfaced as a sidebar-reachable page. |
| `TransferObjectEForm` / `TransferObjectETable` / `TransferObjectEView` | `AGGREGATION` | Aggregated target on TransferObjectA's containment relations; not surfaced as a sidebar-reachable page. |
