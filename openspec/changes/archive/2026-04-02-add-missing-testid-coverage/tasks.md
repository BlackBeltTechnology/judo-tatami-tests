## 1. Table Column Tests (testid-table-columns)

- [x] 1.1 Add test: `Galaxy table columns have testids` — navigate to Galaxies table, assert `getByTestId` for all 9 column IDs in `ViewGalaxyTable.table.table.columns.*` (name, real, constellation, magnitude, nakedEye, darkMatter, intergalacticDust, interstellarMedium, discovered)
- [x] 1.2 Add test: `Stars table column has testid` — navigate to Galaxy view, assert `getByTestId` for `ViewGalaxyView.view.group.group.stars.columns.name.id`

## 2. Row Action Tests (testid-row-actions)

- [x] 2.1 Add test: `Galaxy table row actions have testids` — navigate to Galaxies table, create a Galaxy via `prepareGalaxy`, filter to find it, assert row action testids (view, delete, createDarkMatter, createIntergalacticDust, createInterstellarMedium) on the first row
- [x] 2.2 Add test: `Stars table row actions have testids` — navigate to Galaxy view, create a Star, assert row action testids (view, remove, rowDelete) on the star row

## 3. Conditional Toolbar Tests (testid-conditional-toolbar)

- [x] 3.1 Add test: `Galaxy table export button has testid` — navigate to Galaxies table, assert `ViewGalaxyTable.table.table.toolbarActions.export.id` is visible
- [x] 3.2 Add test: `Galaxy table bulk delete button has testid when rows selected` — navigate to Galaxies table, select a row, assert `ViewGalaxyTable.table.table.toolbarActions.bulkDelete.id` is visible
- [x] 3.3 Add assertion in existing `embedded Stars table has testids` test: after creating stars, assert `stars.toolbarActions.clear.id` is visible (clear button appears when rows exist)

## 4. Stars Filter Dialog Tests (testid-stars-details)

- [x] 4.1 Add test: `Stars filter dialog testids work` — navigate to Galaxy view, open Stars filter dialog via `stars.toolbarActions.filter.id`, assert dialog-title and action-apply testids from `stars.filters.filter.*`
- [x] 4.2 Add assertion: after adding a Name filter in the Stars dialog, assert `stars.filters.filter.actionClearAll` is visible
- [x] 4.3 Add assertion in existing `embedded Stars table has testids` test: assert `stars.toolbarActions.export.id` is visible

## 5. Conditional Page Action Tests (testid-conditional-actions)

- [x] 5.1 Add assertion in existing `view page actions have testids` test: after modifying a field (already done for update button), also assert `ViewGalaxyView.actions.cancel.id` is visible
- [x] 5.2 Add assertion in existing `form fields and actions have testids` test: assert `ViewGalaxyForm.form._id` is visible

## 6. Run & Document

- [x] 6.1 Run all `DataTestIdValidation.spec.ts` tests and verify new tests pass or fail with expected bugs
- [x] 6.2 Document any new frontend `data-testid` bugs discovered in `/home/balazs/Asztal/prompts/testreport.md`
