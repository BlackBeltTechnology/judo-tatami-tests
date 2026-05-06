## Context

ActionGroupTest has a comprehensive `DataTestIdValidation.spec.ts` (23 tests) proving data-testid attributes work for its Galaxy/Star/Planet domain. CRUDActionsTest is the second model to receive this coverage. It has 6 entities — BoxManyRelations, BoxSingleRelations, ItemInfo, LidInfo, LiningInfo, ThingInfo — each with Table, Form, and View pages (19 exported VisualElementIds constants total, plus ActorDashboard).

The CRUDActionsTest actor already has 2 functional spec files and shared helpers (`ApiHelper`, `TableHelper`, `utils.ts`) with `navigateToAccess`, `createOnAccesList`, `openAddAndApplyFilters`, etc. — the same patterns used in ActionGroupTest's testid tests.

Navigation: The sidebar has two access pages — "Many" (BoxManyRelations) and "Single" (BoxSingleRelations). The remaining entities (ItemInfo, LidInfo, LiningInfo, ThingInfo) are reachable as embedded tables or relation links from the view pages.

All element types in CRUDActionsTest are already present in ActionGroupTest (no new types). The goal is cross-model confirmation, not new element type coverage.

## Goals / Non-Goals

**Goals:**
- Verify data-testid attributes render correctly on CRUDActionsTest's access tables, create forms, view pages, columns, row actions, filters, and toolbar actions
- Confirm cross-model consistency: same element types produce valid testids in a different domain model
- Maintain a `testreport.md` updated in parallel with implementation to track results, bugs, and adjustments
- Follow the same test structure and patterns as ActionGroupTest's DataTestIdValidation.spec.ts

**Non-Goals:**
- Testing functional CRUD behaviour (already covered by existing spec files)
- Covering CollectionDashboardActor or SingleDashboardActor (they have no `testActor: true`)
- Adding new test helpers or modifying existing ones
- Testing element types not present in the model

## Decisions

### 1. Focus on BoxManyRelations and BoxSingleRelations as primary entities

**Rationale:** These are the two access table entities (directly reachable from the sidebar). They provide table → form → view page chains that cover all the core element types. The nested entities (ItemInfo, LidInfo, LiningInfo, ThingInfo) are reachable as embedded relations from the view pages, similar to how Stars/Planet were tested via Galaxy in ActionGroupTest.

**Alternative considered:** Test all 6 entities at the same depth. Rejected because the nested entities have identical element type patterns — testing one embedded table chain is sufficient to confirm embedded testids work.

### 2. Single test file with describe blocks

**Rationale:** Mirrors ActionGroupTest's structure — one `DataTestIdValidation.spec.ts` with `test.describe` blocks grouping related assertions. Keeps all testid validation in one discoverable location.

### 3. Reuse existing helpers without modification

**Rationale:** CRUDActionsTest's `utils.ts` already has `navigateToAccess`, `createOnAccesList`, `openAddAndApplyFilters` — the same functions ActionGroupTest uses for testid tests. No new helpers needed.

### 4. Test report maintained alongside implementation

**Rationale:** Matches ActionGroupTest's pattern where `test-reports/testreport.md` documents pass/fail results, discovered bugs, and adjustments. Updated after each test block is implemented and run.

## Risks / Trade-offs

**[Risk] Embedded entity navigation may be more complex than expected** → Start with access table entities (BoxManyRelations, BoxSingleRelations), add embedded entity tests incrementally. Defer tests that require multi-step pre-seeding if they prove fragile.

**[Risk] Sidebar menu labels may differ from ActionGroupTest's patterns** → The existing test files show navigation uses `page.getByRole('button', { name: 'Many' })` and `{ name: 'Single' }`. Use the same approach.

**[Trade-off] Testing one embedded relation chain instead of all four** → Reduces coverage breadth but keeps the test suite focused and fast. If issues are found, extend to other entities.
