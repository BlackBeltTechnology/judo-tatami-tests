## ADDED Requirements

### Requirement: TabularReferenceTableAddSelectorOpenButton has a data-testid attribute
The system SHALL render a `data-testid` attribute on the "Add" button in an embedded association table toolbar (`TabularReferenceTableAddSelectorOpenButton`) matching the ID declared in `VisualElementIds`. This button opens the selector dialog to associate existing records.

#### Scenario: GalaxyDocumentTransfer storages embedded table add button has testid
- **WHEN** the user opens the GalaxyDocumentTransfer create form (`BinaryTypeTestGalaxyDocumentTransfer_Form`)
- **THEN** the "Add" toolbar button of the `storages` embedded table SHALL be locatable via `getByTestId(BinaryTypeTestGalaxyDocumentTransfer_Form.galaxyDocumentTransfer_Form.storages.toolbarActions.add.id)`

### Requirement: TabularReferenceTableBulkRemoveButton has a data-testid when rows are selected
The system SHALL render a `data-testid` attribute on the bulk "Remove" button in an embedded association table (`TabularReferenceTableBulkRemoveButton`) when at least one row is selected. This is distinct from `BulkDeleteButton` (remove disassociates; delete destroys).

#### Scenario: GalaxyDocumentTransfer storages embedded table bulk remove button has testid
- **WHEN** the user opens the GalaxyDocumentTransfer create form and at least one row in the `storages` table is selected
- **THEN** the bulk remove button SHALL be locatable via `getByTestId(BinaryTypeTestGalaxyDocumentTransfer_Form.galaxyDocumentTransfer_Form.storages.toolbarActions.bulkRemove.id)`

### Requirement: TabularReferenceTableRowRemoveButton has a data-testid on association table rows
The system SHALL render a `data-testid` attribute on the row-level "Remove" button in embedded association tables (`TabularReferenceTableRowRemoveButton`) matching the ID declared in `VisualElementIds`.

#### Scenario: GalaxyDocumentTransfer storages embedded table row remove button has testid
- **WHEN** the `storages` embedded table in the GalaxyDocumentTransfer form contains at least one row
- **THEN** the row "Remove" button SHALL be locatable via `getByTestId(BinaryTypeTestGalaxyDocumentTransfer_Form.galaxyDocumentTransfer_Form.storages.rowActions.remove.id)`

### Requirement: TransferObjectTableSetSelectorSetButton has a data-testid in selector context
The system SHALL render a `data-testid` attribute on the "Set" confirm button (`TransferObjectTableSetSelectorSetButton`) when a transfer object table page is opened in selector mode, matching the ID declared in `VisualElementIds`.

#### Scenario: Creature table "Set" button has testid in selector mode
- **WHEN** the Creature table page (`ViewCreatureTable`) is opened as a selector
- **THEN** the "Set" action button SHALL be locatable via `getByTestId(ViewCreatureTable.actions.set.id)`

### Requirement: TransferObjectTableAddSelectorAddButton has a data-testid in selector context
The system SHALL render a `data-testid` attribute on the "Add" confirm button (`TransferObjectTableAddSelectorAddButton`) when a transfer object table page is opened in add-selector mode, matching the ID declared in `VisualElementIds`.

#### Scenario: Creature table "Add" button has testid in selector mode
- **WHEN** the Creature table page (`ViewCreatureTable`) is opened as an add selector
- **THEN** the "Add" action button SHALL be locatable via `getByTestId(ViewCreatureTable.actions.add.id)`
