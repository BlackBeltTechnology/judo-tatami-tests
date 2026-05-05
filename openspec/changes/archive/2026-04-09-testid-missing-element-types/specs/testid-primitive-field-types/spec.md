## ADDED Requirements

### Requirement: DateTypeInput fields have data-testid attributes
The system SHALL render a `data-testid` attribute on `DateTypeInput` form fields matching the ID declared in `VisualElementIds`. This is distinct from `TimestampTypeDateTimeInput` (date + time) — it covers date-only fields.

#### Scenario: Astronomer form DateTypeInput has testid
- **WHEN** the user opens the Astronomer create form (`ViewAstronomerTransferObject_Form`)
- **THEN** the `born` date field SHALL be locatable via `getByTestId(ViewAstronomerTransferObject_Form.transferObject_Form.born.id)`

### Requirement: TimeTypeTypeTimeInput fields have data-testid attributes
The system SHALL render a `data-testid` attribute on `TimeTypeTypeTimeInput` form fields matching the ID declared in `VisualElementIds`. This is the time-only input variant.

#### Scenario: SpaceShip form TimeTypeTypeTimeInput has testid
- **WHEN** the user opens the SpaceShip create form (`ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Form`)
- **THEN** the `launches` time field SHALL be locatable via `getByTestId(ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Form.spaceShipTransfer_Form.attributes.launches.id)`

### Requirement: EnumerationTypeToggleButtonbar fields have data-testid attributes
The system SHALL render a `data-testid` attribute on toggle button bar enum fields matching the ID declared in `VisualElementIds`.

#### Scenario: Astronomer form EnumerationTypeToggleButtonbar has testid
- **WHEN** the user opens the Astronomer create form (`ViewAstronomerTransferObject_Form`)
- **THEN** the `gender` toggle button bar field SHALL be locatable via `getByTestId(ViewAstronomerTransferObject_Form.transferObject_Form.gender.id)`

### Requirement: EnumerationTypeCombo fields have data-testid attributes
The system SHALL render a `data-testid` attribute on combo box (dropdown) enum fields matching the ID declared in `VisualElementIds`.

#### Scenario: MagicWand form EnumerationTypeCombo has testid
- **WHEN** the user opens the MagicWand operation input form (`ViewMagicWandMagicWand_Form`)
- **THEN** the `perform` combo field SHALL be locatable via `getByTestId(ViewMagicWandMagicWand_Form.magicWand_Form.perform.id)`

### Requirement: StringTypeFormatted fields have data-testid attributes
The system SHALL render a `data-testid` attribute on display-only formatted string fields matching the ID declared in `VisualElementIds`.

#### Scenario: Message view StringTypeFormatted has testid
- **WHEN** the user navigates to a Message view page (`ViewMessageView`)
- **THEN** the `message` formatted string field SHALL be locatable via `getByTestId(ViewMessageView.view.message.id)`
