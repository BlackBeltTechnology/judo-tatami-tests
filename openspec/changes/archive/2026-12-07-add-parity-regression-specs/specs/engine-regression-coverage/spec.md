# Spec Delta

## Purpose

Guards frontend behaviours that were fixed after a real-project finding with Tatami specs that run
unchanged on both the React template and the JUDO frontend runtime.

## ADDED Requirements

### Requirement: React-first reference

Every regression spec SHALL pass on the React template before it is run on the runtime. A spec that
fails on React SHALL be recorded as a React defect with a paired change in the React template
repository, and SHALL NOT be weakened, skipped or branched by engine.

#### Scenario: React passes first

- **WHEN** a new regression spec is added
- **THEN** its first recorded run is on the React deployment with retries 0, and it passes

#### Scenario: React failure becomes a React defect

- **WHEN** a new regression spec fails on the React deployment
- **THEN** the failure is recorded with the selector, the observed value and a paired React change
- **AND** the spec text is not changed to accept the React result

### Requirement: Relation table on a singleton page loads its rows

A lazy relation table on a page reached through a singleton (upper 1) access SHALL load its rows on
first display, without a manual refresh.

#### Scenario: Rows appear on first open

- **GIVEN** the singleton record has at least one related row
- **WHEN** the user opens the singleton page from the menu
- **THEN** the relation table shows that row without the Refresh button being pressed

### Requirement: Non-updateable view page is read-only

A view page whose class is not updateable SHALL render its stored attribute inputs as read-only or
disabled and SHALL offer no save action.

#### Scenario: Inputs cannot be edited

- **WHEN** the user opens a record of a class without the update behaviour
- **THEN** every stored attribute input on the page is read-only or disabled

### Requirement: Model column width renders

A table column with a modeled numeric width SHALL render without a page error and at that width.

#### Scenario: Page with a modeled width opens

- **WHEN** the user opens a table page that has a column with a modeled width
- **THEN** the page renders its rows and the browser reports no page error

### Requirement: Values are shown by their label

An enumeration value, a nullable boolean value and a single relation link SHALL show the same text on
both engines: the enumeration member's label, the boolean's label, and the link's first display part,
never a raw member name, `true`/`false` literal or concatenated expression.

#### Scenario: Enumeration value in a form and in a table cell

- **WHEN** a record with an enumeration value is shown in a form and in a table
- **THEN** both show the same text on both engines

#### Scenario: Nullable boolean combo

- **WHEN** a nullable boolean field is shown with value false
- **THEN** it shows the same label on both engines, not the literal `false`

#### Scenario: Single relation link

- **WHEN** a single relation link has a value
- **THEN** its input shows the same text on both engines

### Requirement: Row action labels are not truncated

Inline row action buttons SHALL show their full label.

#### Scenario: Row action fits its column

- **WHEN** a table with inline row actions is displayed at 1920x1080
- **THEN** every inline row action button's label is fully visible (its content width does not exceed its box)

### Requirement: Locale-formatted dates

Date and timestamp values SHALL be displayed in the same format on both engines for the same locale.

#### Scenario: Date in a table cell and a form

- **WHEN** a record with a date and a timestamp value is shown in a table and in a form
- **THEN** the displayed text is identical on both engines

### Requirement: Pagination text

The table pagination text SHALL be identical on both engines.

#### Scenario: Paged table footer

- **WHEN** a table has more rows than one page
- **THEN** the footer's displayed-rows text and page-size label are identical on both engines

### Requirement: Binary field renders as a file input

An attribute of a binary type SHALL render as a file field with the same test ids on both engines.

#### Scenario: Binary attribute in a form

- **WHEN** a form with a binary attribute is opened
- **THEN** the field exposes the same file-field test ids on both engines

### Requirement: Principal-hidden menu items

A menu item whose `hiddenBy` names a principal attribute SHALL be absent from the navigation while
that attribute is true, and present while it is false.

#### Scenario: Hidden item

- **GIVEN** the signed-in actor's principal attribute is true
- **WHEN** the application shell is displayed
- **THEN** the menu item has no navigation entry

#### Scenario: Visible item

- **GIVEN** the principal attribute is false
- **WHEN** the application shell is displayed
- **THEN** the menu item has a navigation entry

### Requirement: Labels instead of model names

A tab and an operation button whose label differs from their model name SHALL show the label on both
engines.

#### Scenario: Tab and operation button text

- **WHEN** a page with such a tab and operation button is opened
- **THEN** the tab and the button show their label, not their model name

### Requirement: Isolated regression model

Constructs that no existing model contains SHALL live in a separate test model so that existing
models, their generated test ids and their migrated specs do not change.

#### Scenario: Existing suites unchanged

- **WHEN** the new model and specs are added
- **THEN** `git diff` shows no change to existing `.model` files or existing spec files
- **AND** the existing five Playwright suites keep their previous pass counts on both engines
