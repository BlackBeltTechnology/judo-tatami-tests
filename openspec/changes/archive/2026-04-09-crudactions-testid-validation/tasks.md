## 1. Setup

- [x] 1.1 Create `DataTestIdValidation.spec.ts` in `models/CRUDActionsTest/application/e2e/crudactions_test__actors__actor/playwright/tests/` with imports for `BoxManyRelationsBoxManyRelations`, `BoxManyRelationsForm`, `BoxManyRelationsView`, `BoxSingleRelationsBoxSingleRelations`, `BoxSingleRelationsForm`, `BoxSingleRelationsView` from VisualElementIds, plus test helpers
- [x] 1.2 Create `test-reports/testreport.md` with initial header (model, actor, test file, date)

## 2. BoxManyRelations Access Table

- [x] 2.1 Add test: navigate to "Many" access table and assert page container, table visual element, table, and toolbar buttons (filter, refresh, export, create, bulkDelete) have testids
- [x] 2.2 Add test: assert table columns (colour, size) have testids
- [x] 2.3 Add test: open filter dialog via filter button testid and assert dialogTitle, actionApply, actionClearAll testids
- [x] 2.4 Add test: create a BoxManyRelations row, then assert row actions (view, delete) have testids
- [x] 2.5 Run tests, update testreport.md with results

## 3. BoxManyRelations Create Form

- [x] 3.1 Add test: open create form and assert form container, visual element, Attributes group, colour field, size field, back button, and create button testids
- [x] 3.2 Add test: fill colour and select size using testid selectors, submit via create button testid, verify record appears in filtered table
- [x] 3.3 Run tests, update testreport.md

## 4. BoxManyRelations View Page

- [x] 4.1 Add test: navigate to a BoxManyRelations view page and assert page container, view element, and all group containers (Attributes, Derived Relations, Stored Containment Relations, Stored Association Relations) have testids
- [x] 4.2 Add test: assert view page fields (attributes.colour, attributes.size) and relation buttons (derivedRelations.bigThings, storedContainmentRelations.things) have testids
- [x] 4.3 Add test: assert view page actions (back, refresh, delete, update) have testids
- [x] 4.4 Add test: assert embedded Items table container and toolbar buttons (filter, refresh, create) have testids
- [x] 4.5 Add test: edit colour via testid selector, click update via testid, verify value persists
- [x] 4.6 Run tests, update testreport.md

## 5. BoxSingleRelations Access Table

- [x] 5.1 Add test: navigate to "Single" access table and assert page container, table, toolbar buttons, and columns (colour, size) have testids
- [x] 5.2 Run tests, update testreport.md

## 6. BoxSingleRelations Create Form

- [x] 6.1 Add test: open create form and assert form container, groups (Attributes, Derived Relations, Stored Containment Relations, Stored Association Relations), fields (colour, size), relation links (redLid, lining, lid), and action buttons have testids
- [x] 6.2 Run tests, update testreport.md

## 7. BoxSingleRelations View Page

- [x] 7.1 Add test: navigate to view page and assert page container, all groups, fields, relation links, and action buttons (back, refresh, delete, cancel, update) have testids
- [x] 7.2 Run tests, update testreport.md

## 8. Embedded Table Depth (High-Value Gaps)

- [x] 8.1 Add test: Items embedded table filter dialog — open filter via `items.toolbarActions.filter.id`, assert `${filterButtonId}-dialog-title`, `-action-apply`, add NAME filter via dropdown, assert `-action-clear-all`
- [x] 8.2 Add test: Items embedded table row actions — create an Item via `items.toolbarActions.create.id`, fill ItemInfoForm fields, submit, then assert `items.rowActions.rowDelete.id` (inline) and `items.rowActions.view.id` (via dropdown)
- [x] 8.3 Add test: ItemInfo sub-entity form — click Items create button, assert `ItemInfoForm._id`, `ItemInfoForm.form._id`, fields (name, size), and action buttons have testids
- [x] 8.4 Add test: RecycledItems association table `add` button — navigate to BoxManyRelations view, assert `recycledItems.toolbarActions.add.id` (`TabularReferenceTableAddSelectorOpenButton`) is visible
- [x] 8.5 Run new tests, update testreport.md

## 9. Final Validation

- [x] 9.1 Run full test suite 3 times to confirm stability
- [x] 9.2 Finalize testreport.md with summary, pass rates, and any discovered bugs
