## ADDED Requirements

### Requirement: Galaxy access table row actions have unique data-testid
When a Galaxy row exists in the access table, each row action button SHALL render a unique `data-testid` matching `ViewGalaxyTable.table.table.rowActions.<action>.id`.

#### Scenario: Row action buttons render data-testid on existing rows
- **WHEN** the user navigates to the Galaxies access table page and at least one Galaxy row exists
- **THEN** the row action buttons (view, delete, createDarkMatter, createIntergalacticDust, createInterstellarMedium) SHALL each have exactly one DOM element per row with their declared `data-testid`

### Requirement: Stars embedded table row actions have unique data-testid
When a Star row exists in the embedded Stars table, each row action button SHALL render a unique `data-testid` matching `ViewGalaxyView.view.group.group.stars.rowActions.<action>.id`.

#### Scenario: Stars row action buttons render data-testid on existing rows
- **WHEN** the user navigates to a Galaxy view page and creates a Star in the embedded table
- **THEN** the row action buttons (view, remove, rowDelete) SHALL each have exactly one DOM element per row with their declared `data-testid`
