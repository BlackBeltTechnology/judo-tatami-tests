## Why

The JUDO platform now generates standardised `data-testid` attributes on all React UI elements (via `{{ getXMIID }}` in `judo-ui-react-template`) and corresponding `VisualElementIds.ts` constants (via `judo-ui-e2e-template`). There are no dedicated tests validating that these testids are rendered correctly or demonstrating their use as the primary selector strategy in e2e tests. Without test coverage, regressions in testid generation would go undetected.

## What Changes

- Add a new Playwright spec file `DataTestIdValidation.spec.ts` in the ActionGroupTest e2e suite
- 10 tests covering Galaxy entity across all page types (table, form, view)
- Tests verify `data-testid` attributes are present on containers, form fields, table toolbars, row actions, filters, action groups, and page-level actions
- Tests demonstrate using `getByTestId` with `VisualElementIds` constants for form filling, navigation, and assertions
- No changes to existing tests or generated code

## Capabilities

### New Capabilities
- `data-testid-validation`: E2E tests that verify `data-testid` attributes are rendered on UI elements and can be used as stable selectors for forms, tables, views, filters, and action groups

### Modified Capabilities
<!-- None - this adds new test coverage without changing existing capability requirements -->

## Impact

- **New file**: `models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright/tests/DataTestIdValidation.spec.ts`
- **Dependencies**: Uses generated `VisualElementIds.ts` constants (`ViewGalaxyForm`, `ViewGalaxyTable`, `ViewGalaxyView`), existing helpers (`utils.ts`, `ApiHelper.ts`, `TableHelper.ts`)
- **No breaking changes**: Additive only - new test file alongside existing specs
- **CI impact**: Adds ~10 e2e test cases to the ActionGroupTest playwright suite
