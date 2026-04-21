## ADDED Requirements

### Requirement: Star Systems access table and form have data-testid attributes

The ActionGroupTest God actor has a "Star Systems" sidebar entry. The spec SHALL test the access table and create form for `CreatePageTestStarSystemTransferStarSystemTransfer_*` constants.

#### Scenario: Star Systems table page testids are present
- **WHEN** the user navigates to the Star Systems access table via the "Star Systems" sidebar button
- **THEN** the page container, table visual element, and inner table SHALL be visible via `getByTestId`
- **THEN** toolbar buttons (filter, refresh, create) SHALL be locatable via their `toolbarActions.*.id` testids

#### Scenario: Star Systems table columns have testids
- **WHEN** the user views the Star Systems access table
- **THEN** all column headers SHALL be locatable via their `columns.*.id` testids

#### Scenario: Star Systems create form testids are present
- **WHEN** the user opens the Star Systems create form via the Create toolbar button
- **THEN** the form container, visual element, and all field inputs SHALL be locatable via `getByTestId`
- **THEN** back and create action buttons SHALL be locatable via their testids

### Requirement: Space Probes access table and form have data-testid attributes

The God actor has a "Space Probes" sidebar entry. The spec SHALL test `EntitiesOnFrontendSpaceProbeSpaceProbe_*` constants.

#### Scenario: Space Probes table page testids are present
- **WHEN** the user navigates to the Space Probes access table via the "Space Probes" sidebar button
- **THEN** the page container, table visual element, and inner table SHALL be visible via `getByTestId`
- **THEN** toolbar buttons (filter, refresh, create) SHALL be locatable

#### Scenario: Space Probes create form testids are present
- **WHEN** the user opens the Space Probes create form
- **THEN** the form container, visual element, and all field inputs SHALL be locatable via `getByTestId`

### Requirement: Spaceships access table and view page have data-testid attributes

The Spaceships sidebar entry already has Form coverage. The spec SHALL additionally test `ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Table` and `_View_Edit`.

#### Scenario: Spaceships table page testids are present
- **WHEN** the user navigates to the Spaceships access table via the "Spaceships" sidebar button
- **THEN** the page container, table visual element, inner table, toolbar buttons, and column headers SHALL be visible via `getByTestId`

#### Scenario: Spaceships view page testids are present
- **WHEN** the user creates a SpaceShip and navigates to its view page
- **THEN** the view container, visual element, fields, and action buttons (back, refresh) SHALL be locatable via `getByTestId`

### Requirement: Documents access table and view page have data-testid attributes

The Documents sidebar entry already has Form coverage. The spec SHALL additionally test `BinaryTypeTestGalaxyDocumentTransferGalaxyDocumentTransfer_Table` and `_View_Edit`.

#### Scenario: Documents table page testids are present
- **WHEN** the user navigates to the Documents access table via the "Documents of Galaxies" sidebar button
- **THEN** the page container, table visual element, inner table, toolbar buttons, and column headers SHALL be visible via `getByTestId`

#### Scenario: Documents view page testids are present
- **WHEN** the user creates a Document and navigates to its view page
- **THEN** the view container, visual element, fields, and action buttons SHALL be locatable via `getByTestId`

### Requirement: Matters access table and view page have data-testid attributes

The Matters sidebar entry already has Form coverage. The spec SHALL additionally test `ViewMatterTable` and `ViewMatterView`.

#### Scenario: Matters table page testids are present
- **WHEN** the user navigates to the Matters access table via the "Matters" sidebar button
- **THEN** the page container, table visual element, inner table, toolbar buttons, and column headers SHALL be visible via `getByTestId`

#### Scenario: Matters view page testids are present
- **WHEN** the user creates a Matter and navigates to its view page
- **THEN** the view container, visual element, fields, and action buttons SHALL be locatable via `getByTestId`

### Requirement: Crews, Missions, and Engines access tables have data-testid attributes

The God actor has sidebar entries for "Crews", "Missions", and "Engines". If their access-page testids render (runtime verification needed), the spec SHALL test their Table/Form/View constants. If testids are suppressed by the generator despite sidebar accessibility, the report SHALL document them with an accurate label.

#### Scenario: Crews/Missions/Engines tables testids verified at runtime
- **WHEN** the user navigates to the Crews/Missions/Engines access table via its sidebar button
- **THEN** either the page testids render (and SHALL be asserted) or they are suppressed (and SHALL be documented as `AGGREGATION` with note "sidebar-accessible but testids suppressed by generator")

### Requirement: All non-sidebar constants SHALL be documented in the report

All VisualElementIds exports that are not sidebar-accessible and not already tested SHALL be listed in the report's "Not Rendered" section with individual constant names and root-cause labels.

#### Scenario: Non-sidebar constants documented
- **WHEN** a constant like `ViewEntropyForm`, `ViewMagicWandMagicWand_Table`, or `ViewStackOverflowInBigBangTable` has no sidebar menu item
- **THEN** it SHALL be listed in "Not Rendered" with label `unreachable-via-sidebar`

#### Scenario: Single-entity access variants documented
- **WHEN** Planet is a derived single-entity access (no table page)
- **THEN** `PlanetForm` and `PlanetTable` SHALL be listed as `single-entity-access`

#### Scenario: Hidden menu items documented
- **WHEN** "Color Info" menu item has `hidden="true"` in the model
- **THEN** the associated `Star*` base-entity constants SHALL be listed as `hidden-menu-item`
