## Context

DebateTest models a recursive debate tree: Debate → Pro/Con arguments → sub-arguments (recursive). The actor has one access table (DebateTO) reachable from the sidebar. ProTO/ConTO views are reached by navigating into arguments from the DebateTO view. CreateArgumentInput is an operation input form opened via the `createArgument` button.

The VisualElementIds file exports 13 constants: ActorDashboard, DebateTO (Table/Form/View), ProTO (Table/Form/View), ConTO (Table/Form/View), CreateArgumentInput (Table/Form/View). Existing helpers (ApiHelper, TableHelper, utils.ts) provide navigation, filtering, and assertion utilities.

Three other models already have DataTestIdValidation tests (ActionGroupTest, CRUDActionsTest, RelationTest) following the same pattern: describe blocks per entity, `getByTestId` assertions, test report maintained alongside.

## Goals / Non-Goals

**Goals:**
- Verify data-testid attributes render correctly on DebateTO access table, create form, view page, columns, row actions, filters, and toolbar actions
- Verify operation button testids: `createArgument`, `voteUp`, `voteDown` on view pages
- Verify CreateArgumentInput form testids when opened via the createArgument operation
- Verify embedded ProTO/ConTO table testids within the DebateTO view page
- Confirm cross-model consistency for operation-heavy, recursive domain models

**Non-Goals:**
- Testing functional CRUD or operation behaviour (already covered by DebateTest.spec.ts)
- Testing ProTO/ConTO Table and Form pages in isolation (they share identical structure; testing within DebateTO view is sufficient)
- Testing CreateArgumentInput Table and View pages (not reachable in normal UI flow)
- Adding new test helpers or modifying existing ones

## Decisions

### 1. Test DebateTO as the primary entity, test Pro/ConTO only as embedded tables

**Rationale:** DebateTO is the only access table. ProTO and ConTO are reached as embedded tables within DebateTO View and as standalone views when navigating into an argument. Testing the embedded tables on DebateTO View confirms their testids render. A separate test navigating into a ProTO/ConTO view confirms the view page testids including operation buttons (voteUp, voteDown, createArgument).

**Alternative considered:** Test all 13 VisualElementIds exports independently. Rejected because CreateArgumentInput Table/View and standalone ProTO/ConTO Table/Form are not reachable through normal navigation — they exist as generated pages but aren't wired into the UI flow.

### 2. Test CreateArgumentInput form via the createArgument operation on DebateTO View

**Rationale:** The CreateArgumentInput form is opened by clicking `createArgument` on a debate/argument view page. This is the natural user flow and lets us test both the operation button testid and the input form testids in one test.

### 3. Test ProTO View for operation buttons (voteUp, voteDown)

**Rationale:** The ProTO View page has `voteUp`, `voteDown` operation buttons and `createArgument` — element types not covered by DebateTO View alone. Navigate into a ProTO argument from the DebateTO view's pros table to reach this page.

### 4. Single test file with describe blocks

**Rationale:** Matches the established pattern from ActionGroupTest, CRUDActionsTest, and RelationTest. One `DataTestIdValidation.spec.ts` with describe blocks grouping by page type.

## Risks / Trade-offs

**[Risk] Recursive navigation adds test setup complexity** → Each test that needs a ProTO/ConTO view must first create a debate, then create an argument via the operation. Use `test.beforeAll` to seed data once, then test describe blocks reuse the seeded data.

**[Risk] Operation input form (CreateArgumentInput) may render differently than standard create forms** → The form is a dialog-style operation input, not a page navigation. Test setup needs to wait for the template response (`.*~template$`) rather than a navigation event.

**[Trade-off] Not testing all 13 VisualElementIds exports** → Only testing the 6 that are reachable through normal UI flow (DebateTO Table/Form/View, ProTO View, ConTO View, CreateArgumentInput Form). This covers all distinct element types while keeping tests stable and meaningful.
