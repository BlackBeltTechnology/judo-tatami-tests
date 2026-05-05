## Why

The RelationTest model has 31 VisualElementIds constants covering 10 transfer objects (A–H plus InlineEditTransfer, InlineSingleAssociations, TagContainerTransfer) with Table/Form/View variants, but none of the 5 existing E2E specs validate that `data-testid` attributes are rendered correctly. Adding DataTestIdValidation coverage to RelationTest validates testid generation across relation-heavy UI patterns (inline editing, tag-represented relations, single/many associations, selected targets) that are not exercised by ActionGroupTest or CRUDActionsTest.

## What Changes

- Add `DataTestIdValidation.spec.ts` to `models/RelationTest/application/e2e/relation_test__actor/playwright/tests/`
- Tests will import VisualElementIds constants and assert `data-testid` attributes are rendered on page containers, tables, toolbars, columns, forms, form fields, form groups, view pages, view fields, view actions, embedded tables, and row actions
- Add `test-reports/testreport.md` tracking pass/fail results and discovered issues
- Cover the diverse relation patterns unique to RelationTest: TransferObjects A–F (many-relation CRUD patterns), TransferObjectH (view+edit pattern), InlineEditTransfer (inline editing), InlineSingleAssociations (single associations), TagContainerTransfer (tag-represented relations)

## Capabilities

### New Capabilities
- `relationtest-testid-validation`: Playwright E2E tests validating data-testid attribute rendering across all RelationTest transfer objects and their Table/Form/View pages

### Modified Capabilities

_(none)_

## Impact

- **New file:** `models/RelationTest/.../playwright/tests/DataTestIdValidation.spec.ts`
- **New file:** `models/RelationTest/.../playwright/tests/test-reports/testreport.md`
- **No changes** to existing test files, generated code, or model definitions
- **Test coverage:** Validates 31 VisualElementIds constants across 10 transfer objects
