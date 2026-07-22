## Context

OperationParametersTest is the "operation-parameter combination" showcase model. The Actor dashboard exposes the following sidebar entries (per existing `*.spec.ts` usage): **Florists**, **Gardeners**, **Gardens**, **Flowers**. Access tables for these entities carry page-level and row-level operation buttons exercising every parameter combination:

| Operation | Entity | Input cardinality | Output cardinality | Trigger path |
|---|---|---|---|---|
| CreateBouquetPlan | Florists | unmapped 0..1 | unmapped 0..1 | page button |
| CreateBouquet | Florists | — | entity 0..1 | page button (navigates to view) |
| DecorateGarden | Florists | mapped 0..1 | mapped 0..1 | page button |
| CreateGarden | Gardeners | unmapped 0..1 | — | page button |
| mownTheLawn | Gardeners | entity 0..1 | — | page button |
| GrowFlowers | Gardeners | mapped 0..1 | — | page button (conditional dialog Yes/No) |
| Pick Some Flowers | Gardeners | mapped 0..1 | entity 0..1 | page button |
| Row operation variants | Florists / Gardeners / Flowers | same matrix | same matrix | row-dropdown button |

The generator produces 51 `VisualElementIds` exports across ~17 transfer object types. Not all of them are reachable through normal UI flow (some Form/Table exports exist only because the generator emits a page class per transfer object, even when no sidebar link or navigation opens them).

Four other models already have `DataTestIdValidation.spec.ts` following the same pattern: describe blocks per entity, `getByTestId` for every selector, `test-reports/testreport.md` maintained alongside, and a **"Not Rendered"** section documenting constants that have no DOM equivalent.

## Goals / Non-Goals

**Goals:**
- Verify `data-testid` renders correctly on the access tables reachable from the Actor sidebar (Florists, Gardeners, Gardens, Flowers) — page container, table visual element, toolbar actions, columns, filter dialog, row actions
- Verify `data-testid` on the create forms and view pages for the sidebar-reachable entities
- Verify operation button testids at both page level (toolbar / access-view) and row level (row dropdown) — covering every parameter-combination operation
- Verify operation input dialog testids for all three input shapes: unmapped transient input (CreateBouquetPlan, CreateGarden), mapped input (DecorateGarden, GrowFlowers, PickSomeFlowers), entity input (mownTheLawn)
- Verify operation output handling — mapped output dialogs (DecorateGarden), entity output view navigation (CreateBouquet, PickSomeFlowers)
- Verify conditional-dialog testids (GrowFlowers true branch + false branch)
- Document every VisualElementIds constant that has no rendered DOM under **"Not Rendered"** in `testreport.md`

**Non-Goals:**
- Re-testing functional operation behavior (already covered by the 6 existing spec files)
- Testing Form/Table/View exports that are not reachable through normal UI flow (e.g., `FloristInfoForm`, `GardenerInfoForm` — companion types consumed by operations, never opened as a page). They appear in the "Not Rendered" list without an active test
- Adding new test helpers or modifying `ApiHelper`, `TableHelper`, `utils.ts`
- Generator fixes — any gaps discovered become documentation in this change, not code edits
- Covering Actor sidebar entries we haven't confirmed exist (`Gnomes`, `Lawns`, `FlowerGardens`, `Decorations`, `Equipment`, `Bouquets`, `BouquetPlans` — test only those reached by existing specs, the rest go under "Not Rendered" if they don't surface)

## Decisions

### 1. Single test file with describe blocks per entity/operation area

**Rationale:** Matches the pattern used by ActionGroupTest, CRUDActionsTest, RelationTest, and DebateTest — one `DataTestIdValidation.spec.ts` with describe blocks grouping related tests. Keeps parallel execution simple (default 4 workers) and makes the test report easy to correlate.

**Layout:**
- `Data-testid validation for Florists access table` — table, toolbar, columns, filter dialog, row actions, create form, view page, row operation buttons
- `Data-testid validation for Gardeners access table` — same shape
- `Data-testid validation for Gardens / Flowers access tables` — lighter (these are consumer entities, mostly read-only surfaces)
- `Data-testid validation for Florists operation dialogs` — CreateBouquetPlan, CreateBouquet (entity output), DecorateGarden (mapped I/O)
- `Data-testid validation for Gardeners operation dialogs` — CreateGarden, mownTheLawn, GrowFlowers (both branches), PickSomeFlowers
- `Data-testid validation for row-level operation dialogs` — same operations triggered from the row dropdown

### 2. Test each operation dialog via its natural trigger button

**Rationale:** Operation dialogs (FlowerInput, CreateGardenInput, etc.) open only when the user clicks the operation button. They're not standalone pages. Testing them via the trigger button is the only realistic flow and simultaneously validates the operation button's own `data-testid`.

**Alternative considered:** Navigate directly to the input form URL. Rejected — the operation input pages are not routable; they only materialize as dialogs / modal forms.

### 3. Conditional dialogs (GrowFlowers) get two tests

**Rationale:** The GrowFlowers operation shows a conditional confirmation dialog. The "condition true" path renders a "Yes" button; the "condition false" path skips the dialog. Both variants are exercised by the existing `GardenerOperations.spec.ts`, so both should have testid validation — otherwise the generator's conditional-dialog testid surface is partially unverified. If the "Yes"/"No" buttons use `getByRole('button', { name: 'Yes' })` rather than testids (likely — they're MUI dialog buttons), document that under "Not Rendered" with the rationale.

### 4. Row-level operation testids get their own describe block

**Rationale:** Row operations come from a row-dropdown (`󰍝`) whose content differs from page-level toolbars. The testid surface for row operations is generated into `rowActions.*` keys (not `toolbarActions.*`) — validating them separately makes misses obvious in the test report.

### 5. Entity-output operations (CreateBouquet, PickSomeFlowers) split across two tests each

**Rationale:** One test asserts the operation button testid + input dialog testids. A second test runs the operation to completion and asserts the resulting view page's container + field testids (since the entity output opens a view page). This matches the `entity output 0..1` pattern from the PlaywrightTests.md catalog.

### 6. Not-rendered assertions are dropped and logged, never retried

**Rationale:** The user directive: if an assertion fails because the element doesn't render, remove the assertion and note it in the testreport under **"Not Rendered"**. Do not use `.first()` / `.nth()` workarounds (per the `feedback_no_first_workaround.md` memory). Do not file generator fixes from inside this change — a separate change can address real generator bugs once documented.

**Application procedure:**
1. Write the assertion optimistically using `getByTestId(constant)`
2. Run the test; if it fails with "no element found", remove that single assertion (keep the rest of the test)
3. Add a row to the **Not Rendered** table in `testreport.md`: `| constant path | page/context | likely reason |`
4. Commit together — the test suite stays green, the documentation tells future readers what the generator doesn't emit

### 7. Seeding: per-describe `beforeAll` for shared setup, not per-test

**Rationale:** Operations like PickSomeFlowers require an existing Flower, Garden, Gardener. Creating prerequisites in every test wastes time. Use `test.beforeAll` per describe block to seed, then each test navigates from a known state. Keeps the 20-run stability target achievable.

## Risks / Trade-offs

**[Risk] 51 VisualElementIds is a large surface — full enumeration would create brittle, slow tests** → Scope to reachable paths only (sidebar-visible entities + operations exercised by existing specs). The rest go under "Not Rendered" with reason "no sidebar entry / no UI navigation" — this is documentation, not a coverage failure.

**[Risk] Conditional operation dialogs have timing variability** → Use `apiHelper.triggerAndWaitWithRegex` with the specific response pattern (`.*range$`, `.*template$`, `.*get$`) that the existing specs already proved stable. Don't invent new waiting strategies.

**[Risk] Entity-output navigation can land on a page before the DOM is stable** → Reuse the `apiHelper.gotoWithWait` / response-regex pattern already established. Accept a single 300ms `waitForTimeout` between dialog interactions (pattern adopted for DebateTest in commit `588294dc`).

**[Risk] MUI dialog buttons (Yes/No/OK/Cancel) may not have generated testids** → Likely outcome is those land in "Not Rendered". Expected; matches CRUDActionsTest and DebateTest reports where `formInner.buttons.ok.id` is documented as not rendered for operation-input dialogs.

**[Risk] Row-dropdown (`󰍝`) is a Unicode glyph click, not a testid click** → The dropdown trigger itself is a MUI menu button, often without a testid. Document under "Not Rendered" if confirmed; fall back to `getByRole('button', { name: '󰍝' })` for opening the dropdown but use `getByTestId` for the menu items themselves (matching CRUDActionsTest pattern for row actions).

**[Trade-off] This is the largest testid-validation scope so far (~17 entities vs RelationTest's 10 and DebateTest's 5)** → Accept longer single-run duration (~60–90s expected vs DebateTest's 25s). Still well within the 4-min per-test timeout and 2-worker-on-CI budget.

**[Trade-off] 20-run stability may surface more flakes than DebateTest did** → Apply the same `click() + waitForTimeout(300)` pre-fill pattern preemptively; any remaining flakes documented as "Discovered Issues" in the test report and fixed before finalizing.
