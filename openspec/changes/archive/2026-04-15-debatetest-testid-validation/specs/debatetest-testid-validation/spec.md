## ADDED Requirements

### Requirement: DebateTO access table page containers and toolbar have data-testid attributes

The system SHALL render `data-testid` attributes on the DebateTO access table page container, table visual element, table element, and all toolbar action buttons. The generated `VisualElementIds` constants SHALL match the rendered testids.

#### Scenario: DebateTO table page testids are present
- **WHEN** the user navigates to the DebateTO access table page via the "DebateTO" sidebar button
- **THEN** the page container (`DebateTOTransferObject_Table._id`), table visual element (`table._id`), and table element (`table.table._id`) SHALL be visible via `getByTestId`
- **THEN** toolbar buttons for filter, refresh, export, and create SHALL be locatable via their `toolbarActions.*.id` testids

### Requirement: DebateTO access table columns have data-testid attributes

Each column header in the DebateTO access table SHALL render a unique `data-testid` matching the ID declared in the columns constants.

#### Scenario: DebateTO table columns render data-testid
- **WHEN** the user navigates to the DebateTO access table page
- **THEN** columns `title` and `description` SHALL each have exactly one DOM element with their declared `data-testid`

### Requirement: DebateTO access table filter dialog has data-testid attributes

The system SHALL render `data-testid` attributes on filter dialog elements.

#### Scenario: DebateTO table filter dialog testids work
- **WHEN** the user opens the filter dialog via the filter toolbar button testid
- **THEN** the filter dialog title SHALL be locatable via `${filterButtonId}-dialog-title`
- **THEN** the apply button SHALL be locatable via `${filterButtonId}-action-apply`

### Requirement: DebateTO access table row actions have data-testid attributes

When a DebateTO row exists, each row action button SHALL render a unique `data-testid`.

#### Scenario: DebateTO row action buttons render data-testid
- **WHEN** the user navigates to the DebateTO table and at least one row exists
- **THEN** the row action buttons (view, delete) SHALL each be locatable via their `rowActions.*.id` testids

### Requirement: DebateTO create form fields and actions have data-testid attributes

The system SHALL render `data-testid` attributes on the DebateTO create form container, group, fields, and action buttons.

#### Scenario: DebateTO create form testids are present
- **WHEN** the user opens the DebateTO create form via the Create toolbar button
- **THEN** the form container (`DebateTOTransferObject_Form._id`), form visual element (`form._id`), and group SHALL be visible
- **THEN** form fields `title` and `description` SHALL be locatable via their testids
- **THEN** back and create action buttons SHALL be locatable via `actions.back.id` and `actions.create.id`

### Requirement: DebateTO create form can be filled and submitted using testid selectors

The system SHALL allow filling form inputs and submitting using only `getByTestId` selectors.

#### Scenario: Create DebateTO using testid selectors
- **WHEN** the user fills the title and description fields by locating them via `getByTestId`
- **WHEN** the user clicks the create button via its testid
- **THEN** the record SHALL be created and appear in the filtered access table

### Requirement: DebateTO view page containers and fields have data-testid attributes

The system SHALL render `data-testid` on the view page container, visual element, group, and all fields.

#### Scenario: DebateTO view page container and field testids are present
- **WHEN** the user navigates to a DebateTO view page
- **THEN** the page container (`DebateTOTransferObject_View._id`), view element (`view._id`), and group (`view.group._id`) SHALL be visible
- **THEN** fields `title` and `description` SHALL be locatable via their testids

### Requirement: DebateTO view page action buttons have data-testid attributes

The system SHALL render `data-testid` on page-level action buttons.

#### Scenario: DebateTO view page action testids are present
- **WHEN** the user views a DebateTO record
- **THEN** action buttons SHALL be locatable: `actions.back.id`, `actions.refresh.id`, `actions.delete.id`

### Requirement: DebateTO view page has createArgument operation button with data-testid

The system SHALL render `data-testid` on the createArgument operation button.

#### Scenario: DebateTO view createArgument operation testid is present
- **WHEN** the user views a DebateTO record
- **THEN** the createArgument operation button SHALL be locatable via its testid in the view group

### Requirement: DebateTO view page embedded pros and cons tables have data-testid attributes

The system SHALL render `data-testid` on the embedded pros and cons table containers and their toolbar actions within the DebateTO view page.

#### Scenario: Embedded pros and cons table testids on DebateTO view page
- **WHEN** the user views a DebateTO record
- **THEN** the pros table container (`view.pros._id`) and cons table container (`view.cons._id`) SHALL be visible
- **THEN** toolbar buttons for each table (filter, refresh) SHALL be locatable via their testids

### Requirement: CreateArgumentInput form has data-testid attributes when opened via operation

The system SHALL render `data-testid` on the CreateArgumentInput form container, group, fields, and buttons when opened via the createArgument operation.

#### Scenario: CreateArgumentInput form testids are present
- **WHEN** the user clicks the createArgument button on a DebateTO view page
- **THEN** the form container (`CreateArgumentInputCreateArgumentInput_Form._id`) and form visual element (`form._id`) SHALL be visible
- **THEN** fields `title` (StringTypeTextInput), `type` (EnumerationTypeCombo), and `description` (StringTypeTextArea) SHALL be locatable via their testids
- **THEN** the `ok` and `cancel` buttons in the buttons group SHALL be locatable via their testids

### Requirement: ProTO view page has operation buttons with data-testid attributes

The system SHALL render `data-testid` on the ProTO view page's operation buttons (voteUp, voteDown, createArgument) and vote count fields.

#### Scenario: ProTO view page operation and field testids are present
- **WHEN** the user navigates to a ProTO argument view page
- **THEN** the page container (`ProTOTransferObject_View._id`), view element, and group SHALL be visible
- **THEN** operation buttons `createArgument`, `voteUp`, and `voteDown` SHALL be locatable via their testids
- **THEN** fields `voteUpCount` and `voteDownCount` SHALL be locatable via their testids

### Requirement: ConTO view page has operation buttons with data-testid attributes

The system SHALL render `data-testid` on the ConTO view page's operation buttons and vote count fields, mirroring ProTO.

#### Scenario: ConTO view page operation and field testids are present
- **WHEN** the user navigates to a ConTO argument view page
- **THEN** the page container (`ConTOTransferObject_View._id`), view element, and group SHALL be visible
- **THEN** operation buttons `createArgument`, `voteUp`, and `voteDown` SHALL be locatable via their testids
- **THEN** fields `voteUpCount` and `voteDownCount` SHALL be locatable via their testids

### Requirement: Test report is maintained alongside tests

A `test-reports/testreport.md` file SHALL be created and updated in parallel with test implementation.

#### Scenario: Test report tracks results
- **WHEN** tests are implemented and run
- **THEN** the report SHALL list each test block with its pass/fail status
- **THEN** any discovered bugs SHALL be documented with root cause and affected component
