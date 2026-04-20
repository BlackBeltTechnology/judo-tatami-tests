## ADDED Requirements

### Requirement: BoxManyRelations access table page containers and toolbar have data-testid attributes

The system SHALL render `data-testid` attributes on the BoxManyRelations access table page container, table visual element, table element, and all toolbar action buttons. The generated `VisualElementIds` constants SHALL match the rendered testids.

#### Scenario: BoxManyRelations table page testids are present
- **WHEN** the user navigates to the BoxManyRelations access table page via the "Many" sidebar button
- **THEN** the page container (`BoxManyRelationsBoxManyRelations._id`), table visual element (`boxManyRelations._id`), and table (`boxManyRelations.boxManyRelations._id`) SHALL be visible via `getByTestId`
- **THEN** toolbar buttons for filter, refresh, export, create, and bulk delete SHALL be locatable via their `toolbarActions.*.id` testids

### Requirement: BoxManyRelations access table columns have data-testid attributes

Each column header in the BoxManyRelations access table SHALL render a unique `data-testid` matching the ID declared in the columns constants.

#### Scenario: BoxManyRelations table columns render data-testid
- **WHEN** the user navigates to the BoxManyRelations access table page
- **THEN** columns `colour` and `size` SHALL each have exactly one DOM element with their declared `data-testid`

### Requirement: BoxManyRelations access table filter dialog has data-testid attributes

The system SHALL render `data-testid` attributes on filter dialog elements (title, apply, clear-all buttons).

#### Scenario: BoxManyRelations table filter dialog testids work
- **WHEN** the user opens the filter dialog via the filter toolbar button testid
- **THEN** the filter dialog title SHALL be locatable via `filters.colourFilter.dialogTitle`
- **THEN** the apply button SHALL be locatable via `filters.colourFilter.actionApply`
- **THEN** the clear-all button SHALL be locatable via `filters.colourFilter.actionClearAll`

### Requirement: BoxManyRelations access table row actions have data-testid attributes

When a BoxManyRelations row exists, each row action button SHALL render a unique `data-testid`.

#### Scenario: BoxManyRelations row action buttons render data-testid
- **WHEN** the user navigates to the BoxManyRelations table and at least one row exists
- **THEN** the row action buttons (view, delete) SHALL each be locatable via their `rowActions.*.id` testids

### Requirement: BoxManyRelations create form fields and actions have data-testid attributes

The system SHALL render `data-testid` attributes on the BoxManyRelations create form container, group, fields, and action buttons.

#### Scenario: BoxManyRelations create form testids are present
- **WHEN** the user opens the BoxManyRelations create form via the Create toolbar button
- **THEN** the form container (`BoxManyRelationsForm._id`), form visual element (`form._id`), and Attributes group (`form.attributes._id`) SHALL be visible
- **THEN** form fields `colour` (`StringTypeTextInput`) and `size` (`EnumerationTypeCombo`) SHALL be locatable via their testids
- **THEN** back and create action buttons SHALL be locatable via `actions.back.id` and `actions.create.id`

### Requirement: BoxManyRelations create form can be filled and submitted using testid selectors

The system SHALL allow filling form inputs and submitting using only `getByTestId` selectors.

#### Scenario: Create BoxManyRelations using testid selectors
- **WHEN** the user fills the colour field by locating it via `getByTestId` and finding the input within
- **WHEN** the user selects the size via the `EnumerationTypeCombo` testid
- **WHEN** the user clicks the create button via its testid
- **THEN** the record SHALL be created and appear in the filtered access table

### Requirement: BoxManyRelations view page containers and groups have data-testid attributes

The system SHALL render `data-testid` on the view page container, visual element, and all group containers.

#### Scenario: BoxManyRelations view page container and group testids are present
- **WHEN** the user navigates to a BoxManyRelations view page
- **THEN** the page container (`BoxManyRelationsView._id`), view element (`view._id`), and Attributes group (`view.attributes._id`) SHALL be visible
- **THEN** nested groups SHALL be locatable: Derived Relations (`view.derivedRelations._id`), Stored Containment Relations (`view.storedContainmentRelations._id`), Stored Association Relations (`view.storedAssociationRelations._id`)

### Requirement: BoxManyRelations view page fields have data-testid attributes

The system SHALL render `data-testid` on all form fields within the view page.

#### Scenario: BoxManyRelations view page field testids are present
- **WHEN** the user views a BoxManyRelations record
- **THEN** Attributes group fields SHALL be locatable: `attributes.colour.id`, `attributes.size.id`
- **THEN** Relation links/buttons SHALL be locatable: `derivedRelations.bigThings.id`, `storedContainmentRelations.things.id`

### Requirement: BoxManyRelations view page actions have data-testid attributes

The system SHALL render `data-testid` on page-level action buttons.

#### Scenario: BoxManyRelations view page action testids are present
- **WHEN** the user views a BoxManyRelations record
- **THEN** action buttons SHALL be locatable: `actions.back.id`, `actions.refresh.id`, `actions.delete.id`, `actions.update.id`

### Requirement: BoxManyRelations view page embedded Items table has data-testid attributes

The system SHALL render `data-testid` on embedded table containers and toolbar actions within the view page.

#### Scenario: Items embedded table testids on BoxManyRelations view page
- **WHEN** the user views a BoxManyRelations record
- **THEN** the Items table container (`view.storedContainmentRelations.items._id`) SHALL be visible
- **THEN** Items toolbar buttons SHALL be locatable: `items.toolbarActions.filter.id`, `.refresh.id`, `.create.id`

### Requirement: BoxManyRelations view page can be edited and saved using testid selectors

The system SHALL allow editing field values and saving using only `getByTestId` selectors.

#### Scenario: Edit BoxManyRelations colour using testid selectors
- **WHEN** the user locates the colour field via `getByTestId(attributes.colour.id)` and changes its value
- **WHEN** the user clicks update via `getByTestId(actions.update.id)`
- **THEN** the updated value SHALL persist and be visible after the page refreshes

### Requirement: BoxSingleRelations access table page has data-testid attributes

The system SHALL render `data-testid` attributes on the BoxSingleRelations access table, mirroring the same element types as BoxManyRelations.

#### Scenario: BoxSingleRelations table page testids are present
- **WHEN** the user navigates to the BoxSingleRelations access table page via the "Single" sidebar button
- **THEN** the page container (`BoxSingleRelationsBoxSingleRelations._id`), table visual element, and table element SHALL be visible
- **THEN** toolbar buttons (filter, refresh, export, create, bulk delete) SHALL be locatable via their testids
- **THEN** columns `colour` and `size` SHALL be locatable via their testids

### Requirement: BoxSingleRelations create form has data-testid attributes

The system SHALL render `data-testid` on the BoxSingleRelations create form container, groups, fields, relation links, and action buttons.

#### Scenario: BoxSingleRelations create form testids are present
- **WHEN** the user opens the BoxSingleRelations create form
- **THEN** the form container, visual element, and Attributes group SHALL be visible
- **THEN** form fields `colour` and `size` SHALL be locatable
- **THEN** relation links/buttons SHALL be locatable: `derivedRelations.redLid.id` (`TabularReferenceFieldRelationDefinedLink`), `storedContainmentRelations.lining.id`, `storedAssociationRelations.lid.id`
- **THEN** back and create buttons SHALL be locatable

### Requirement: BoxSingleRelations view page has data-testid attributes

The system SHALL render `data-testid` on the BoxSingleRelations view page containers, groups, fields, relation links, and actions.

#### Scenario: BoxSingleRelations view page testids are present
- **WHEN** the user views a BoxSingleRelations record
- **THEN** the page container, view element, and all groups (Attributes, Derived Relations, Stored Containment Relations, Stored Association Relations) SHALL be visible
- **THEN** fields and relation links SHALL be locatable via their testids
- **THEN** action buttons (back, refresh, delete, cancel, update) SHALL be locatable

### Requirement: Test report is maintained alongside tests

A `test-reports/testreport.md` file SHALL be created and updated in parallel with test implementation, documenting pass/fail results, discovered bugs, and test adjustments.

#### Scenario: Test report tracks results
- **WHEN** tests are implemented and run
- **THEN** the report SHALL list each test with its pass/fail status
- **THEN** any discovered bugs SHALL be documented with root cause and affected component
- **THEN** any test adjustments (e.g., scroll for virtualized columns, dropdown opens) SHALL be documented
