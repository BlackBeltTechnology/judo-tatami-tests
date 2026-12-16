## 1. Helpers

- [x] 1.1 `TestIdHelper.ts.hbs`: `RowId`, `rowId`, `rowOf`, `cellOf`, `rowActionOf`, `selectionOf`; table, pagination, dialog and filter wrappers on package builders; `ANY`, `matchingTestIds`, `varyingPart`
- [x] 1.2 `TableHelper.ts.hbs`: `resolveRenderedRowId` returns `RowId`; `getColumnCells`, `columnCellSelector`, `getSelectionCells`, `getRowActions`, `rowIdOfCell`, `rowIdOfSelection`, `rowIdOfRow`; no hand-built ids
- [x] 1.3 The five helper copies equal the template
- [x] 1.4 Unit tests in `RelationTest/tests/TableHelper.spec.ts` (RowId round trip with `::` in the identity, `matchingTestIds`/`varyingPart`); they found the empty-suffix selector bug

## 2. Specs

- [x] 2.1 ActionGroupTest, CRUDActionsTest, DebateTest, OperationParametersTest, RelationTest specs and model helpers: no string literal with `::` (inventory script: 0 hits)
- [x] 2.2 `RowId` comparisons compare `.id` (CrudActionsOnManyRelationsTest `resolveSettledItemRowId`); no `RowId` in a template string
- [x] 2.3 `RelationSelectorAvailability` and `GardenerFlows.confirmIfAsked` assert what they claim (see proposal)

## 3. Verification

- [x] 3.1 Strict `tsc` clean on all five suites (apart from the build-generated `VisualElementIds`)
- [x] 3.2 Legacy-locator gate clean
- [x] 3.3 Tatami on the runtime engine: same result as the #287 base (same app, base specs vs new specs; no failure only in the new specs)
- [x] 3.4 Tatami on the React engine: same result as the #287 base (two new-only failures, both 5/5 green on rerun: flakes)
