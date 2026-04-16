## Why

Data-testid validation tests exist for ActionGroupTest, CRUDActionsTest, and RelationTest. DebateTest is the fourth E2E-eligible model and introduces element types not yet covered: operation action buttons (voteUp, voteDown, createArgument) and operation input forms (CreateArgumentInput). Covering DebateTest confirms testid generation works for operation-heavy, recursive domain models.

## What Changes

- Add `DataTestIdValidation.spec.ts` to `models/DebateTest/application/e2e/debate_test__actor/playwright/tests/`
- Tests validate that generated `VisualElementIds` constants match rendered `data-testid` attributes in the DOM
- Coverage targets: DebateTO (table, form, view), embedded Pro/Con argument tables, operation buttons (createArgument, voteUp, voteDown), and CreateArgumentInput form
- Maintain `test-reports/testreport.md` alongside tests
- Reuse existing helpers (ApiHelper, TableHelper, utils.ts) without modification

## Capabilities

### New Capabilities
- `debatetest-testid-validation`: Data-testid validation tests for DebateTest model, verifying access tables, create forms, view pages, table columns, row actions, filters, toolbar actions, operation buttons, and operation input forms render correct `data-testid` attributes

### Modified Capabilities

(none)

## Impact

- **New files:**
  - `models/DebateTest/application/e2e/debate_test__actor/playwright/tests/DataTestIdValidation.spec.ts`
  - `models/DebateTest/application/e2e/debate_test__actor/playwright/tests/test-reports/testreport.md`
- **Existing test helpers:** Read-only consumption of `ApiHelper`, `TableHelper`, `utils.ts`
- **VisualElementIds:** Read-only consumption of 13 generated constants (DebateTO, ProTO, ConTO, CreateArgumentInput page types + ActorDashboard)
- **CI:** Picked up automatically by existing Playwright config
- **No generator changes required**
