## ADDED Requirements

### Requirement: Table page containers and toolbar actions have data-testid attributes
The system SHALL render `data-testid` attributes on table page containers, table elements, and all toolbar action buttons. The generated `VisualElementIds` constants SHALL match the rendered testids.

#### Scenario: Galaxy table page testids are present
- **WHEN** the user navigates to the Galaxies access table page
- **THEN** the page container (`ViewGalaxyTable._id`), table visual element (`ViewGalaxyTable.table._id`), and table itself (`ViewGalaxyTable.table.table._id`) SHALL be visible via `getByTestId`
- **THEN** toolbar buttons for filter, refresh, export, create, and bulk delete SHALL be locatable via their `ViewGalaxyTable.table.table.toolbarActions.*.id` testids

### Requirement: Table filter dialog elements have data-testid attributes
The system SHALL render `data-testid` attributes on filter dialog titles, apply buttons, and clear-all buttons.

#### Scenario: Galaxy table filter dialog testids work
- **WHEN** the user opens the filter dialog via the filter toolbar button testid
- **THEN** the filter dialog title SHALL be locatable via `filters.nameFilterFilter.dialogTitle`
- **THEN** the apply button SHALL be locatable via `filters.nameFilterFilter.actionApply`
- **THEN** the clear-all button SHALL be locatable via `filters.nameFilterFilter.actionClearAll`

### Requirement: Form page fields and actions have data-testid attributes
The system SHALL render `data-testid` attributes on form page containers, all form input fields, and form action buttons.

#### Scenario: Galaxy create form testids are present
- **WHEN** the user opens the Galaxy create form
- **THEN** the form container (`ViewGalaxyForm._id`) SHALL be visible via `getByTestId`
- **THEN** each form field SHALL be locatable via testid: `form.name.id`, `form.real.id`, `form.constellation.id`, `form.magnitude.id`, `form.nakedEye.id`, `form.originOfName.id`, `form.discovered.id`, `form.astronomer.id`
- **THEN** the back and create action buttons SHALL be locatable via `actions.back.id` and `actions.create.id`

### Requirement: Form fields can be filled and submitted using testid selectors
The system SHALL allow filling form inputs and submitting forms using only `getByTestId` selectors from `VisualElementIds`.

#### Scenario: Create Galaxy using testid selectors
- **WHEN** the user fills the name, constellation, and magnitude fields by locating them via `getByTestId` and finding the input within the container
- **WHEN** the user clicks the create button via its testid
- **THEN** the galaxy SHALL be created and appear in the filtered access table

### Requirement: View page containers and groups have data-testid attributes
The system SHALL render `data-testid` attributes on view page containers and all nested group containers.

#### Scenario: Galaxy view page container and group testids are present
- **WHEN** the user navigates to a Galaxy view page
- **THEN** the page container (`ViewGalaxyView._id`), view element (`view._id`), and top-level group (`view.group._id`) SHALL be visible
- **THEN** nested groups SHALL be locatable: Stars group (`view.group.group._id`), About group (`view.group.group_2._id`), Discoverer group (`view.group.discoverer._id`), Matter group (`view.group.group_3._id`)

### Requirement: View page form fields have data-testid attributes
The system SHALL render `data-testid` attributes on all form fields within a view page, including fields in nested groups.

#### Scenario: Galaxy view page field testids are present
- **WHEN** the user views a Galaxy
- **THEN** About group fields SHALL be locatable: `group_2.group.name.id`, `group_2.group.real.id`, `group_2.constellation.id`, `group_2.magnitude.id`, `group_2.nakedEye.id`, `group_2.originOfName.id`
- **THEN** Discoverer group fields SHALL be locatable: `discoverer.discovered.id`, `discoverer.astronomer.id`

### Requirement: View page actions have data-testid attributes
The system SHALL render `data-testid` attributes on all page-level action buttons (back, refresh, delete, update).

#### Scenario: Galaxy view page action testids are present
- **WHEN** the user views a Galaxy
- **THEN** action buttons SHALL be locatable via testid: `actions.back.id`, `actions.refresh.id`, `actions.delete.id`, `actions.update.id`

### Requirement: Embedded tables within view pages have data-testid attributes
The system SHALL render `data-testid` attributes on embedded table containers and their toolbar actions within view pages.

#### Scenario: Stars table testids on Galaxy view page
- **WHEN** the user views a Galaxy that has a Stars embedded table
- **THEN** the Stars table container (`view.group.group.stars._id`) SHALL be visible
- **THEN** Stars toolbar buttons SHALL be locatable: `stars.toolbarActions.filter.id`, `.refresh.id`, `.create.id`, `.bulkDelete.id`

### Requirement: Action groups and their operations have data-testid attributes
The system SHALL render `data-testid` attributes on action group containers and each operation button within them.

#### Scenario: Matter action group testids on Galaxy view page
- **WHEN** the user views a Galaxy
- **THEN** Matter group fields SHALL be locatable: `group_3.matter.id`, `group_3.darkMatter.id`, `group_3.intergalacticDust.id`, `group_3.interstellarMedium.id`
- **THEN** the action group container (`group_3.actionGroup._id`) and its operations SHALL be locatable: `createDarkMatter.id`, `createIntergalacticDust.id`, `createInterstellarMedium.id`

### Requirement: View page fields can be edited and saved using testid selectors
The system SHALL allow editing field values and saving changes using only `getByTestId` selectors.

#### Scenario: Edit Galaxy name using testid selectors
- **WHEN** the user locates the name field via `getByTestId(group_2.group.name.id)` and changes its value
- **WHEN** the user clicks update via `getByTestId(actions.update.id)`
- **THEN** the updated value SHALL persist and be visible after the page refreshes
