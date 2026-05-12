## ADDED Requirements

### Requirement: ViewGalaxyForm back button has data-testid

The test SHALL verify that `ViewGalaxyForm.actions.back.id` (`TransferObjectFormBackButton`) is visible on the Galaxy create form page.

#### Scenario: Back button visible on Galaxy create form
- **WHEN** the user navigates to the Galaxy create form (via the Create button on the table page)
- **THEN** the back button with `data-testid` matching `ViewGalaxyForm.actions.back.id` SHALL be visible

### Requirement: ViewStarForm container, form, and group have data-testids

The test SHALL verify that `ViewStarForm._id` (`TransferObjectFormPageContainer`), `ViewStarForm.form._id` (`TransferObjectFormVisualElement`), and `ViewStarForm.form.group._id` (`GroupVisualElement` — "Relations" group) are visible when viewing a Star record from the embedded Stars table.

#### Scenario: Star form container, visual element, and Relations group visible
- **WHEN** the user opens a Star record from the embedded Stars table on the Galaxy view page
- **THEN** the page container with `data-testid` matching `ViewStarForm._id` SHALL be visible
- **THEN** the form visual element with `data-testid` matching `ViewStarForm.form._id` SHALL be visible
- **THEN** the Relations group with `data-testid` matching `ViewStarForm.form.group._id` SHALL be visible

### Requirement: ViewStarForm back button has data-testid

The test SHALL verify that `ViewStarForm.actions.back.id` (`TransferObjectFormBackButton`) is visible on the Star form page.

#### Scenario: Back button visible on Star form
- **WHEN** the user opens a Star record from the embedded Stars table
- **THEN** the back button with `data-testid` matching `ViewStarForm.actions.back.id` SHALL be visible

### Requirement: Stars embedded table refresh button has data-testid

The test SHALL verify that `stars.toolbarActions.refresh.id` (`TabularReferenceTableRefreshButton`) is visible on the embedded Stars table. This button is confirmed unconditional in the generated code (`hiddenBy: false`).

#### Scenario: Refresh button visible on Stars embedded table
- **WHEN** the user navigates to the Galaxy view page with the embedded Stars table
- **THEN** the refresh button with `data-testid` matching `stars.toolbarActions.refresh.id` SHALL be visible

### Requirement: Document new bugs if any data-testid is missing

If any of the above unconditional IDs fail to render, the test report SHALL be updated with a new bug entry.

#### Scenario: New bug discovered
- **WHEN** a test for an unconditional `data-testid` fails because the element is not found in the DOM
- **THEN** a new bug entry SHALL be added to `test-reports/testreport.md` with root cause, affected component, occurrences, and scope
