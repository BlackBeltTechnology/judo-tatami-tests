## ADDED Requirements

### Requirement: Canonical model identity selectors

The Tatami Playwright suite SHALL derive model-driven selectors from the exact UI-model
`sourceId` or `xmi:id` (as exported by the generated `VisualElementIds` catalog), SHALL preserve
that ID without label- or DOM-derived rewriting, and SHALL treat a generated ID as an identity
input rather than a complete selector. All selector strings MUST be constructed by delegating to
the pinned `@judo/test-ids` package; the suite MUST NOT re-implement the `::` joining grammar.

#### Scenario: Generated field identity becomes a canonical selector
- **GIVEN** a generated visual element identity for a field
- **WHEN** a test addresses that field's HTML input
- **THEN** the selector is built by passing the identity to the `@judo/test-ids` field helper
- **AND** the test does not use the field label, icon glyph, CSS class, or nested DOM shape

#### Scenario: Missing contract selector does not fall back
- **WHEN** a canonical model-driven selector matches no element
- **THEN** the test fails on the missing selector
- **AND** no helper falls back to a role, text, CSS, XPath, or legacy raw model-path selector

#### Scenario: Empty model identity rejected
- **GIVEN** an empty or undefined generated model identity
- **WHEN** a selector helper is called with it
- **THEN** the helper throws before constructing or querying a selector

#### Scenario: Wrapper output matches the pinned package
- **WHEN** a wrapper builds a selector for a field, button, table row, or cell
- **THEN** the produced string equals the value the pinned `@judo/test-ids` helper returns for the same model element and inputs
- **AND** the suite does not reimplement `::` joining logic

### Requirement: Unique hierarchical field selectors

Every tested field SHALL expose a unique `field::<model-id>` root, and interactive descendants
SHALL append stable role segments defined by the runtime contract. Specs MUST NOT address field
elements by icon-font glyph labels or by raw colliding model-path testids.

#### Scenario: Primitive field root and input are distinct
- **WHEN** a primitive field is rendered
- **THEN** `field::<model-id>` matches exactly one field root
- **AND** `field::<model-id>::input` matches exactly one interactive input
- **AND** the two selectors identify different DOM elements

#### Scenario: A field rendered in more than one region is located region-scoped
- **GIVEN** the same `field::<model-id>` is legitimately rendered in more than one region on a single page (for example the same field shown in an inline association table cell and in an inline edit form)
- **WHEN** a test addresses that field
- **THEN** it locates `field::<model-id>` scoped under its owning table row, dialog, or form container rather than asserting a single global match
- **AND** a page-global `getByTestId('field::<model-id>')` matching more than one element is not treated as a contract failure when each match is under a distinct owning container

#### Scenario: Relation field descendants are distinct (PDF §2.5)
- **WHEN** a relation-link field renders its frame, autocomplete, inner input, and set button
- **THEN** each level carries a distinct testid: `field::<id>`, `field::<id>::autocomplete`, `field::<id>::input`, `field::<id>::button::set`
- **AND** `getByTestId('field::<id>::button::set')` resolves exactly one element
- **AND** the PDF §2.5 three-way collision is eliminated

#### Scenario: Field button addressed by stable role, not glyph
- **WHEN** a spec triggers a field's set/create/view/delete action
- **THEN** it locates the button via `field::<model-id>::button::<role>`
- **AND** the selector is independent of the button's visible icon glyph or label text

#### Scenario: Relation selector dialog is field-scoped
- **WHEN** a test opens a relation selector dialog
- **THEN** the dialog and its title, filter, grid, confirm, and cancel descendants are addressed via the runtime dialog helpers under the owning field's identity
- **AND** no descendant is addressed by translated label or icon glyph

### Requirement: Canonical transfer identity precedence

Table, row, cell, and option selectors SHALL resolve transfer identity in the exact order
`__signedIdentifier`, `__identifier`, `__tempId`, `id`, then `idx-<index>`, matching the runtime
`resolveTransferId` chain. No caller SHALL use a different order or omit a fallback level.

#### Scenario: Signed identity wins
- **GIVEN** a transfer with both `__signedIdentifier` and `__identifier`
- **WHEN** a row selector is emitted
- **THEN** the row selector contains the `__signedIdentifier` value

#### Scenario: Internal identifier when unsigned
- **GIVEN** a transfer with `__identifier` and no `__signedIdentifier`
- **WHEN** a row selector is emitted
- **THEN** the row selector contains the `__identifier` value

#### Scenario: Unsaved transfer uses temporary identity
- **GIVEN** an unsaved transfer (`__isNew`) with a `__tempId` and no signed or internal identifier
- **WHEN** a row selector is emitted
- **THEN** the row selector contains the complete `__tempId` value
- **AND** the selector does not use a positional or `unknown` identity

#### Scenario: Generic id fallback
- **GIVEN** a transfer with only `id` and none of `__signedIdentifier`, `__identifier`, `__tempId`
- **WHEN** a row selector is emitted
- **THEN** the row selector contains the string form of `id`

#### Scenario: Empty-string identity is a contract failure, not a silent fallthrough
- **GIVEN** a transfer whose highest-precedence identity field is present but an empty string (`__signedIdentifier === ""`), so nullish coalescing does not skip it
- **WHEN** a row selector is emitted
- **THEN** the resulting `table::<id>::row::` segment with an empty transfer token is rejected by the contract smoke suite as a contract failure
- **AND** it is not silently treated as `unknown` or as a valid row identity

#### Scenario: Positional fallback is last and single-render scoped
- **GIVEN** a rendered transfer with none of the four identity fields
- **WHEN** a row selector is emitted at index 3
- **THEN** the row identity is `idx-3`
- **AND** the positional identity is not reused to identify the same entity across sorting, filtering, reload, or mutation

#### Scenario: Resolved transfer identity is opaque
- **GIVEN** a resolved transfer ID containing separator characters such as `::`, `+`, `/`, `=`
- **WHEN** a row or cell selector is built
- **THEN** the ID is used as an exact string
- **AND** the suite never splits or re-parses the resolved transfer ID

#### Scenario: Sanitized attribute value is the exact-string locator
- **GIVEN** a resolved transfer ID that `@judo/test-ids` sanitization (`slugify`/`sanitizeId`) transforms so the emitted `data-testid` no longer equals the raw ID
- **WHEN** a row or cell selector is built
- **THEN** the locator uses the DOM-audit-recorded post-sanitization attribute value, not the raw ID
- **AND** if two distinct raw IDs sanitize to the same token, the resulting duplicate match is reported as a contract failure

### Requirement: Hierarchical table, row, and cell selectors

Table elements SHALL use `table::<model-id>`, rows SHALL append `::row::<resolved-transfer-id>`,
and cells SHALL append `::cell::<column>` to the owning row selector, replacing DOM-structure
locators such as `div[data-field="…"]` and `div[role="row"]`. The `<column>` token SHALL be the
model field name used as an exact string (never split, re-parsed, or empty), matching how
resolved transfer IDs are treated.

#### Scenario: Saved row and cell are uniquely addressable
- **GIVEN** a table identity, a saved transfer identity, and a column name
- **WHEN** the row and cell are rendered
- **THEN** the exact row selector is `table::<table-id>::row::<transfer-id>`
- **AND** the exact cell selector is `table::<table-id>::row::<transfer-id>::cell::<column>`
- **AND** each selector matches exactly one rendered element after virtualization resolves

#### Scenario: Visible unknown row identity is rejected
- **WHEN** a visible row emits `table::<table-id>::row::unknown`
- **THEN** the contract smoke suite fails
- **AND** the failure is reported as a contract violation, not silently skipped

#### Scenario: Duplicate resolved identity is a contract failure
- **GIVEN** two rendered transfers that resolve to the same transfer ID (for example a duplicate `__identifier`, or a real backend `id` literally equal to a positional `idx-<n>`)
- **WHEN** a canonical row selector is queried
- **THEN** the selector matches more than one element and the contract smoke suite fails
- **AND** the collision is reported as a contract violation, not resolved by `nth()` or first-match

#### Scenario: Column token is model-derived
- **GIVEN** a column whose model field is `customerName` but whose header is translated differently
- **WHEN** a cell selector is constructed
- **THEN** the suffix is `::cell::customerName`
- **AND** it does not use the translated header, a visual index, or the current column order

#### Scenario: Duplicate column field name is a contract failure
- **GIVEN** two rendered columns whose model field name is identical
- **WHEN** a `::cell::<column>` selector is queried under one row
- **THEN** the selector matches more than one cell and the contract smoke suite fails
- **AND** the collision is reported as a contract violation, not disambiguated by position

#### Scenario: Row lookup without a known backend ID stays table-scoped
- **WHEN** a behavior test knows a row by canonical cell content but not by transfer ID
- **THEN** it first filters the domain table so the intended row is in the rendered virtualization window
- **AND** it selects canonical row selectors within the known table
- **AND** it does not identify the entity by a global row role or `nth()` position

#### Scenario: Filtered row still off-screen uses bounded vertical scrolling
- **GIVEN** the domain filter has been applied but the intended row remains outside the vertically virtualized window
- **WHEN** the test locates the canonical row selector
- **THEN** it scrolls only the canonical table grid container vertically until the row attaches or a bounded timeout expires
- **AND** a timeout fails the test rather than scrolling indefinitely or falling back to `nth()`

#### Scenario: Empty table is distinguishable from loading
- **GIVEN** the canonical table loading state has completed
- **WHEN** the result set is empty
- **THEN** the table root remains present
- **AND** no `table::<table-id>::row::` descendant is present

#### Scenario: Off-screen column uses bounded scrolling
- **GIVEN** the intended row is rendered but its model-derived column is horizontally virtualized
- **WHEN** the test locates the cell
- **THEN** it scrolls only the canonical table grid container until the column attaches or a bounded timeout expires
- **AND** a timeout fails the test rather than scrolling indefinitely

#### Scenario: Doubly-virtualized cell uses bounded scrolling on both axes
- **GIVEN** the intended row is off-screen vertically and its model-derived column is off-screen horizontally in the same grid
- **WHEN** the test locates the cell
- **THEN** it scrolls only the canonical table grid container on both axes until the cell attaches or a single bounded timeout across both axes expires
- **AND** a timeout fails the test rather than scrolling indefinitely or falling back to `nth()`

### Requirement: Model-driven action and navigation selectors

Tests SHALL address standalone actions, relation actions, and navigation using the runtime's
stable helper grammar instead of translated labels or icon-font text. A `nav` `<model-path>`
token SHALL be non-empty and used as an exact string, and an empty navigation path SHALL be
rejected by the helper before querying.

#### Scenario: Standalone action button
- **GIVEN** a button with a model identity and an action definition type
- **WHEN** a test addresses the button
- **THEN** it uses `button::<button-id>::<normalized-action-type>` built by the runtime helper

#### Scenario: Relation action button
- **GIVEN** a relation field set/unset/create/view/delete action
- **WHEN** a test addresses the action
- **THEN** it uses `field::<field-id>::button::<action>`

#### Scenario: Navigation item
- **GIVEN** a navigation model identity and an optional parent path
- **WHEN** a test navigates to the item
- **THEN** it uses `nav::item::<model-path>`
- **AND** it does not depend on the translated menu label or icon glyph

#### Scenario: Navigation path is opaque and uniquely resolved
- **GIVEN** a `nav::item::<model-path>` whose `<model-path>` is the same model-path shape that caused the PDF §2.5 raw-testid collision
- **WHEN** a navigation selector is built and queried
- **THEN** the `<model-path>` is used as an exact string, never split or re-parsed
- **AND** the selector resolves exactly one navigation item, and a multi-match (including two distinct paths sanitizing to the same token) is reported as a contract failure

#### Scenario: Same nav path mounted by responsive layout is viewport-scoped
- **GIVEN** a responsive layout that mounts the same `nav::item::<model-path>` in both a desktop menu and a mobile drawer at the same time
- **WHEN** a navigation selector is queried
- **THEN** the test scopes the query to the currently visible navigation container (or fixes a viewport so only one is mounted) so exactly one `nav::item::<model-path>` is addressed
- **AND** a duplicate mount across the two responsive containers is not conflated with the PDF §2.5 collision the contract eliminates

### Requirement: Thin locator helpers delegate to the pinned package

The tatami `playwright/helpers` layer SHALL provide helpers for the element classes the migrated
pilot specs actually address (at minimum field, button, relation-action, navigation, table, row,
and cell), and SHALL provide options, tabs, and selector-dialog helpers only when a migrated spec
addresses those classes. Every provided helper SHALL build PDF-grammar selectors by delegating to
`@judo/test-ids`, replacing the DOM-structure-coupled `TableHelper` and glyph-based `getByRole`
helpers. These helpers MUST survive project regeneration.

#### Scenario: Table helper builds canonical selectors
- **WHEN** a spec asks the table helper for a row or cell locator
- **THEN** the helper returns a locator built from `table::<table-id>::row::…[::cell::<column>]`
- **AND** it does not use `div[role="row"]` or `div[data-field="…"]` internally

#### Scenario: Helpers persist across regeneration
- **WHEN** the project is regenerated
- **THEN** the unified helper files remain (protected by `.generator-ignore`)
- **AND** no spec reverts to glyph `getByRole` or raw model-path testids
