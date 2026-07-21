## ADDED Requirements

### Requirement: Sidebar drawer navigation SHALL be located via the Sidebar.navItems catalogue

Hand-authored Playwright spec files SHALL locate sidebar drawer navigation buttons via `page.getByTestId(Sidebar.navItems.<key>.id)`, sourcing `<key>` from the actor's `helpers/visualElementIds/VisualElementIds.ts` top-level `Sidebar` export. Label-based locators of the form `getByRole('button', { name: '<icon> <EntityName>' })` SHALL NOT be used for drawer navigation when the corresponding `Sidebar.navItems` entry exists.

When multiple `Sidebar.navItems.<key>` entries share the same entity-name suffix (e.g. ActionGroupTest god's `accessTablePage`, `accessTablePage2`, …, `accessTablePage10`), the conversion SHALL resolve the correct key by reading each entry's `label` field, NOT by guessing from key name alone.

#### Scenario: A drawer item navigates to an entity page via testid
- **WHEN** a spec needs to click the sidebar drawer item that opens an entity table page
- **AND** `Sidebar.navItems` in the actor's `VisualElementIds.ts` has exactly one entry whose `label` matches the visible drawer text
- **THEN** the spec SHALL use `page.getByTestId(Sidebar.navItems.<key>.id)`
- **AND** SHALL NOT use `page.getByRole('button', { name: '<icon> <EntityName>' })`

#### Scenario: A drawer entity has multiple disambiguated catalogue entries
- **WHEN** the catalogue contains `Sidebar.navItems.accessTablePage`, `Sidebar.navItems.accessTablePage2`, …, `Sidebar.navItems.accessTablePage10`
- **AND** the spec needs the drawer item labelled `"Matters"`
- **THEN** the conversion SHALL read each candidate entry's `.label` field
- **AND** SHALL select the key whose `.label` equals `"Matters"`
- **AND** SHALL NOT pick by numeric-suffix ordering or insertion order

#### Scenario: A drawer item has no Sidebar.navItems entry
- **WHEN** the catalogue does not enumerate the drawer entity at all
- **THEN** the spec's locator stays label-based
- **AND** a `missing-catalog-entry` finding SHALL be raised per the existing contract
- **AND** the locator SHALL be annotated `// F1` inline

### Requirement: Actor-menu static operations SHALL be located via the ActorMenu.operations catalogue

Hand-authored Playwright spec files SHALL locate static operation buttons on actor menus and dashboards via `page.getByTestId(ActorMenu.operations.<key>.id)`, sourcing `<key>` from the actor's `helpers/visualElementIds/VisualElementIds.ts` top-level `ActorMenu` export. Label-based locators of the form `getByRole('button', { name: '<icon> <opName>' })` SHALL NOT be used for actor-menu operations when the corresponding `ActorMenu.operations` entry exists.

#### Scenario: An actor-menu operation button is clicked via testid
- **WHEN** a spec needs to invoke a static actor-level operation (e.g. `"Create random gardener"`, `"Hate God"`)
- **AND** `ActorMenu.operations` in the actor's `VisualElementIds.ts` has exactly one entry whose `label` matches the rendered button text (post-icon-strip)
- **THEN** the spec SHALL use `page.getByTestId(ActorMenu.operations.<key>.id)`
- **AND** SHALL NOT use `page.getByRole('button', { name: '<icon> <opName>' })`

#### Scenario: An actor-menu operation has no ActorMenu.operations entry
- **WHEN** the catalogue does not enumerate the operation
- **THEN** the spec's locator stays label-based with `// F5` annotation
- **AND** a `missing-catalog-entry` finding SHALL be raised per the existing contract

### Requirement: DataGrid row-select and select-all checkboxes SHALL be located via the table's selectActions catalogue

Hand-authored Playwright spec files SHALL locate DataGrid row-select and header select-all checkboxes via the per-Table `selectActions` leaves emitted unconditionally by the catalogue:

- **Header select-all**: `page.getByTestId(<Table>.selectActions.selectAll.id)`.
- **Per-row select**: a composed testid using the prefix and the row's stable identifier:
  `` page.getByTestId(`${<Table>.selectActions.selectRow.idPrefix}${rowIdentifier}`) ``
  where `rowIdentifier` SHALL be a stable per-row data key (e.g. the row's `__identifier`), NOT a MUI row-index, NOT a DOM child position.

Label-based locators of the form `getByLabel('Select row')` and `getByRole('checkbox', { name: 'Select row'|'Select all rows' })` SHALL NOT be used when the corresponding `selectActions` leaves are emitted.

#### Scenario: The header select-all checkbox is clicked via testid
- **WHEN** a spec needs to toggle all-rows selection on a table
- **AND** the actor's `VisualElementIds.ts` exposes `<Table>.selectActions.selectAll.id`
- **THEN** the spec SHALL use `page.getByTestId(<Table>.selectActions.selectAll.id)`
- **AND** SHALL NOT use `page.getByRole('checkbox', { name: 'Select all rows' })`

#### Scenario: A per-row checkbox is clicked via composed testid
- **WHEN** a spec needs to select a specific row
- **AND** the row's stable identifier is captured in the spec's local state
- **THEN** the spec SHALL compose
  `` page.getByTestId(`${<Table>.selectActions.selectRow.idPrefix}${rowIdentifier}`) ``
- **AND** SHALL NOT use `page.getByLabel('Select row')`

#### Scenario: The row identifier is not yet captured in the spec
- **WHEN** a spec previously located rows by MUI row-index or label and has no `rowIdentifier` in scope
- **THEN** the spec SHALL be minimally refactored to capture the identifier from `prepareTest` (or equivalent) before the click
- **OR** as a last resort SHALL use `page.locator('[data-testid^="<idPrefix>"]')` with `.first()` / `.nth(n)` discipline
- **AND** the chosen approach SHALL be the same across all row-select sites in that spec

### Requirement: TabularReferenceField inline action icons SHALL be located via the table's fieldActions catalogue

Hand-authored Playwright spec files SHALL locate inline action icon buttons inside `TabularReferenceField*` containers via the per-Table `fieldActions` leaves:

- **Inline create**: `<Table>.fieldActions.inlineCreate.id`.
- **Open selector**: `<Table>.fieldActions.openSelector.id`.
- **Clear all**: `<Table>.fieldActions.clearAll.id`.

Label-based locators of the form `<fieldTestId>.getByRole('button', { name: '<glyph>' })` (where `<glyph>` is `'󱪪'` / `'󰈈'` / `'󰌷'` / `'󰠷'`) SHALL NOT be used when the corresponding `fieldActions` leaf resolves at runtime.

The `fieldActions` block is emitted on EVERY Table catalogue node per the unconditional-emission policy. A `getByTestId(...)` call on a non-relation-field Table will fail-fast with zero matches — this SHALL be classified as a `missing-dom-testid` finding (same semantics as a typo'd testid), NOT as a conversion bug.

#### Scenario: An inline-create icon on a relation field is clicked via testid
- **WHEN** a spec needs to click the `'󱪪'` inline-create button inside a `TabularReferenceFieldRelationDefinedLink` container
- **AND** the owning Table's `fieldActions.inlineCreate.id` resolves to exactly one DOM element
- **THEN** the spec SHALL use `page.getByTestId(<Table>.fieldActions.inlineCreate.id)`
- **AND** SHALL NOT use `<fieldTestId>.getByRole('button', { name: '󱪪' })`

#### Scenario: A fieldActions testid on a non-relation Table resolves to zero elements
- **WHEN** a spec converts a `'󱪪'`/`'󰌷'`/`'󰠷'` click on a Table whose owning field is not a TabularReferenceField
- **AND** the converted `getByTestId(<Table>.fieldActions.{…}.id)` fails Pass 3 with "locator resolved to 0 elements"
- **THEN** the failure SHALL be recorded as a `missing-dom-testid` finding
- **AND** the spec's `getByTestId(...)` call SHALL remain in place pending operator triage
- **AND** the failure SHALL NOT be reverted as a conversion error

### Requirement: Filter dialog opener chrome SHALL be located via the filter's addNewFilter catalogue leaf

Hand-authored Playwright spec files SHALL locate the `"Add new filter"` opener button via `page.getByTestId(<Filter>.addNewFilter)`, sourcing the leaf from the per-filter catalogue node under the owning Table.

Label-based locators of the form `getByRole('button', { name: 'Add new filter' })` SHALL NOT be used when the corresponding `<Filter>.addNewFilter` leaf is emitted.

#### Scenario: The Add-new-filter button is clicked via testid
- **WHEN** a spec needs to open a column filter dialog
- **AND** the column's filter node exposes `addNewFilter` in the catalogue
- **THEN** the spec SHALL use `page.getByTestId(<Filter>.addNewFilter)`
- **AND** SHALL NOT use `page.getByRole('button', { name: 'Add new filter' })`

### Requirement: Filter operator options SHALL be located via the PlatformTestIds.filterDialog.operators namespace

Hand-authored Playwright spec files SHALL locate filter operator `MenuItem` options via `page.getByTestId(PlatformTestIds.filterDialog.operators.<opKey>.id)`, sourcing `<opKey>` from the global `PlatformTestIds.filterDialog.operators` namespace exported from `VisualElementIds.ts`.

The namespace contains both `equal`/`notEqual` (for numeric/string columns) AND `equals`/`notEquals` (for boolean/enumeration columns), with distinct DOM testid values (`filter-operator-equal` vs `filter-operator-equals`). The conversion SHALL select the `<opKey>` based on the owning column's value type:

- Numeric / String columns ⇒ `equal`, `notEqual`, `lessThan`, `lessOrEqual`, `greaterThan`, `greaterOrEqual`, `like`, `isEmpty`, `isNotEmpty`.
- Boolean / Enumeration columns ⇒ `equals`, `notEquals`, `isEmpty`, `isNotEmpty`.

Label-based locators of the form `getByRole('option', { name: 'Not equals'|'Less than'|… })` SHALL NOT be used when the corresponding operator key exists in the namespace.

#### Scenario: A "Not equals" operator on a numeric column is picked via testid
- **WHEN** a spec needs to pick the `"Not equal"` operator in a filter dialog for a numeric column
- **THEN** the spec SHALL use `page.getByTestId(PlatformTestIds.filterDialog.operators.notEqual.id)`
- **AND** SHALL NOT use `page.getByRole('option', { name: 'Not equal' })`

#### Scenario: An "Equals" operator on a boolean column is picked via testid
- **WHEN** a spec needs to pick the `"Equals"` operator in a filter dialog for a boolean or enumeration column
- **THEN** the spec SHALL use `page.getByTestId(PlatformTestIds.filterDialog.operators.equals.id)` (NOT `.operators.equal.id`)
- **AND** SHALL NOT use `page.getByRole('option', { name: 'Equals' })`

#### Scenario: Operator key resolution by column type is ambiguous
- **WHEN** the spec is converting a filter-operator pick and the column's value type is not apparent from spec context
- **THEN** the conversion SHALL inspect the column's catalogue entry (`<Table>.columns.<col>.id` and surrounding form-field type) to determine numeric/string vs boolean/enum
- **AND** SHALL fall back to leaving the label-based locator in place with a `// F15-ambiguous` annotation only when the column type cannot be determined statically

### Requirement: MUI DataGrid inline-edit row controls SHALL be located via the table's editActions catalogue

Hand-authored Playwright spec files SHALL locate the inline-edit row controls (commit / start-edit / cancel) via the per-Table `editActions` leaves:

- **Save / commit**: `<Table>.editActions.save.id`.
- **Edit / start-edit**: `<Table>.editActions.edit.id`.
- **Cancel / undo**: `<Table>.editActions.cancel.id`.

Label-based locators of the form `<rowLocator>.getByLabel('Save'|'Edit'|'Undo / Cancel')` SHALL NOT be used when the corresponding `editActions` leaf is emitted. These controls are custom `TableRowAction` entries (not MUI built-ins), so DOM testid emission is reliable across React template versions.

#### Scenario: An inline-edit Save click is converted to editActions.save
- **WHEN** a spec calls `<rowLocator>.getByLabel('Save')` inside a `manyAggregation*` inline-edit flow
- **THEN** the spec SHALL use `page.getByTestId(<Table>.editActions.save.id)`
- **AND** SHALL NOT use `<rowLocator>.getByLabel('Save')`

#### Scenario: An inline-edit Undo/Cancel click is converted to editActions.cancel
- **WHEN** a spec calls `page.getByLabel('Undo / Cancel')` to abandon an inline-edit
- **THEN** the spec SHALL use `page.getByTestId(<Table>.editActions.cancel.id)`
- **AND** SHALL NOT use `page.getByLabel('Undo / Cancel')`

### Requirement: F10 Create-button reversions SHALL be re-converted to toolbarActions.create

Hand-authored Playwright spec files that previously reverted `<Table>.toolbarActions.create.id` calls to `getByRole('button', { name: '<glyph> Create' })` because the DOM rendered the create button twice in Add-selector overlays SHALL re-substitute back to the testid form. The duplicate is removed in the Wave 1 react-template tag; strict-mode no longer trips.

The conversion SHALL verify that the targeted Create button still emits its `data-testid` after the JNG-6393 react-template commit (which removed `data-testid` from some Stack/Grid wrappers) — only the toolbar Create itself is in scope here.

#### Scenario: An F10-reverted Create call is re-converted
- **WHEN** a spec has a `getByRole('button', { name: '<glyph> Create' })` call previously annotated `// F10`
- **AND** the Wave 1 react-template tag is pinned in `pom.xml`
- **AND** the regenerated frontend renders the toolbar Create button exactly once on the page
- **THEN** the spec SHALL use `page.getByTestId(<Table>.toolbarActions.create.id)`
- **AND** SHALL NOT keep the label-based call
- **AND** the `// F10` annotation SHALL be removed

#### Scenario: A re-converted F10 site still resolves to multiple elements
- **WHEN** the re-converted `getByTestId(<Table>.toolbarActions.create.id)` still fails Pass 3 with "strict mode violation: locator resolved to N elements"
- **THEN** the failure SHALL be recorded as a `duplicate-dom-testid` finding (Wave 1 fix incomplete)
- **AND** the spec's `getByTestId(...)` call SHALL remain in place pending operator triage

### Requirement: Delete-confirm and row-delete-confirm dialogs SHALL be located via the PlatformTestIds.confirmDialog namespace

Hand-authored Playwright spec files SHALL locate the confirm/cancel buttons of platform delete-confirmation dialogs via the global `PlatformTestIds.confirmDialog` namespace exposed by Wave 1:

- **Page-level delete confirm**: `PlatformTestIds.confirmDialog.deleteAction.confirm.id` (= `"delete-action-action-confirm"`).
- **Page-level delete cancel**: `PlatformTestIds.confirmDialog.deleteAction.cancel.id`.
- **Row-level delete confirm**: `PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id` (= `"row-delete-action-action-confirm"`).
- **Row-level delete cancel**: `PlatformTestIds.confirmDialog.rowDeleteAction.cancel.id`.

Label-based locators of the form `getByRole('button', { name: 'Yes' })` / `getByRole('button', { name: 'No' })` clicking a delete-confirm dialog button SHALL NOT be used when these catalogue entries resolve at runtime.

The correct namespace key (`deleteAction` vs `rowDeleteAction`) depends on the originating click: a `getByTestId(<View>.actions.delete.id)` click that opens a page-level confirm uses `deleteAction`; a `getByTestId(<Table>.rowActions.delete.id)` click that opens a row-level confirm uses `rowDeleteAction`.

#### Scenario: A page-level delete is confirmed via testid
- **WHEN** a spec clicks `<View>.actions.delete.id` and a confirm dialog appears
- **THEN** the confirm click SHALL use `page.getByTestId(PlatformTestIds.confirmDialog.deleteAction.confirm.id)`
- **AND** SHALL NOT use `page.getByRole('button', { name: 'Yes' })`

#### Scenario: A row-level delete is confirmed via testid
- **WHEN** a spec clicks `<Table>.rowActions.delete.id` (or a row-kebab delete menuitem) and a confirm dialog appears
- **THEN** the confirm click SHALL use `page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id)`
- **AND** SHALL NOT use `page.getByRole('button', { name: 'Yes' })`

### Requirement: Tab-bar group tabs SHALL be located via the view's tabBar catalogue (F4 reconversion)

Hand-authored Playwright spec files SHALL locate tab-bar group tabs via `page.getByTestId(<view>.tabBar.<group>.tab.id)`, sourcing the leaf from the catalogue's `tabBar` block. Wave 1 corrected the catalogue suffix that previously mismatched the DOM (`GroupVisualElement-tab` vs `GroupTab-tab`); the catalogue and DOM are now aligned.

Label-based locators of the form `getByRole('tab', { name: '<groupLabel>' })` or `getByRole('button', { name: '<groupLabel>' })` clicking a tab in the bar SHALL NOT be used when the corresponding `tabBar.<group>.tab` leaf is emitted.

Spec sites previously reverted from `<view>.tabBar.<group>.tab.id` to a label-based call with `// F4` annotation SHALL be re-converted back to the testid form. The `// F4` annotation SHALL be removed.

#### Scenario: A previously F4-reverted tab click is re-converted
- **WHEN** a spec has a `getByRole('tab', { name: '<label>' })` call previously annotated `// F4`
- **AND** the Wave 1 e2e-template tag is pinned in `pom.xml`
- **THEN** the spec SHALL use `page.getByTestId(<view>.tabBar.<group>.tab.id)`
- **AND** the `// F4` annotation SHALL be removed

### Requirement: Bulk-operation Execute and dialog chrome SHALL be located via the PlatformTestIds.bulkOpDialog namespace

Hand-authored Playwright spec files SHALL locate the bulk-operation confirmation dialog's Execute button and chrome via the global `PlatformTestIds.bulkOpDialog` namespace exposed by Wave 1:

- **Execute**: `PlatformTestIds.bulkOpDialog.execute.id` (= `"use-crud-dialog-execute"`).
- **Close (footer)**: `PlatformTestIds.bulkOpDialog.close.id`.
- **Close (top-right X)**: `PlatformTestIds.bulkOpDialog.closeTop.id`.

Label-based locators of the form `getByRole('button', { name: '󰀊 Execute Operation(s)' })` / `getByRole('button', { name: '󰀊 Execute Operation(s)' })` clicking the bulk-op confirm button SHALL NOT be used when these catalogue entries resolve at runtime.

This closes the F8 finding from the parent canonize pass.

#### Scenario: A bulk-op Execute click is converted to bulkOpDialog.execute
- **WHEN** a spec has a `getByRole('button', { name: /Execute Operation/ })` call previously annotated `// F8`
- **THEN** the spec SHALL use `page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id)`
- **AND** the `// F8` annotation SHALL be removed

### Requirement: Spec-side workaround for the JNG-6391 DebouncedTextField commit race (F16)

Hand-authored Playwright spec files that fill a primitive text input field (`StringTypeTextInput`, `StringTypeTextArea`, `NumericTypeVisualInput`, `MeasuredTypeInput`) via `.fill(value)` and subsequently click a form-submit button (whether located by testid or by label) within the same test SHALL insert `await page.waitForTimeout(800)` immediately after each such `.fill(...)` call. The wait allows the React DebouncedTextField's debounce timer to commit the filled value to component state before the submit click reads form state.

This is a workaround for **F16** (JNG-6391 DebouncedTextField commit race), a confirmed upstream regression in `judo-ui-react-template` at the Wave 1+2 tag `253c400b`. The 800ms threshold was established empirically against DebateTest's create flow (probe10) and reliably exceeds the observed debounce commit window across single- and multi-field forms.

When the upstream fix lands (a future `judo-ui-react-template` tag bump), these inserted waits SHALL be removed via a follow-up cleanup pass (mechanical: delete every `await page.waitForTimeout(800);` line that immediately follows a `.fill(...);` line). This removal is tracked as a follow-up OpenSpec change, not as part of this back-pass.

#### Scenario: A fill followed by a form submit gains an 800ms wait
- **WHEN** a spec calls `.fill(value)` on a primitive text input testid'd via `<form>.<field>.id.locator('input')`
- **AND** a form-submit button (Create, Save, Submit, Ok) is subsequently clicked in the same test
- **THEN** `await page.waitForTimeout(800);` SHALL appear on the line immediately following the `.fill(...);` line
- **AND** the wait SHALL NOT be removed even if it appears redundant

#### Scenario: A fill that is NOT followed by a submit may omit the wait
- **WHEN** a `.fill(value)` call is used purely for re-typing or state setup
- **AND** no form submit follows within the same test path
- **THEN** the wait MAY be omitted
- **AND** spec authors who want to be conservative MAY still add it

#### Scenario: A workaround wait is rendered redundant by a subsequent waitForResponse
- **WHEN** a `.fill(...)` is immediately followed by `await page.waitForResponse(/.*~validate$/, ...)` that reliably waits ?2s
- **THEN** the 800ms `waitForTimeout` MAY be omitted (the longer wait already covers the debounce window)
- **AND** if the `~validate` call does NOT actually fire (some forms suppress validate), the `waitForTimeout(800)` SHALL be retained as a belt-and-braces commit window

### Requirement: Conversion SHALL be scoped to the enumerated finding patterns only

The back-pass SHALL substitute ONLY the label patterns enumerated in the requirements above (F1, F3, F5, F6, F9, F10, F11, F15). Label-based locators outside this enumerated set SHALL NOT be opportunistically converted, regardless of whether a catalogue entry exists for them.

The following classes of label-based locators SHALL remain unchanged by this back-pass:

- Sites previously triaged as permanent-exempt by the parent canonization change (`keycloak-login`, `mui-menu-option`, `content-assertion`, `mui-icon-caret`, `ambiguous`).
- Sites previously annotated `// F7`, `// F13`, or `// F14` — these are out of scope for Wave 1+2 and tracked separately.
- Sites in helper files (`helpers/utils.ts`, `helpers/testIdHelpers.ts`, `helpers/visualElementIds/VisualElementIds.ts`, `helpers/ApiHelper.ts`, `helpers/TableHelper.ts`) — generator-owned, regenerated on every build.
- Sites in `DataTestIdValidation.spec.ts` in any actor — generator-owned, canonical.

#### Scenario: A non-enumerated label-based locator is encountered during a back-pass spec edit
- **WHEN** a spec has label-based locators outside the F1/F3/F5/F6/F9/F10/F11/F15 enumeration
- **AND** the converting agent is editing that spec for one of the in-scope findings
- **THEN** the non-enumerated locators SHALL remain unchanged
- **AND** SHALL NOT be substituted even if a catalogue entry would resolve

#### Scenario: A converting agent identifies a new finding outside the enumeration
- **WHEN** the agent observes a label-based locator pattern that could be catalogued (new Wave 3 candidate)
- **THEN** the observation SHALL be noted in the parent canonization report's §8 hand-off section
- **AND** SHALL NOT be acted on within this back-pass
