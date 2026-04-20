## Why

The `DataTestIdValidation.spec.ts` test file for ActionGroupTest validates that generated UI components render correct `data-testid` attributes, but it only covers ~30% of the IDs declared in `VisualElementIds.ts`. Table columns, row actions, conditional toolbar buttons, filter dialog IDs, and the Stars embedded table details are untested. Expanding coverage now will catch `data-testid` rendering bugs (like the duplicate and missing IDs already found in Bug #1–#3) before they affect other test models.

## What Changes

- Add tests for **table column testids** on the Galaxy access table page (`ViewGalaxyTable.table.table.columns.*`)
- Add tests for **row action testids** on the Galaxy access table page (`ViewGalaxyTable.table.table.rowActions.*`)
- Add tests for **conditional toolbar buttons** on the Galaxy access table (export, bulkDelete — require rows/selections)
- Add tests for **Stars embedded table column testid** (`ViewGalaxyView.view.group.group.stars.columns.name`)
- Add tests for **Stars row action testids** (view, remove, rowDelete — require star rows to exist)
- Add tests for **Stars filter dialog testids** (dialog-title, action-apply, action-clear-all)
- Add test for **ViewGalaxyForm.form._id** (form visual element container)
- Add test for **cancel action** on view page (conditional — appears when editing)

## Capabilities

### New Capabilities
- `testid-table-columns`: Validate that table column `data-testid` attributes are rendered for access table and embedded table columns
- `testid-row-actions`: Validate that row-level action buttons render correct `data-testid` attributes when rows exist
- `testid-conditional-toolbar`: Validate that conditional toolbar buttons (export, bulkDelete, clear) render `data-testid` when their preconditions are met (rows exist, rows selected)
- `testid-stars-details`: Validate Stars embedded table filter dialog and column testids
- `testid-conditional-actions`: Validate conditional page-level actions (cancel, update) render `data-testid` when triggered

### Modified Capabilities
_(none — no existing spec requirements are changing)_

## Impact

- **Affected file:** `models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright/tests/DataTestIdValidation.spec.ts`
- **No API or backend changes** — purely E2E test additions
- **May uncover new frontend code bugs** (duplicate/missing `data-testid`) that should be added to the test report at `/home/balazs/Asztal/prompts/testreport.md`
- **Test execution time** will increase slightly due to additional Galaxy/Star creation for row action and conditional button tests
