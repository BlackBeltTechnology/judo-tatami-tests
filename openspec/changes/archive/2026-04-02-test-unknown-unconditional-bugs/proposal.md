## Why

The `DataTestIdValidation.spec.ts` test suite covers most `data-testid` attributes declared in VisualElementIds for Galaxy pages, but several unconditional IDs remain untested. These untested IDs could reveal new frontend code bugs (similar to the 6 bugs already found) or confirm they work correctly. Without tests, we cannot verify their correctness.

## What Changes

- Add tests for untested unconditional `data-testid` attributes that are not blocked by known bugs (#1-#6)
- Specifically target IDs that the ETL generates unconditionally and are likely to render correctly
- Document any new bugs discovered

## Capabilities

### New Capabilities
- `testid-unconditional-coverage`: Tests for unconditional `data-testid` attributes not yet covered — Galaxy form back button, StarForm container/form/group IDs, StarForm back button, and Stars embedded table refresh button

### Modified Capabilities

## Impact

- Test file: `models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright/tests/DataTestIdValidation.spec.ts`
- Test report: `models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright/tests/test-reports/testreport.md` (if new bugs found)
- No production code changes — test-only additions
