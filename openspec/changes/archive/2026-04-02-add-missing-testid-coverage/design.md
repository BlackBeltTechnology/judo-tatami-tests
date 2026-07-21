## Context

`DataTestIdValidation.spec.ts` validates `data-testid` rendering for the Galaxy entity in ActionGroupTest. The existing tests cover page containers, form fields, page-level actions, and basic toolbar buttons. However, table columns, row actions, conditional toolbar buttons, filter dialogs on embedded tables, and some container IDs are untested.

All tests live in a single file and follow an established pattern: navigate to a page, use `getByTestId()` with IDs from `VisualElementIds.ts`, and assert `toBeVisible()`. Some elements require preconditions (rows must exist, rows must be selected, fields must be edited).

Known bugs already discovered (in `/home/balazs/Asztal/prompts/testreport.md`):
- Bug #1: `TimestampTypeDateTimeInput` — no `data-testid` rendered
- Bug #2: `TabularReferenceFieldRelationDefinedLink` — duplicate `data-testid` on 3 elements
- Bug #3: `ButtonGroupVisualElement` — no `data-testid` rendered

## Goals / Non-Goals

**Goals:**
- Test all remaining `data-testid` attributes declared in `VisualElementIds.ts` for `ViewGalaxyTable`, `ViewGalaxyForm`, and `ViewGalaxyView`
- Uncover additional frontend code bugs (missing or duplicate IDs) and document them in the test report
- Keep tests simple — one assertion per ID, minimal setup

**Non-Goals:**
- Fixing frontend `data-testid` bugs (tracked in test report, separate effort)
- Testing other models beyond ActionGroupTest (this change is scoped to Galaxy entity)
- Testing functional behavior of buttons/actions (only validating `data-testid` presence)

## Decisions

### 1. Add new test cases rather than extending existing ones

**Decision:** Create new `test()` blocks for each untested category (columns, row actions, conditional toolbar, etc.) rather than appending to existing tests.

**Why:** Each test is independent and self-documenting. If a test fails, the name immediately identifies which category of IDs is broken. Existing tests already follow this pattern (e.g., separate tests for "form fields", "actions", "embedded Stars table").

### 2. Reuse existing helpers and precondition patterns

**Decision:** Use `prepareGalaxy`, `navigateToGalaxyView`, `createOnAccesList`, and the star creation loop already in the file.

**Why:** These patterns are proven to work. The star creation loop (from the existing `embedded Stars table` test) already demonstrates how to set up rows for conditional button testing.

### 3. Scope row selection to table containers via `getByTestId`

**Decision:** When selecting rows in embedded tables, scope the locator to the table's `_id` container (e.g., `page.getByTestId(stars._id).getByRole('row')`) to avoid hitting checkboxes from other tables on the page.

**Why:** The Galaxy view page has multiple interactive areas. Unscoped row selectors could match unrelated elements.

### 4. Conditional buttons: set up preconditions inline

**Decision:** For buttons that only appear when rows exist or are selected (bulkDelete, clear, export, cancel), create the preconditions within the same test.

**Why:** Keeps each test self-contained. The overhead of creating a Galaxy + Stars is ~2 seconds — acceptable for E2E tests that already take 5-10 seconds each.

## Risks / Trade-offs

- **Test execution time increase** → Each new test that navigates to the view page adds ~5s. Mitigated by keeping setup minimal and reusing `prepareGalaxy`.
- **New bugs may block tests** → Some of these IDs may have the same bugs as #1–#3 (missing or duplicate `data-testid`). Tests will fail, and we document the bug in the report rather than working around it.
- **Conditional button visibility** → Some toolbar buttons (like `refresh` on embedded tables) are conditionally generated based on model configuration, not runtime state. Tests must only assert buttons that the model actually supports. We verified this by checking the ETL transformation rules.
