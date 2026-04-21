## ADDED Requirements

### Requirement: Galaxy access table export button has data-testid
The Galaxy access table toolbar SHALL render an export button with `data-testid` matching `ViewGalaxyTable.table.table.toolbarActions.export.id`.

#### Scenario: Export button is visible on Galaxy table page
- **WHEN** the user navigates to the Galaxies access table page
- **THEN** the export toolbar button SHALL have exactly one DOM element with its declared `data-testid`

### Requirement: Galaxy access table bulk delete button has data-testid when rows selected
The Galaxy access table toolbar SHALL render a bulk delete button with `data-testid` matching `ViewGalaxyTable.table.table.toolbarActions.bulkDelete.id` when rows are selected.

#### Scenario: Bulk delete button appears after selecting rows
- **WHEN** the user navigates to the Galaxies access table page and selects one or more rows
- **THEN** the bulk delete toolbar button SHALL have exactly one DOM element with its declared `data-testid`

### Requirement: Stars embedded table clear button has data-testid when rows exist
The Stars embedded table toolbar SHALL render a clear button with `data-testid` matching `ViewGalaxyView.view.group.group.stars.toolbarActions.clear.id` when star rows exist.

#### Scenario: Clear button appears after creating stars
- **WHEN** the user navigates to a Galaxy view page and creates a Star
- **THEN** the clear toolbar button SHALL have exactly one DOM element with its declared `data-testid`
