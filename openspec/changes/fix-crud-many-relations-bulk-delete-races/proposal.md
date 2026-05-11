## Why

Two E2E tests in `CrudActionsOnManyRelationsTest.spec.ts` — `RecycledThings` and `CreateSmallItems` — still flake deterministically after a prior refactor that moved them off seed data onto test-owned entities (`X_TEST_needle_*`, `X_TEST_picture_*`, `X_TEST_book_*`). Both failures cluster around the bulk-delete path: the MUI DataGrid fully collapses to zero rows during the delete transition and settles at zero before the expected final state appears, and the subsequent Add-dialog lookup for a previously-added test entity times out — strongly suggesting the bulk-delete is catching a still-selected row that should no longer be in the selection set. A stable run of these two tests is required before the `JNG-6391_Test_Data-TestId` branch can be merged, so the fix needs to happen here rather than being deferred to a seed reset.

## What Changes

- **`CreateSmallItems` — post-bulkDelete grid wait** (line ~918): the current `toHaveCount(1)` fails because the grid transitions `3 → 0 → …` and the assertion's 5s window elapses while the grid is still at 0. Replace with a stability wait that tolerates the transient zero state and waits for the `bookName` row specifically to reappear (e.g., `expect(row-with-bookName).toBeVisible()` or waiting on the post-delete list refresh response) before clicking the cell.
- **`RecycledThings` — residual selection leak** (line ~744–746): the `toHaveCount(2)` gate passes, but the subsequent `bulkDelete` still deletes `needleName` — pointing to a lingering MUI DataGrid selection carried over from the earlier "Add needleName" flow or the intermediate row-level remove. Either (a) explicitly clear the DataGrid selection before `selectAllRows` (e.g., header-checkbox toggle or Escape), or (b) swap the "select-all then bulk-delete" pattern for per-row `rowActions.rowDelete` on the specific rows we intend to delete, which sidesteps MUI selection state entirely.
- **Optional: isolate each test's DataGrid state after filter/clear transitions** — document in a file-level comment that MUI DataGrid selection is sticky across filter/clear and must be explicitly reset when a test reuses a single grid across distinct bulk operations.

## Capabilities

### New Capabilities

- `crud-many-relations-test-stability`: Codifies the test-hygiene rules needed to keep `CrudActionsOnManyRelationsTest.spec.ts` deterministic under 4-worker parallel runs. Specifically the requirement that any test reusing a single MUI DataGrid across an Add-dialog selection and a subsequent bulk-delete MUST reset the grid's `rowSelectionModel` between the two interactions, and the requirement that post-delete row assertions target the specific surviving row (not an absolute `toHaveCount`) because the DataGrid passes through a transient zero-rows state.

### Modified Capabilities

*(none — no product-level requirement changes. The generated frontend and backend behavior is unchanged; only the test code is constrained.)*

## Impact

- **Scope**: single file — `models/CRUDActionsTest/application/e2e/crudactions_test__actors__actor/playwright/tests/CrudActionsOnManyRelationsTest.spec.ts`
- **Tests affected**: `Test Create, Update, Delete, Add, Remove on Association/Association (RecycledThings)` and `Test Create, Update, Delete, Add, Remove on Association/Association (CreateSmallItems)`
- **No product/runtime/generator code changes.** No changes to templates, models, or generated artifacts.
- **No API, DB, or Karaf feature impact.** No version bumps.
- **Risk**: low — changes are confined to test assertions/waits and DataGrid interaction idioms. The other 7 tests in the file (6 passing, 1 skipped) must remain green; the 5 existing passing tests in `CrudActionsOnSingleRelationsTest.spec.ts` and 19 in `DataTestIdValidation.spec.ts` are not touched but will be re-run for regression.
- **Branch**: `feature/JNG-6391_Test_Data-TestId` — blocks merge to `develop` until these two tests pass cleanly at `--retries=0` with 4 workers.
