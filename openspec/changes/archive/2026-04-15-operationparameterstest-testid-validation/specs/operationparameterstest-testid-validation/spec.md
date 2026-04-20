## ADDED Requirements

### Requirement: Florists access table page containers and toolbar have data-testid attributes

The system SHALL render `data-testid` attributes on the Florists access table page container, table visual element, table element, and all toolbar action buttons. The generated `VisualElementIds` constants SHALL match the rendered testids.

#### Scenario: Florists table page testids are present
- **WHEN** the user navigates to the Florists access table page via the "Florists" sidebar button
- **THEN** the page container, table visual element, and inner table element SHALL be visible via `getByTestId`
- **THEN** toolbar buttons for filter, refresh, and create SHALL be locatable via their `toolbarActions.*.id` testids

### Requirement: Florists access table columns, filter dialog, and row actions have data-testid attributes

The system SHALL render `data-testid` on each column header, filter dialog element, and row action button of the Florists table.

#### Scenario: Florists table columns render data-testid
- **WHEN** the user is on the Florists access table page
- **THEN** each declared column SHALL have exactly one DOM element with its declared `data-testid`

#### Scenario: Florists filter dialog testids work
- **WHEN** the user opens the filter dialog via the filter toolbar button testid
- **THEN** the filter dialog title SHALL be locatable via `${filterButtonId}-dialog-title`
- **THEN** the apply button SHALL be locatable via `${filterButtonId}-action-apply`

#### Scenario: Florists row action buttons render data-testid
- **WHEN** at least one Florists row exists
- **THEN** each row action button declared in `rowActions.*.id` SHALL be locatable via its testid (opened from the row dropdown if applicable)

### Requirement: Florists create form and view page have data-testid attributes

The system SHALL render `data-testid` on the Florists create form container, group, fields, action buttons, and on the view page container, fields, and action buttons.

#### Scenario: Florists create form testids are present
- **WHEN** the user opens the Florists create form via the Create toolbar button
- **THEN** the form container, form visual element, and group SHALL be visible via `getByTestId`
- **THEN** declared form fields SHALL be locatable via their testids
- **THEN** back and create action buttons SHALL be locatable via `actions.back.id` and `actions.create.id`

#### Scenario: Florists can be created and the view page opens with testid-addressable elements
- **WHEN** the user fills required form fields using `getByTestId` selectors and submits via the create action testid
- **THEN** the record SHALL be created
- **WHEN** the user opens the newly created Florists record's view page
- **THEN** the page container, view element, group, declared fields, and view-level action buttons SHALL be locatable via their testids

### Requirement: Gardeners access table, create form, and view page have data-testid attributes

The system SHALL render `data-testid` on the Gardeners table (container, toolbar, columns, filter dialog, row actions), create form (container, group, fields, actions), and view page (container, fields, actions) — mirroring the Florists requirements.

#### Scenario: Gardeners access table testids
- **WHEN** the user navigates to the Gardeners access table via the "Gardeners" sidebar button
- **THEN** page container, table elements, toolbar actions, columns, filter dialog, and row actions SHALL be locatable via `getByTestId`

#### Scenario: Gardeners create and view flow via testids
- **WHEN** the user creates a Gardeners record using `getByTestId` selectors
- **THEN** the record view page SHALL render with testid-addressable container, fields, and actions

### Requirement: Gardens access table and view page have data-testid attributes

The system SHALL render `data-testid` on the Gardens table (container, toolbar, columns) and view page (container, fields, actions), matching the standard access-table and view-page shape.

#### Scenario: Gardens table and view testids are present
- **WHEN** the user navigates to the Gardens access table via the "Gardens" sidebar button
- **THEN** container, table elements, toolbar actions, and columns SHALL be locatable via `getByTestId`
- **WHEN** the user opens a Gardens view page
- **THEN** container, view element, declared fields, and view actions SHALL be locatable via their testids

### Requirement: Flowers access table and view page have data-testid attributes

The system SHALL render `data-testid` on the Flowers table and view page, matching the standard shape.

#### Scenario: Flowers table and view testids are present
- **WHEN** the user navigates to the Flowers access table via its sidebar button
- **THEN** container, table elements, toolbar actions, and columns SHALL be locatable via `getByTestId`
- **WHEN** the user opens a Flowers view page
- **THEN** container, view element, declared fields, and view actions SHALL be locatable via their testids

### Requirement: Page-level operation buttons have data-testid attributes on the access view

The system SHALL render `data-testid` on every page-level operation button declared in the `VisualElementIds` access-view constants, covering all parameter-combination operation shapes.

#### Scenario: Florists page-level operation button testids
- **WHEN** the user is on the Florists access view page
- **THEN** the `createBouquetPlan` (unmapped output), `createBouquet` (entity output), and `decorateGarden` (mapped I/O) operation buttons SHALL each be locatable via their declared testids

#### Scenario: Gardeners page-level operation button testids
- **WHEN** the user is on the Gardeners access view page
- **THEN** the `createGarden` (unmapped input), `mownTheLawn` (entity input), `growFlowers` (mapped input with conditional dialog), and `pickSomeFlowers` (mapped input + entity output) operation buttons SHALL each be locatable via their declared testids

### Requirement: Row-level operation buttons have data-testid attributes in the row dropdown

The system SHALL render `data-testid` on each row-level operation button declared under `rowActions.*.id` in the access-table constants.

#### Scenario: Florists row-level operation testids
- **WHEN** the user opens the row dropdown on a Florists row
- **THEN** `createBouquetPlan`, `createBouquet`, and `decorateGarden` row-operation buttons SHALL each be locatable via their declared testids

#### Scenario: Gardeners row-level operation testids
- **WHEN** the user opens the row dropdown on a Gardeners row
- **THEN** `createGarden`, `mownTheLawn`, `growFlowers`, and `pickSomeFlowers` row-operation buttons SHALL each be locatable via their declared testids

#### Scenario: Flowers row-level operation testids
- **WHEN** the user opens the row dropdown on a Flowers row
- **THEN** each declared row-operation button SHALL be locatable via its testid

### Requirement: Unmapped transient-input operation dialogs have data-testid attributes

The system SHALL render `data-testid` on the container, group, fields, and action buttons of every unmapped transient-input operation dialog opened via its trigger button.

#### Scenario: CreateBouquetPlan input dialog testids (unmapped 0..1 → unmapped 0..1)
- **WHEN** the user clicks the `createBouquetPlan` operation button on the Florists access view page
- **THEN** the input dialog container and form visual element SHALL be visible via `getByTestId`
- **THEN** declared input fields SHALL be locatable via their testids

#### Scenario: CreateGarden input dialog testids (unmapped 0..1 → none)
- **WHEN** the user clicks the `createGarden` operation button on the Gardeners access view page
- **THEN** the input dialog container and form visual element SHALL be visible via `getByTestId`
- **THEN** declared input fields SHALL be locatable via their testids

### Requirement: Mapped-input operation dialogs have data-testid attributes

The system SHALL render `data-testid` on mapped-input operation dialogs for `decorateGarden`, `growFlowers`, and `pickSomeFlowers` when opened via their trigger buttons.

#### Scenario: DecorateGarden mapped I/O dialog testids
- **WHEN** the user clicks the `decorateGarden` operation button
- **THEN** the mapped-input dialog container, form element, declared fields, and any output fields (mapped output 0..1) SHALL be locatable via `getByTestId`

#### Scenario: GrowFlowers mapped-input dialog testids (conditional)
- **WHEN** the user clicks the `growFlowers` operation button
- **THEN** the mapped-input dialog container, form, and declared fields SHALL be locatable via `getByTestId`
- **THEN** on the "condition true" path, the confirmation-dialog and declared confirmation actions SHALL be locatable (or documented as not rendered if MUI-native)
- **THEN** on the "condition false" path, the operation completes without a confirmation dialog

#### Scenario: PickSomeFlowers mapped-input + entity-output dialog testids
- **WHEN** the user clicks the `pickSomeFlowers` operation button
- **THEN** the mapped-input dialog container, form, and declared fields SHALL be locatable via `getByTestId`

### Requirement: Entity-input operation dialogs have data-testid attributes

The system SHALL render `data-testid` on entity-input operation dialogs (selector-style input picking an existing entity).

#### Scenario: MownTheLawn entity-input selector testids
- **WHEN** the user clicks the `mownTheLawn` operation button on the Gardeners access view page
- **THEN** the entity-selector dialog container, table, declared selector-table columns, and confirm action SHALL be locatable via `getByTestId`

### Requirement: Entity-output operations navigate to a view page with data-testid-addressable elements

The system SHALL, after an entity-output operation completes, render a view page whose container, fields, and action buttons are locatable via `getByTestId`.

#### Scenario: CreateBouquet produces a Bouquet view page with testids
- **WHEN** the user completes the `createBouquet` operation
- **THEN** the resulting Bouquet view page container, view element, declared fields, and view actions SHALL be locatable via their testids

#### Scenario: PickSomeFlowers produces a Flower view page with testids
- **WHEN** the user completes the `pickSomeFlowers` operation
- **THEN** the resulting Flower view page container, view element, declared fields, and view actions SHALL be locatable via their testids

### Requirement: Row-level operation dialogs have data-testid attributes

The system SHALL render `data-testid` on operation dialogs opened via row-level triggers, mirroring the page-level operation dialog coverage.

#### Scenario: Row-level Florists operation dialog testids
- **WHEN** the user opens the row dropdown on a Florists row and clicks `createBouquetPlan`, `createBouquet`, or `decorateGarden`
- **THEN** the resulting operation dialog container, form, and declared fields SHALL be locatable via `getByTestId`

#### Scenario: Row-level Gardeners operation dialog testids
- **WHEN** the user opens the row dropdown on a Gardeners row and clicks `createGarden`, `mownTheLawn`, `growFlowers`, or `pickSomeFlowers`
- **THEN** the resulting operation dialog container, form, and declared fields SHALL be locatable via `getByTestId`

### Requirement: Test suite SHALL use getByTestId as the primary selector strategy

The test file SHALL use `getByTestId` for every element selection where the generator emits a `data-testid`. Fallback selectors (e.g., `getByRole`, text selectors) SHALL only be used when no generated testid exists (e.g., MUI-native dialog buttons, Unicode-glyph dropdown triggers), and every such fallback SHALL be documented in the test report's "Not Rendered" section with the missing constant and probable cause.

#### Scenario: All referenced VisualElementIds constants are exercised via getByTestId
- **WHEN** a test references a VisualElementIds constant
- **THEN** the test SHALL use `getByTestId(constant)` to locate the element
- **THEN** the test SHALL NOT use `.first()` / `.nth()` to resolve duplicate-testid ambiguity

### Requirement: Assertions for non-rendered elements are removed and documented

When a `getByTestId` assertion for a declared VisualElementIds constant fails because the DOM element is not rendered, that assertion SHALL be removed from the test and the constant SHALL be recorded in the test report's "Not Rendered" section with the page context and the probable reason.

#### Scenario: Not-rendered constant is logged
- **WHEN** a test assertion fails because the expected element is not rendered
- **THEN** the assertion SHALL be removed from the test file
- **THEN** the "Not Rendered" section of `test-reports/testreport.md` SHALL gain a row with the constant path, the page/context, and the probable cause
- **THEN** the remainder of the test SHALL continue to use testid selectors for elements that do render

### Requirement: Test report is maintained alongside tests

A `test-reports/testreport.md` file SHALL be created and updated in parallel with test implementation, following the structure used by ActionGroupTest, CRUDActionsTest, RelationTest, and DebateTest.

#### Scenario: Test report tracks results and coverage
- **WHEN** tests are implemented and run
- **THEN** the report SHALL include: model/actor/date header, per-run results, test block descriptions, discovered-issues table, element-types-covered list, a 20-iteration stability table, a "Not Rendered" section, and a summary
- **THEN** any discovered generator bugs SHALL be documented with root cause and affected component, without being fixed inside this change
