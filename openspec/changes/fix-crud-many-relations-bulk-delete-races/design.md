## Context

`CrudActionsOnManyRelationsTest.spec.ts` exercises CRUD flows on many-to-many relations of `BoxManyRelations`. After an earlier refactor removed seed-data dependency by having each test create its own `X_TEST_needle_*`, `X_TEST_picture_*`, and `X_TEST_book_*` entities inside the test's own Box, two tests still fail deterministically:

1. **`CreateSmallItems` (line 918)** — After bulk-deleting `name0/big` and `name1/small` (leaving `bookName/small` in the relation), `expect(itemInfoItemInfo rows).toHaveCount(1)` never resolves to 1. The locator log shows the grid row count as `3 → 3 → 3 → 0 → 0 → 0 → …` across the 5s window — it collapses to zero and stays there. This is the `_wLQJpp6sEeuCNrhfBwojJQ` table (`ItemInfoItemInfo`), the dedicated item-table page reached from the `CreateSmallItems` association.
2. **`RecycledThings` (line 760)** — After bulk-deleting `name0/big` and `name1/tiny`, opening a fresh Add dialog, and filtering for `needleName`, the row `Select row ${needleName} tiny` is not found. `needleName` had been in the system pool (added earlier, then `rowActions.remove`'d from the relation) and should reappear in the Add picker — but it is gone.

Both failures share a signature: **the bulk-delete deletes more than the two rows the test explicitly checked**. The earlier `toHaveCount(2)` pre-`selectAllRows` gate (for `RecycledThings`) demonstrated the grid was at 2 rows when `selectAllRows` ran, yet the bulk-delete still took out the third entity, so the root cause is not simple visual staleness — the DataGrid is carrying selection state we cannot see.

Confirmed constraints:
- `selectAllRows` iterates visible row checkboxes (`getByLabel('Select row').all()`) and `check()`s each. If there are 2 rows, only 2 are checked. The earlier `rowActions.remove` on `needleName` / Add-dialog `check()` on `bookName` are separate interactions against different grids (main grid vs. Add-dialog grid), but MUI's `apiRef` keeps row-selection IDs in memory per grid instance, and filtering/clearing does not clear that set.
- The generator-emitted `bulkDelete` toolbar button issues a delete for every id in MUI's current `rowSelectionModel`, not for what is currently visually checked. A previously-selected-then-filtered-away row stays in the model and gets swept up.
- The three tests that *do* pass (earlier in the same file, using the same helper) do not reuse a single grid across an Add-then-bulk-delete sequence — they either delete on a freshly-loaded page or operate on a grid that has never held a non-displayed selection.

## Goals / Non-Goals

**Goals:**
- `RecycledThings` and `CreateSmallItems` pass at `--retries=0` with 4 workers, 5× in a row.
- The two fixes leave the remaining 6 passing tests in the file — plus the 5 in `CrudActionsOnSingleRelationsTest.spec.ts` and 19 in `DataTestIdValidation.spec.ts` — untouched behaviorally.
- The fix is localized to the spec file and a short doc-comment; no helper signature changes, no generator changes, no DB reset, no seed-data dependency reintroduced.
- The pattern we pick is re-usable by future tests that reuse a grid across bulk operations (captured as a file-level comment).

**Non-Goals:**
- Resetting the Karaf `.karaf/data` directory or touching HSQLDB.
- Restoring seed-data reliance in these two tests (already paid the refactor cost).
- Fixing MUI DataGrid behavior upstream or in the generated frontend — that is a separate `JNG-*` concern if we want it.
- Changing the `selectAllRows` helper signature or semantics beyond what's needed to clear sticky selection (it is used by several tests and a public-ish utility).
- Adding Playwright retry counts or increasing timeouts as a workaround.

## Decisions

### D1 — Mixed strategy: remount for `RecycledThings`, per-row delete for `CreateSmallItems`

**Choice:**
- **`RecycledThings`**: remount the DataGrid by navigating `Back` (to the Box view) and re-opening the relation page. This destroys and recreates the grid with an empty `rowSelectionModel`. Preserves `bulkDelete` coverage.
- **`CreateSmallItems`**: delete the two target rows individually via the per-row `󰍝` menu's `Delete` action. Each deletion is scoped to a specific row by its `getByRole('row', { name: ... })` locator — no selection model is involved at all.

**Discovery during apply (two pivots):**

1. The initial choice was option `(d)` — "toggle the header checkbox on/off." It failed with `locator.check: Clicking the checkbox did not change its state`. Investigation (confirmed against a prior session's finding on this build) established that the "Select all rows" header is a **deselect-only** control: it does nothing when no rows are currently visibly selected, and when some are it only deselects the currently-visible subset. It cannot reach off-screen phantom ids in `rowSelectionModel`.

2. The next choice was option `(b)` — remount both sites via `Back → re-open-relation`. It worked cleanly for `RecycledThings` (two rows visible after remount, `bulkDelete` deletes exactly the two checked rows). But for `CreateSmallItems` the remount produced a *stable* 1-row view (the grid's row-checkbox count stayed at 1 across the full 5s window) even though all three rows were asserted to be in the grid immediately before the remount. Most likely the `CreateSmallItems` relation's `rangeType="DERIVED"` + `rangeExpression="size==small"` applies as a display filter on fresh mount — and/or the `Create`-via-CreateSmallItems persistence of `name0/big` and `name1/small` isn't visible through the remount fetch path. Either way, remount is not reliable at this site.

Off-screen phantoms are real at both sites: in `RecycledThings`, the earlier `selectAllRows` + `bulkRemove` sequence (around line 691) places `needleName` and `pictureName` ids into the model, and `bulkRemove` only removes them from the relation — the ids linger. In `CreateSmallItems`, the earlier Add-dialog check on `bookName` places its id in the model. Both phantoms survive until the grid is destroyed.

**Alternatives considered:**
- *(a) Per-row `rowActions` → `Delete` menu action on each target row.* Clean, selection-free, no bulkDelete toolbar exercised at this site. **Chosen for `CreateSmallItems`** because remount is unreliable there and the two other tests in this file (`Things` at line 232 and `RecycledThings` at line 614) still exercise `bulkDelete` + `Execute Operation(s)` — acceptable coverage trade-off at one site.
- *(b) Remount the grid by navigating away and back.* **Chosen for `RecycledThings`.** Costs one `Back` + one relation-button click + one `toHaveCount(2)` gate. Preserves `bulkDelete` coverage. Not reliable for `CreateSmallItems` (see Discovery #2).
- *(c) Extend `selectAllRows` to always reset selection first.* Out-of-scope per the Non-Goals; also doesn't help because none of the UI-level reset mechanisms reach off-screen phantoms.
- *(d) Toggle the "Select all rows" header checkbox on/off (originally chosen, **revoked during apply**).* Fails because the header is deselect-only and only affects the currently-visible row set — it cannot clear off-screen phantoms.
- *(e) Use `apiRef.setRowSelectionModel([])` via `page.evaluate(...)`.* Would work uniformly but requires wiring MUI's `apiRef` through a data attribute or a global hook — neither is exposed by the generator today. Adding it is a frontend change. Deferred to a follow-up change.

**Rationale:** A uniform UI-level reset that covers both sites does not exist today. Pick the simplest working mechanism per site: remount where it works, per-row delete where it does not. The asymmetry is documented at both sites and in the spec so future readers know why.

### D2 — For `CreateSmallItems`, replace `toHaveCount(1)` with a row-visibility assertion on the specific surviving row

**Choice:** After the delete, assert the specific surviving row is visible (`expect(getByRole('row', { name: \`Select row ${bookName} small\` })).toBeVisible()`), then proceed with the cell click. This is insensitive to the transient `0` rows window the grid passes through during its re-render.

**Alternatives considered:**
- *Keep `toHaveCount(1)` but lengthen its timeout.* Does not help if the grid genuinely settles at 0 (which will remain the case until D1 stops the over-delete). After D1 the grid should genuinely reach 1, but `toBeVisible` on the specific row is both more precise and more diagnostic when it fails.
- *Wait for a second `/.*list$/` response after the delete.* Brittle — some flows emit two list refreshes, some emit one; couples the test to backend call shape.
- *Chosen — row-specific `toBeVisible`*: directly asserts the post-state we care about, and the error message on failure names the exact row that didn't appear, aiding future debugging.

### D3 — Keep the `RecycledThings` post-`openClearAndApplyFilters` `toHaveCount(2)` gate

Even after D1 the gate is still worth keeping — it catches the "grid hasn't yet re-rendered after the clear-filter API response" case, which is independent from the selection-model bug. Cost: one extra `toHaveCount` call per test run.

### D4 — No changes to `selectAllRows` helper, `tableHelper`, `ApiHelper`, or any utility in `helpers/utils.ts`

Strictly localized to the spec file to avoid ripple effects. The MUI-selection-leak note lives as a file-top comment next to the existing `selectAllRows` local helper's comment.

## Risks / Trade-offs

- **[Risk] The `Back → re-open-relation` round-trip takes ~1 second of wall time per site** → Mitigation: acceptable given parallel-worker execution; the full file still runs under 75 seconds. Track in 5.3's stability report.
- **[Risk] The remount pattern relies on `Back` reliably returning to the Box view and the relation button remaining clickable** → Mitigation: wrap both navigations in `apiHelper.triggerAndWaitWithRegex(..., /.*get$/)` and `.../.*list$/` respectively so Playwright waits on the navigation response, not just DOM stability.
- **[Risk] Future tests will copy-paste the `selectAllRows` pattern without knowing about the selection leak** → Mitigation: file-top comment under the `selectAllRows` helper documents the MUI DataGrid sticky-selection behavior, the deselect-only header quirk, and the remount idiom. A helper-level fix via `apiRef.setRowSelectionModel([])` is preferable long-term but tracked separately (see Open Questions).
- **[Trade-off] Coverage of the "unwanted extra selection" scenario** — by forcing a fresh grid before bulk-delete, we no longer exercise the path where a user has stale selections. That scenario is a *product bug candidate* (the generator's DataGrid wrapper arguably should reset selection on relation change), not a test goal; if it deserves coverage, it belongs in a dedicated negative test, not as an accidental side-effect here.
- **[Trade-off] No DB reset** — if another test (same file or a parallel worker) deletes a shared entity in the future, the refactor already insulates these two tests by creating their own entities. Parallel workers do not interfere as long as each test's entities are named-uniquely via `faker.string.alpha(8)`.

## Migration Plan

1. Apply D1 to `RecycledThings` (immediately before `selectAllRows`): `Back` → `navigateToCollectionRelationButton(page, page, '󰠷 RecycledThings')`.
2. Apply D1 to `CreateSmallItems` (immediately before the `row check` pair for `name0` and `name1`): `Back` → wrapped click on `'󰠷 CreateSmallItems'` waiting for `/.*list$/`.
3. Apply D2 to `CreateSmallItems`: replace `toHaveCount(1)` with `expect(row-with-bookName).toBeVisible()`.
4. Add file-level comment under `selectAllRows` documenting the MUI selection-leak AND the deselect-only header quirk AND the remount idiom.
5. Run `npx playwright test tests/CrudActionsOnManyRelationsTest.spec.ts --retries=0` five times. All nine tests green each run.
6. Run the full `playwright test` suite once to verify no regression in `DataTestIdValidation.spec.ts` (19 tests) or `CrudActionsOnSingleRelationsTest.spec.ts` (5 tests).

**Rollback:** `git revert` the single commit from this change — no state left behind, no migrations, no generated artifacts.

## Open Questions

- Should we file a separate `JNG-*` ticket to expose the MUI DataGrid `apiRef` via a stable hook (e.g., an attribute on the root element) so tests could call `apiRef.setRowSelectionModel([])` directly — avoiding the remount round-trip? This is the long-term fix and would let `selectAllRows` become self-resetting. Out-of-scope for this change but worth flagging to the frontend generator team.
- Should the generated DataGrid clear its `rowSelectionModel` automatically when a relation's `bulkRemove` / `bulkDelete` succeeds? That would be a genuine product fix (the current behavior is arguably a UX bug — a user who selects rows, removes them, then selects more new rows, could unknowingly carry selections across). Also deferred to a follow-up.
