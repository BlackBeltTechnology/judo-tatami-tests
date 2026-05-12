## ADDED Requirements

### Requirement: Galaxy access table columns have unique data-testid
Each column header in the Galaxy access table page SHALL render a unique `data-testid` attribute matching the ID declared in `ViewGalaxyTable.table.table.columns.<field>.id`.

#### Scenario: All Galaxy table columns render data-testid
- **WHEN** the user navigates to the Galaxies access table page
- **THEN** each column (name, real, constellation, magnitude, nakedEye, darkMatter, intergalacticDust, interstellarMedium, discovered) SHALL have exactly one DOM element with its declared `data-testid`

### Requirement: Stars embedded table column has unique data-testid
The Stars embedded table on the Galaxy view page SHALL render a `data-testid` attribute on its column header matching `ViewGalaxyView.view.group.group.stars.columns.name.id`.

#### Scenario: Stars table name column renders data-testid
- **WHEN** the user navigates to a Galaxy view page
- **THEN** the Stars table name column SHALL have exactly one DOM element with its declared `data-testid`
