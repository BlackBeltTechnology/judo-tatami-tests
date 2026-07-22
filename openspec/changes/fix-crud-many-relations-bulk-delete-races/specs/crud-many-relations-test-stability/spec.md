## ADDED Requirements

### Requirement: Tests reusing a DataGrid across selection-bearing interactions and bulk-delete SHALL clear the rowSelectionModel by remount OR avoid bulkDelete entirely via per-row actions

Any Playwright test in `models/CRUDActionsTest/application/e2e/crudactions_test__actors__actor/playwright/tests/CrudActionsOnManyRelationsTest.spec.ts` (or a test following the same pattern on another model) that performs a `bulkDelete` on a MUI DataGrid after the same grid has previously been involved in a `selectAllRows` + `bulkRemove`, an Add-dialog row selection, or a `rowActions.remove` SHALL use one of two mechanisms to avoid stale-selection leakage:

1. **Grid remount via `Back` → re-open the relation page** (preferred where reliable): destroys and recreates the DataGrid instance with an empty `rowSelectionModel`, then proceeds with the original `selectAllRows` + `bulkDelete` flow. A `toHaveCount` gate SHALL follow the remount to wait for the fresh grid to finish rendering.
2. **Per-row `Delete` via the `󰍝` row-action menu** (fallback when remount is unreliable, e.g., on relations with `rangeType="DERIVED"`): bypasses the bulk path entirely; each target row is deleted individually via the row's dropdown menu. This trade-off loses `bulkDelete` toolbar coverage at that specific site and SHALL be justified in an inline comment naming the reason remount was not used.

The MUI DataGrid retains row selection across filter changes, clear-filter, Add-dialog open/close cycles, `bulkRemove`, and `rowActions.remove`. A previously-selected row that is subsequently filtered-away or removed from the relation stays in the `rowSelectionModel` as an off-screen phantom id and is silently re-included by the next `bulkDelete`. The scoped "Select all rows" header checkbox in this build is a **deselect-only** control — it does nothing when no rows are currently visibly selected, and when some are it only deselects the currently-visible subset — so it cannot be used as a reset.

#### Scenario: RecycledThings remounts its grid before the bulk-delete

- **WHEN** the `RecycledThings` test has completed an earlier `selectAllRows` + `bulkRemove` that captured `needleName` and `pictureName` in the DataGrid's `rowSelectionModel`, and later added `needleName` back via Add-dialog + `rowActions.remove` cycles
- **AND** the test is about to invoke `selectAllRows` followed by `bulkDelete` on `name0/big` and `name1/tiny`
- **THEN** immediately before `selectAllRows`, the test SHALL click the `Back` button (wrapped with `triggerAndWaitWithRegex(..., /.*get$/)`) and then click `󰠷 RecycledThings` via `navigateToCollectionRelationButton` to remount the grid
- **AND** the remount SHALL be followed by `expect(Things-table row-checkboxes).toHaveCount(2)` to gate on grid render
- **AND** the subsequent `bulkDelete` SHALL delete only `name0` and `name1` from the system, leaving `needleName/tiny` available for the next Add-dialog filter

#### Scenario: CreateSmallItems uses per-row Delete menu instead of bulkDelete

- **WHEN** the `CreateSmallItems` test has previously captured `bookName` in the DataGrid's `rowSelectionModel` via Add-dialog check and later created `name0/big` and `name1/small` in the `CreateSmallItems` relation
- **AND** the test needs to delete `name0/big` and `name1/small` from the system, leaving `bookName/small` in the relation
- **THEN** the test SHALL delete each row via its `getByRole('row', { name: ... }).getByRole('button', { name: '󰍝' }).click()` → `menuitem Delete` → `triggerAndWaitWithRegex(Yes, /.*list$/)` sequence, one row at a time
- **AND** the test SHALL NOT use `bulkDelete` + `Execute Operation(s)` at this site because a grid remount on this relation (which has `rangeType="DERIVED"` + `rangeExpression="size==small"`) does not reliably rehydrate the full relation contents
- **AND** after both per-row deletes, `expect(getByRole('row', { name: \`Select row ${bookName} small\` })).toBeVisible()` SHALL confirm the remaining row before the subsequent cell click
- **AND** the inline comment at this site SHALL name the reason per-row is used (DERIVED rangeExpression + Add-dialog phantom) and acknowledge the lost `bulkDelete` coverage

#### Scenario: The "Select all rows" header checkbox SHALL NOT be used as a selection reset

- **WHEN** a reader inspects the DataGrid reset sites in this file
- **THEN** neither `.check()` + `.uncheck()` nor any single-click idiom on the `Select all rows` header SHALL be used as the reset mechanism
- **AND** the inline comment at each reset site SHALL explicitly call out that the header is deselect-only and cannot reach off-screen phantom selections

### Requirement: Post-bulk-delete row assertions SHALL target the specific surviving row

After a `bulkDelete` on a DataGrid that is expected to leave N specific rows, tests SHALL assert visibility of each surviving row by its unique `getByRole('row', { name: ... })` locator, not by an absolute `toHaveCount(N)` on the table's row-checkbox set. The DataGrid passes through a transient zero-rows state during the delete's re-render; a `toHaveCount(1)` assertion can settle at 0 before the final row reappears and expire its timeout window, producing a false negative.

#### Scenario: CreateSmallItems asserts bookName visibility after delete

- **WHEN** the `CreateSmallItems` test completes `bulkDelete` on two rows with `bookName/small` remaining
- **THEN** the test SHALL assert `expect(getByRole('row', { name: \`Select row ${bookName} small\` })).toBeVisible()` with the default timeout
- **AND** the test SHALL NOT rely on `toHaveCount(1)` scoped to the table's row-checkbox set for this wait

#### Scenario: The test helper comment documents the selection-leak pattern

- **WHEN** a reader opens `CrudActionsOnManyRelationsTest.spec.ts` and inspects the `selectAllRows` local helper
- **THEN** a comment at or near the helper SHALL explain the MUI DataGrid sticky-selection behavior and point to the header-toggle reset idiom used in the two fixed tests
- **AND** the comment SHALL flag that this is a workaround for a product-level concern (sticky `rowSelectionModel`) rather than a permanent test pattern, with a note that a helper-level reset could subsume this if the frontend team exposes an explicit "clear selection" action testid

### Requirement: The two refactored tests SHALL NOT reintroduce seed-data dependency

`RecycledThings` and `CreateSmallItems` SHALL continue to create their own `TEST_DATA_PREFIX + 'needle_' + faker.string.alpha(8)` / `'picture_' + …` / `'book_' + …` entities at test start, via the Box's Things composition page (for `needle`/`picture`) and the Box-Create dialog's inline Items sub-form (for `book`). The tests SHALL NOT reference the plain seed names `needle`, `picture`, or `book` for rows they expect to be present in the system pool.

#### Scenario: RecycledThings uses unique needle and picture names end-to-end

- **WHEN** the `RecycledThings` test runs under any DB state (fresh-seeded, partially-corrupted, or fully-drained of seed Things)
- **THEN** every filter, row-name match, `toContainText`, and `not.toContainText` assertion involving a needle- or picture-typed Thing SHALL reference `needleName` / `pictureName` (the per-test unique strings) — not the bare seed names

#### Scenario: CreateSmallItems uses a unique book name end-to-end

- **WHEN** the `CreateSmallItems` test runs under any DB state
- **THEN** every filter, gridcell click, and assertion that previously referenced `book` SHALL reference `bookName` (the per-test unique string)
