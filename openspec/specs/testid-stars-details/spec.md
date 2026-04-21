## ADDED Requirements

### Requirement: Stars filter dialog elements have data-testid
The Stars embedded table filter dialog SHALL render `data-testid` attributes for dialog title, apply button, and clear-all button derived from the filter button ID.

#### Scenario: Stars filter dialog testids are present
- **WHEN** the user opens the Stars filter dialog via the filter toolbar button
- **THEN** the dialog title element SHALL have `data-testid` matching `stars.filters.filter.dialogTitle`
- **THEN** the apply button SHALL have `data-testid` matching `stars.filters.filter.actionApply`

#### Scenario: Stars filter clear-all testid appears after adding a filter
- **WHEN** the user opens the Stars filter dialog and adds a filter (e.g., Name)
- **THEN** the clear-all button SHALL have `data-testid` matching `stars.filters.filter.actionClearAll`

### Requirement: Stars export button has data-testid
The Stars embedded table toolbar SHALL render an export button with `data-testid` matching `ViewGalaxyView.view.group.group.stars.toolbarActions.export.id`.

#### Scenario: Stars export button is visible
- **WHEN** the user navigates to a Galaxy view page
- **THEN** the Stars export toolbar button SHALL have exactly one DOM element with its declared `data-testid`
