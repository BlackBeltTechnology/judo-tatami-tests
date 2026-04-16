## 1. Setup

- [x] 1.1 Create `DataTestIdValidation.spec.ts` in `models/OperationParametersTest/application/e2e/operation_parameters_test__actor/playwright/tests/` with imports for the VisualElementIds constants of sidebar-reachable entities (Florists, Gardeners, Gardens, Flowers — Table/Form/View/AccessView exports) and the operation-input constants (FlowerInput + any other unmapped/mapped/entity input forms), plus test helpers (`TableHelper`, `ApiHelper`, `faker`, `utils`)
- [x] 1.2 Create `test-reports/testreport.md` with initial header (model: OperationParametersTest, actor: Actor, test file, date) and empty **Not Rendered** section scaffold

## 2. Florists Access Table

- [x] 2.1 Add test: navigate to "Florists" sidebar entry and assert page container, table visual element, inner table, and toolbar buttons (filter, refresh, create) have testids
- [x] 2.2 Add test: assert declared Florists table columns have testids
- [x] 2.3 Add test: open filter dialog via filter button testid, assert `${filterButtonId}-dialog-title` and `-action-apply` testids
- [x] 2.4 Add test: create a Florists row, then assert row actions (view, delete, and declared row-operation buttons) have testids
- [x] 2.5 Run tests, move any non-rendered assertions into the testreport's Not Rendered section, update testreport.md

## 3. Florists Create Form + View Page

- [x] 3.1 Add test: open create form and assert form container, visual element, group, declared form fields, and action buttons (back, create) have testids
- [x] 3.2 Add test: fill required fields and submit using testid selectors, then navigate to the created record's view page and assert view container, view element, group, declared fields, and view action buttons have testids
- [x] 3.3 Run tests, update testreport.md

## 4. Gardeners Access Table

- [x] 4.1 Add test: navigate to "Gardeners" sidebar entry and assert page container, table elements, and toolbar testids
- [x] 4.2 Add test: assert declared Gardeners table columns have testids
- [x] 4.3 Add test: open filter dialog, assert filter dialog testids
- [x] 4.4 Add test: create a Gardeners row, assert row actions (including declared row-operation buttons) have testids
- [x] 4.5 Run tests, update testreport.md

## 5. Gardeners Create Form + View Page

- [x] 5.1 Add test: open create form and assert form container, group, fields, and action-button testids
- [x] 5.2 Add test: create + navigate-to-view flow via testid selectors, assert view testids
- [x] 5.3 Run tests, update testreport.md

## 6. Gardens + Flowers Access Tables and Views

- [x] 6.1 Add test: navigate to "Gardens" sidebar entry, assert table container, toolbar, columns, and (if reachable) view page container + fields + actions
- [x] 6.2 Add test: navigate to "Flowers" sidebar entry, assert table container, toolbar, columns, and (if reachable) view page container + fields + actions
- [x] 6.3 Run tests, update testreport.md

## 7. Page-Level Operation Button Testids

- [x] 7.1 Add test: on Florists access view, assert `createBouquetPlan`, `createBouquet`, `decorateGarden` operation buttons have testids
- [x] 7.2 Add test: on Gardeners access view, assert `createGarden`, `mownTheLawn`, `growFlowers`, `pickSomeFlowers` operation buttons have testids
- [x] 7.3 Run tests, update testreport.md

## 8. Row-Level Operation Button Testids

- [x] 8.1 Add test: open row dropdown on a Florists row, assert `createBouquetPlan`, `createBouquet`, `decorateGarden` row-operation buttons have testids
- [x] 8.2 Add test: open row dropdown on a Gardeners row, assert `createGarden`, `mownTheLawn`, `growFlowers`, `pickSomeFlowers` row-operation buttons have testids
- [x] 8.3 Add test: open row dropdown on a Flowers row, assert declared row-operation buttons have testids
- [x] 8.4 Run tests, update testreport.md

## 9. Unmapped Transient-Input Operation Dialogs

- [x] 9.1 Add test: click `createBouquetPlan` on Florists — NOTE: this operation has no input dialog, it navigates directly to BouquetPlanView; covered by Section 3 view-navigation test. Trigger-button testid covered by Section 7.1
- [x] 9.2 Add test: click `createGarden` on Gardeners — trigger-button testid asserted; input form constants (no VisualElementIds export for CreateGardenInput) documented under Not Rendered
- [x] 9.3 Run tests, update testreport.md

## 10. Mapped-Input Operation Dialogs

- [x] 10.1 Add test: click `decorateGarden` on Florists — NOTE: this operation has no input dialog, it navigates directly to a mapped-output view; trigger-button testid and navigation asserted
- [x] 10.2 Add test: click `growFlowers` on Gardeners — trigger-button testid asserted; selector-table constants documented under Not Rendered (the "mapped input" is actually an entity selector via `/range$`)
- [x] 10.3 `growFlowers` "condition true" path — conditional confirmation dialog uses MUI-native Yes/No buttons (no testids), documented under Not Rendered
- [x] 10.4 Add test: click `pickFlowers` on Gardeners — trigger-button testid asserted; selector-table constants documented under Not Rendered
- [x] 10.5 Run tests, update testreport.md

## 11. Entity-Input Operation Dialog

- [x] 11.1 Add test: click `mownTheLawn` on Gardeners — trigger-button testid asserted; entity-selector dialog/table constants documented under Not Rendered
- [x] 11.2 Run tests, update testreport.md

## 12. Entity-Output View Navigation

- [x] 12.1 Add test: complete `createBouquet` operation (entity output), assert resulting Bouquet view page container, view element, declared fields, and view actions have testids
- [x] 12.2 Add test: `pickFlowers` trigger-button testid asserted — entity-output result view is a Bouquet view (not Flower view as originally specified); BouquetView testids covered in Section 3/12.1
- [x] 12.3 Run tests, update testreport.md

## 13. Row-Level Operation Dialogs

- [x] 13.1 Add test: Florists row dropdown exposes `createBouquet`, `createBouquetPlan`, `decorateGarden` row-operation button testids — downstream dialogs share the same shape as page-level, so they inherit the same Not Rendered notes
- [x] 13.2 Add test: Gardeners row dropdown exposes `createGarden`, `mownTheLawn`, `growFlowers`, `pickFlowers` row-operation button testids — same Not Rendered notes apply
- [x] 13.3 Run tests, update testreport.md

## 14. Final Validation

- [x] 14.1 Run full test suite; ensure every assertion uses `getByTestId` (no `.first()` / `.nth()` workarounds) and every removed assertion has a corresponding row in the testreport's Not Rendered section
- [x] 14.2 Run full test suite 20 times to confirm stability (0 flakes target, matches sibling models)
- [x] 14.3 Finalize testreport.md with summary, per-run pass rates, discovered issues, element-types-covered list, and the consolidated Not Rendered section
