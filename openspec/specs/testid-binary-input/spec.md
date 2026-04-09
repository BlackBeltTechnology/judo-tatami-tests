## ADDED Requirements

### Requirement: BinaryTypeInput container has a data-testid attribute
The system SHALL render a `data-testid` attribute on the `BinaryTypeInput` container element matching the ID declared in `VisualElementIds`.

#### Scenario: GalaxyDocumentTransfer form BinaryTypeInput container has testid
- **WHEN** the user opens the GalaxyDocumentTransfer create form (`BinaryTypeTestGalaxyDocumentTransfer_Form`)
- **THEN** the `jpgAndWord` binary field container SHALL be locatable via `getByTestId(BinaryTypeTestGalaxyDocumentTransfer_Form.galaxyDocumentTransfer_Form.group.jpgAndWord.id)`

### Requirement: BinaryTypeInput upload action button has a data-testid attribute
The system SHALL render a `data-testid` attribute on the upload action button of a `BinaryTypeInput` field, derived by appending `-upload` to the container testid.

#### Scenario: BinaryTypeInput upload button has testid
- **WHEN** the user opens the GalaxyDocumentTransfer create form
- **THEN** the upload button of the `jpgAndWord` field SHALL be locatable via `getByTestId(BinaryTypeTestGalaxyDocumentTransfer_Form.galaxyDocumentTransfer_Form.group.jpgAndWord.upload)`

### Requirement: BinaryTypeInput download action button has a data-testid attribute
The system SHALL render a `data-testid` attribute on the download action button of a `BinaryTypeInput` field, derived by appending `-download` to the container testid. The button is present in the DOM even before a file is uploaded (its visibility depends on whether a file is stored).

#### Scenario: BinaryTypeInput download button testid is present in DOM
- **WHEN** the user opens the GalaxyDocumentTransfer create form
- **THEN** the download button of the `jpgAndWord` field SHALL have a testid matching `BinaryTypeTestGalaxyDocumentTransfer_Form.galaxyDocumentTransfer_Form.group.jpgAndWord.download`

### Requirement: BinaryTypeInput view action button has a data-testid attribute
The system SHALL render a `data-testid` attribute on the view/preview action button of a `BinaryTypeInput` field, derived by appending `-view` to the container testid.

#### Scenario: BinaryTypeInput view button testid is present in DOM
- **WHEN** the user opens the GalaxyDocumentTransfer create form
- **THEN** the view button of the `jpgAndWord` field SHALL have a testid matching `BinaryTypeTestGalaxyDocumentTransfer_Form.galaxyDocumentTransfer_Form.group.jpgAndWord.view`

### Requirement: BinaryTypeInput remove action button has a data-testid attribute
The system SHALL render a `data-testid` attribute on the remove action button of a `BinaryTypeInput` field, derived by appending `-remove` to the container testid.

#### Scenario: BinaryTypeInput remove button testid is present in DOM
- **WHEN** the user opens the GalaxyDocumentTransfer create form
- **THEN** the remove button of the `jpgAndWord` field SHALL have a testid matching `BinaryTypeTestGalaxyDocumentTransfer_Form.galaxyDocumentTransfer_Form.group.jpgAndWord.remove`
