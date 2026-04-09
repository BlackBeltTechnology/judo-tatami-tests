## ADDED Requirements

### Requirement: TransferObjectA access table page has data-testid attributes

The system SHALL render `data-testid` attributes on the TransferObjectA access table page container, table visual element, inner table element, and toolbar action buttons.

#### Scenario: TransferObjectA table page testids are present
- **WHEN** the user navigates to the TransferObjectA access table via the "TransferObjectA" sidebar button
- **THEN** the page container (`TransferObjectATransferObject_Table._id`), table visual element (`transferObject_Table._id`), and inner table (`transferObject_Table.transferObject_Table._id`) SHALL be visible via `getByTestId`
- **THEN** toolbar buttons for filter, refresh, create, add, clear, bulkRemove, and bulkDelete SHALL be locatable via their `toolbarActions.*.id` testids (conditional buttons tested separately)

### Requirement: TransferObjectA table columns have data-testid attributes

Each column header in the TransferObjectA access table SHALL render a `data-testid` matching the ID declared in the columns constants.

#### Scenario: TransferObjectA table columns render data-testid
- **WHEN** the user navigates to the TransferObjectA access table
- **THEN** the `field` column SHALL have a DOM element with its declared `data-testid`

### Requirement: TransferObjectA table filter dialog has data-testid attributes

#### Scenario: TransferObjectA filter dialog testids work
- **WHEN** the user opens the filter dialog via the filter toolbar button testid
- **THEN** the filter dialog title SHALL be locatable via `${filterButtonId}-dialog-title`
- **THEN** the apply button SHALL be locatable via `${filterButtonId}-action-apply`

### Requirement: TransferObjectA table row actions have data-testid attributes

#### Scenario: TransferObjectA row action buttons render data-testid
- **WHEN** the user navigates to the TransferObjectA table and at least one row exists
- **THEN** the row action buttons (view, remove, rowDelete) SHALL be locatable via their `rowActions.*.id` testids

### Requirement: TransferObjectA create form has data-testid attributes

The system SHALL render `data-testid` on the TransferObjectA create form container, visual element, fields, embedded relation tables, single relation links, and action buttons.

#### Scenario: TransferObjectA create form testids are present
- **WHEN** the user opens the TransferObjectA create form via the Create toolbar button
- **THEN** the form container (`TransferObjectATransferObject_Form._id`) and form visual element (`transferObject_Form._id`) SHALL be visible
- **THEN** the `field` input SHALL be locatable via its testid
- **THEN** embedded relation tables (manyAssociationAssociation, manyAggregationAssociation, manyAssociationComposition, manyAggregationComposition) SHALL have their `_id` testids present
- **THEN** single relation links (singleAssociationAssociation, singleAggregationAssociation, singleAssociationComposition, singleAggregationComposition) SHALL be locatable via their testids
- **THEN** back and create action buttons SHALL be locatable via `actions.back.id` and `actions.create.id`

### Requirement: TransferObjectA create form can be submitted using testid selectors

#### Scenario: Create TransferObjectA using testid selectors
- **WHEN** the user fills the field input via `getByTestId` and clicks the create button via its testid
- **THEN** the record SHALL be created and appear in the filtered access table

### Requirement: TransferObjectA view page has data-testid attributes

The system SHALL render `data-testid` on the view page container, visual element, field, tab bar with groups, relation buttons, and action buttons.

#### Scenario: TransferObjectA view page testids are present
- **WHEN** the user navigates to a TransferObjectA view page
- **THEN** the page container (`TransferObjectATransferObject_View._id`) and view element (`transferObject_View._id`) SHALL be visible
- **THEN** the `field` input SHALL be locatable via its testid
- **THEN** the tab bar (`tabBar._id`) and tab groups (Many, Single) SHALL be locatable
- **THEN** relation buttons within groups SHALL be locatable via their testids
- **THEN** action buttons (back, refresh, delete) SHALL be locatable (cancel/update are conditional)

### Requirement: InlineEditTransfer access table has data-testid attributes

#### Scenario: InlineEditTransfer table page testids are present
- **WHEN** the user navigates to the InlineEditTransfer access table via the "InlineEditTransfer" sidebar button
- **THEN** the page container (`InlineEditTransferInlineEditTransfer_Table._id`), table visual element, and inner table SHALL be visible
- **THEN** toolbar buttons SHALL be locatable via their testids

### Requirement: InlineEditTransfer create form has data-testid attributes

#### Scenario: InlineEditTransfer create form testids are present
- **WHEN** the user opens the InlineEditTransfer create form
- **THEN** the form container, visual element, `field` input, embedded relation tables (manyAggregationAssociation, manyAggregationComposition), and action buttons SHALL be locatable via their testids

### Requirement: InlineEditTransfer view/edit page has data-testid attributes

#### Scenario: InlineEditTransfer view/edit page testids are present
- **WHEN** the user navigates to an InlineEditTransfer view/edit page
- **THEN** the page container (`InlineEditTransferInlineEditTransfer_View_Edit._id`), visual element, fields, embedded tables, and action buttons SHALL be locatable via their testids

### Requirement: InlineSingleAssociations access table has data-testid attributes

#### Scenario: InlineSingleAssociations table page testids are present
- **WHEN** the user navigates to the InlineSingleAssociations access table via the "InlineSingleAssociations" sidebar button
- **THEN** the page container, table visual element, inner table, and toolbar buttons SHALL be locatable via their testids

### Requirement: InlineSingleAssociations create form has data-testid attributes

#### Scenario: InlineSingleAssociations create form testids are present
- **WHEN** the user opens the InlineSingleAssociations create form
- **THEN** the form container, visual element, `field` input, embedded relation tables/links, and action buttons SHALL be locatable via their testids

### Requirement: InlineSingleAssociations view/edit page has data-testid attributes

#### Scenario: InlineSingleAssociations view/edit page testids are present
- **WHEN** the user navigates to an InlineSingleAssociations view/edit page
- **THEN** the page container, visual element, fields, embedded tables/links, and action buttons SHALL be locatable

### Requirement: TagContainerTransfer access table has data-testid attributes

#### Scenario: TagContainerTransfer table page testids are present
- **WHEN** the user navigates to the TagContainerTransfer access table via the "TagContainerTransfer" sidebar button
- **THEN** the page container, table visual element, inner table, and toolbar buttons SHALL be locatable via their testids

### Requirement: TagContainerTransfer create form has data-testid attributes

#### Scenario: TagContainerTransfer create form testids are present
- **WHEN** the user opens the TagContainerTransfer create form
- **THEN** the form container, visual element, `field` input, embedded relation tables (manyAggregationCompostion, manyAggregationAssociation, manyTransient), and action buttons SHALL be locatable via their testids

### Requirement: TagContainerTransfer view/edit page has data-testid attributes

#### Scenario: TagContainerTransfer view/edit page testids are present
- **WHEN** the user navigates to a TagContainerTransfer view/edit page
- **THEN** the page container, visual element, fields, embedded tables, and action buttons SHALL be locatable

### Requirement: TransferObjectH access table has data-testid attributes

#### Scenario: TransferObjectH table page testids are present
- **WHEN** the user navigates to the TransferObjectH access table via the "TransferObjectH" sidebar button
- **THEN** the page container, table visual element, inner table, and toolbar buttons SHALL be locatable

### Requirement: TransferObjectH create form has data-testid attributes

#### Scenario: TransferObjectH create form testids are present
- **WHEN** the user opens the TransferObjectH create form
- **THEN** the form container, visual element, fields, embedded relation tables, and action buttons SHALL be locatable

### Requirement: TransferObjectH view/edit page has data-testid attributes

#### Scenario: TransferObjectH view/edit page testids are present
- **WHEN** the user navigates to a TransferObjectH view/edit page
- **THEN** the page container, visual element, fields, embedded tables, and action buttons SHALL be locatable

### Requirement: Test report is maintained alongside tests

A `test-reports/testreport.md` file SHALL be created and updated documenting pass/fail results, discovered bugs, and test adjustments.

#### Scenario: Test report tracks results
- **WHEN** tests are implemented and run
- **THEN** the report SHALL list each test with its pass/fail status
- **THEN** any discovered bugs SHALL be documented with root cause and fix
