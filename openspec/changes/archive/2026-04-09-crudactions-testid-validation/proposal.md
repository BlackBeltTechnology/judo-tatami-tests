## Why

Data-testid validation tests currently only exist for ActionGroupTest. To confirm that `data-testid` attributes render correctly across different models — not just the one where they were first developed — we need cross-model coverage. CRUDActionsTest is the natural next target: it covers the core CRUD patterns (access tables, create forms, view pages) with both single and many relations, and shares all element types with ActionGroupTest. A passing test suite here proves testid generation is model-agnostic.

## What Changes

- Add a new `DataTestIdValidation.spec.ts` file to `models/CRUDActionsTest/application/e2e/crudactions_test__actors__actor/playwright/tests/`
- Tests will validate that generated `VisualElementIds` constants match rendered `data-testid` attributes in the DOM
- Coverage targets the main entity pages: BoxManyRelations (table, form, view), BoxSingleRelations (table, form, view), and their nested relations (ItemInfo, LidInfo, LiningInfo, ThingInfo)
- Tests follow the same patterns established in ActionGroupTest's DataTestIdValidation.spec.ts: navigate → assert `getByTestId(...).toBeVisible()`
- Maintain a `test-reports/testreport.md` alongside the tests (same pattern as ActionGroupTest) — updated in parallel with test implementation to track pass/fail status, discovered bugs, and test adjustments

## Capabilities

### New Capabilities
- `crudactions-testid-validation`: Data-testid validation tests for CRUDActionsTest model, verifying that access tables, create forms, view pages, table columns, row actions, filters, and toolbar actions all render correct `data-testid` attributes using the generated VisualElementIds constants

### Modified Capabilities

(none — no existing spec requirements are changing)

## Impact

- **New files:**
  - `models/CRUDActionsTest/application/e2e/crudactions_test__actors__actor/playwright/tests/DataTestIdValidation.spec.ts`
  - `models/CRUDActionsTest/application/e2e/crudactions_test__actors__actor/playwright/tests/test-reports/testreport.md`
- **Existing test helpers:** Reuses existing `ApiHelper`, `TableHelper`, and `utils.ts` from the CRUDActionsTest actor — no modifications needed
- **VisualElementIds:** Read-only consumption of generated `VisualElementIds.ts` constants (19 exports covering BoxManyRelations, BoxSingleRelations, ItemInfo, LidInfo, LiningInfo, ThingInfo pages)
- **CI:** The test file will be picked up automatically by the existing Playwright config (`testDir: './tests'`)
- **No generator changes required** — this change only adds tests, it does not modify templates or generated code
