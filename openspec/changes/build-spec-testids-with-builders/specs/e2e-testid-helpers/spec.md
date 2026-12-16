## ADDED Requirements

### Requirement: Specs build test ids through the package builders

A spec or model helper SHALL NOT assemble a test id from string parts that restate the `@judo/test-ids` grammar (`::row::`, `::cell::`, `::action::`, `::option::`, `::pagination`, `::filter-panel`, `dialog::`). It SHALL use `testIds` helpers that call the package builders. A row found by a visible value SHALL be kept as a `RowId` (`{ tableId, id }`), and its row, cell, action and selection ids SHALL be built from it.

#### Scenario: Row action of a row found by value

- **WHEN** a spec resolves the row whose `name` cell is `Alpha` and opens its view action
- **THEN** it calls `tables.resolveRenderedRowId(page, table, 'name', 'Alpha')`, which returns a `RowId`, and clicks `testIds.rowActionOf(rowId, 'view')`

#### Scenario: No hand-built ids remain

- **WHEN** the specs and model helpers of the five suites are searched for a string literal containing `::`
- **THEN** none is found, apart from the fixture DOM in the helpers' own unit tests

### Requirement: Families of test ids are matched from a builder

A selector that matches several test ids (every row of a table, every cell of a column, every option of a field) SHALL be built by `matchingTestIds(pattern)`, where `pattern` is a builder result with `ANY` in place of the varying part. An empty prefix or suffix SHALL be left out of the selector. `varyingPart(pattern, testId)` SHALL return the part of `testId` at `ANY` and SHALL throw when `testId` does not match.

#### Scenario: Options of an enum field

- **WHEN** a field renders the options `RED` and `GREEN`
- **THEN** `page.locator(matchingTestIds(testIds.enumOption(fieldId, ANY)))` finds both, and `varyingPart` of the first returns `RED`

#### Scenario: Identity with the separator in it

- **WHEN** a row renders the identity `opaque::id+/=`
- **THEN** `resolveRenderedRowId` returns that identity unchanged, and `rowOf`, `cellOf`, `rowActionOf`, `selectionOf` reproduce the rendered ids
