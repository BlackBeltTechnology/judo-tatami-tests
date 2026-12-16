## Why

The suites assembled about 170 test ids by hand: `` `${rowId}::action::view` ``, `` `${rowId}::cell::name` ``, `` `${panel}::confirm` ``, `[data-testid^="…::row::"][data-testid$="::cell::name"]`. The grammar is owned by `@judo/test-ids`; both frontends render through it. A copy of the grammar in a spec does not follow a change in the package, and the failure then reads "element not found". The cause was one helper: `resolveRenderedRowId` returned the whole row test id, so a spec could only extend it by string concatenation.

## What Changes

- `TestIdHelper`: new `RowId` (`{ tableId, id }`) and builders on it: `rowOf`, `cellOf`, `rowActionOf`, `selectionOf` (package `get…FromId` builders and `getSelectionCellTestId`). New wrappers for package builders the specs needed: `tableGrid`, `tableLoading`, `pagination*`, `dialogContent`, `dialogClose`, `filterValueOption`, `filterPanelRole`. The five filter helpers that joined strings (`filterColumn`, `filterRemove`, `filterAdd`, `filterConfirm`, `filterCancel`) use the package builders.
- `TestIdHelper`: `ANY`, `matchingTestIds(pattern)` and `varyingPart(pattern, testId)`. A family of ids (all rows, all cells of a column, all options) is matched from a builder called with `ANY`, so a selector never restates the grammar.
- `TableHelper`: `resolveRenderedRowId` returns a `RowId`. New `getColumnCells`, `columnCellSelector`, `getSelectionCells`, `getRowActions`, `rowIdOfCell`, `rowIdOfSelection`, `rowIdOfRow`. `getRows`, `expectEmpty` and the filter enum option use builders.
- Specs and model helpers of the five suites use these helpers. No spec builds a test id with `::` any more.
- Two checks that could not fail are now real:
  - `RelationSelectorAvailability`: the "no add selector on the composition" check matched `::add` and the table `_id` in the button id; the add-selector button renders `::openaddselector` and carries no table `_id`. It now looks for the add-selector button inside each relation's table, with the association (1) as the control for the composition (0).
  - `GardenerFlows.confirmIfAsked` matched any element ending in `::confirm`; it now addresses the `confirmation` dialog, the id both engines render.
- `ManyRelationTable` and `TagRelation` address the add selector's add and back buttons through their page objects instead of name fragments.

## Capabilities

### New Capabilities

- `e2e-testid-helpers`: specs build every test id through the helpers on `@judo/test-ids`.

### Modified Capabilities

## Impact

`generator-template/.../helpers/TestIdHelper.ts.hbs`, `TableHelper.ts.hbs` and their five copies; specs and helpers of ActionGroupTest, CRUDActionsTest, DebateTest, OperationParametersTest, RelationTest. Behaviour of the two checks above changes from "always passes" to a real assertion.
