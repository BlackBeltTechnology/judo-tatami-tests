## ADDED Requirements

### Requirement: TransferObjectB access table, form, and view have data-testid attributes

The RelationTest Actor has a "TransferObjectB" sidebar entry. The spec SHALL test `TransferObjectBTransferObject_Table`, `_Form`, and `_View` constants.

#### Scenario: TransferObjectB table page testids are present
- **WHEN** the user navigates to the TransferObjectB access table via the "TransferObjectB" sidebar button
- **THEN** the page container, table visual element, and inner table SHALL be visible via `getByTestId`
- **THEN** toolbar buttons (filter, refresh, create) SHALL be locatable via their `toolbarActions.*.id` testids

#### Scenario: TransferObjectB create form testids are present
- **WHEN** the user opens the TransferObjectB create form via the Create toolbar button
- **THEN** the form container, visual element, and field inputs SHALL be locatable via `getByTestId`
- **THEN** back and create action buttons SHALL be locatable

#### Scenario: TransferObjectB view page testids are present
- **WHEN** the user creates a TransferObjectB and navigates to its view page
- **THEN** the view container, visual element, field values, and action buttons (back, refresh, delete) SHALL be locatable via `getByTestId`

### Requirement: TransferObjectC access table, form, and view have data-testid attributes

TransferObjectC has its own sidebar entry despite being an aggregation target of TransferObjectA. The spec SHALL test its constants via the sidebar entry. If testids are suppressed by the generator, they SHALL be documented with an accurate label.

#### Scenario: TransferObjectC testids verified at runtime
- **WHEN** the user navigates to TransferObjectC via its sidebar entry
- **THEN** either testids render (and SHALL be asserted for table/form/view) or they are suppressed (and SHALL be documented as `AGGREGATION` with note "sidebar-accessible but testids suppressed by generator")

### Requirement: TransferObjectD access table, form, and view have data-testid attributes

The Actor has a "TransferObjectD" sidebar entry. The spec SHALL test `TransferObjectDTransferObject_Table`, `_Form`, and `_View` constants.

#### Scenario: TransferObjectD table page testids are present
- **WHEN** the user navigates to the TransferObjectD access table via the "TransferObjectD" sidebar button
- **THEN** the page container, table visual element, and inner table SHALL be visible via `getByTestId`
- **THEN** toolbar buttons (filter, refresh, create) SHALL be locatable

#### Scenario: TransferObjectD create form testids are present
- **WHEN** the user opens the TransferObjectD create form
- **THEN** the form container, visual element, and field inputs SHALL be locatable via `getByTestId`

#### Scenario: TransferObjectD view page testids are present
- **WHEN** the user creates a TransferObjectD and navigates to its view page
- **THEN** the view container, fields, and action buttons SHALL be locatable via `getByTestId`

### Requirement: TransferObjectE access table, form, and view have data-testid attributes

TransferObjectE has its own sidebar entry despite being an aggregation target. Same approach as TransferObjectC.

#### Scenario: TransferObjectE testids verified at runtime
- **WHEN** the user navigates to TransferObjectE via its sidebar entry
- **THEN** either testids render (and SHALL be asserted) or they are suppressed (and SHALL be documented with accurate label)

### Requirement: TransferObjectF access table, form, and view have data-testid attributes

The Actor has a "TransferObjectF" sidebar entry. The spec SHALL test its constants.

#### Scenario: TransferObjectF table page testids are present
- **WHEN** the user navigates to TransferObjectF via the "TransferObjectF" sidebar button
- **THEN** the page container, table, toolbar, and columns SHALL be visible via `getByTestId`

#### Scenario: TransferObjectF create form testids are present
- **WHEN** the user opens the TransferObjectF create form
- **THEN** the form container, fields, and action buttons SHALL be locatable

#### Scenario: TransferObjectF view page testids are present
- **WHEN** the user creates a TransferObjectF and navigates to its view
- **THEN** the view container, fields, and action buttons SHALL be locatable

### Requirement: InlineSingleAssociations SHALL be documented with accurate label

InlineSingleAssociations has a sidebar entry but requires pre-existing TransferObjectB records to be usable. It was removed from tests during development. It SHALL be formally documented in "Not Rendered" instead of only mentioned in run notes.

#### Scenario: InlineSingleAssociations documented in Not Rendered
- **WHEN** `InlineSingleAssociationsInlineSingleAssociations_Form`, `_Table`, and `_View_Edit` are exported but not tested
- **THEN** all three SHALL be listed in "Not Rendered" with label `complex-prerequisites` and note "Requires pre-existing TransferObjectB records; testid-only validation cannot seed the required association data"
