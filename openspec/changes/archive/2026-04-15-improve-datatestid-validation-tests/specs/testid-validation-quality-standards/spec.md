## ADDED Requirements

### Requirement: Validation specs SHALL NOT use MUI auto-generated CSS class selectors

Every `DataTestIdValidation.spec.ts` SHALL NOT use `locator()` arguments that rely on MUI auto-generated CSS classes — including but not limited to `.MuiDataGrid-*`, `.MuiButton-*`, `.MuiInputBase-*`, `.MuiDialog-*`, and any `.css-<hash>-*` emotion-generated class. These classes change between MUI versions and break tests at upgrade time. Selectors MUST instead use `getByTestId`, `getByRole`, `getByLabel`, or `getByText` in that order of preference, matching the locator hierarchy in `memory/reference_playwright_mui_guide.md`.

#### Scenario: ActionGroupTest horizontal-scroll acquires the DataGrid scroller without an MUI class

- **WHEN** `DataTestIdValidation.spec.ts` needs to scroll the Galaxy table horizontally to reveal off-screen columns
- **THEN** the scrollable container SHALL be acquired via a role-based or testid-anchored locator (e.g., `page.getByTestId(ViewGalaxyTable.table.table._id).getByRole('grid')` plus a structural descendant query)
- **AND** the spec SHALL NOT contain `locator('.MuiDataGrid-virtualScroller')` or any sibling `.Mui*-*` / `.css-*` selector

#### Scenario: A fallback to a CSS class selector MUST be documented

- **WHEN** no role-based or testid-based locator works and a CSS class selector is the only remaining option
- **THEN** the spec SHALL include an inline comment above the selector explaining why no role/testid alternative exists
- **AND** the testreport's *Fallback Selectors* section SHALL list the selector, its location, and the reason — mirroring the format used by OperationParametersTest's testreport

### Requirement: Validation specs SHALL NOT use `.nth()` or `.first()` as duplicate-testid workarounds

Every `DataTestIdValidation.spec.ts` SHALL NOT use `.first()`, `.nth()`, or `.last()` to disambiguate between multiple DOM nodes that share the same `data-testid`. If the generator emits duplicate testids, the generator SHALL be fixed; the test SHALL NOT paper over the duplicate. This reaffirms `memory/feedback_no_first_workaround.md`.

#### Scenario: ActionGroupTest row selection uses content-filtered locators, not row-by-index

- **WHEN** a test needs to select a specific row in a non-virtualized table (e.g., the Stars embedded table) to check its checkbox or click a row-level action
- **THEN** the row SHALL be located by content via `getByRole('row', { name: <test-scoped identifier> })` or by a row-level testid if the generator emits one
- **AND** the spec SHALL NOT contain `getByRole('row').nth(N)` or `.first()` for row identification

#### Scenario: Virtualized-list `.nth()` usage is permitted only when accompanied by the state-tracking scroll pattern

- **WHEN** a test must traverse a virtualized list where only a subset of rows is in the DOM at any time
- **THEN** `.nth()` MAY be used, but only within the state-tracking scroll loop pattern from `memory/reference_playwright_mui_guide.md` §4.2 (`Set<string>` of unique IDs, scroll by `evaluate`, wait via `waitForResponse`)
- **AND** an inline comment SHALL note the virtualized-list justification

### Requirement: Structural `.first()` usage on MUI components SHALL be annotated with a justification comment

Every `DataTestIdValidation.spec.ts` that uses `.first()` (or equivalent) to disambiguate between structurally-duplicated DOM nodes produced by an MUI component — e.g., the hidden shadow `<textarea>` emitted by `<TextField multiline>` alongside the user-facing one — SHALL include an inline comment immediately above the usage that names the MUI component and the reason for the duplication. The standardized comment text `// MUI <ComponentName> emits <N> nodes; .first() selects the user-facing one.` SHALL be used so `grep` finds all such occurrences.

#### Scenario: DebateTest multiline-textarea `.first()` is annotated

- **WHEN** `DataTestIdValidation.spec.ts` fills a description field rendered as an MUI `<TextField multiline>`
- **THEN** the `locator('textarea').first()` call SHALL be preceded by the standardized comment identifying the MUI multiline TextField as the source of the duplicate textareas

#### Scenario: An attribute-based alternative is preferred when reliable

- **WHEN** the MUI duplicate nodes are distinguishable by a stable attribute (e.g., `aria-hidden="true"` on the shadow textarea)
- **THEN** the spec SHOULD prefer an attribute-based locator (e.g., `locator('textarea:not([aria-hidden="true"])')`) over `.first()` and SHOULD omit the justification comment since the intent is now self-evident from the selector

### Requirement: Testreport *Not Rendered* sections SHALL label each row with one of five fixed root-cause categories

Every `test-reports/testreport.md` accompanying a `DataTestIdValidation.spec.ts` SHALL categorize each *Not Rendered* entry with exactly one of the following labels:

- `AGGREGATION` — suppression by the generator rule documented in `memory/project_aggregation_no_testid.md`
- `createable=false` — Actor-level `<accesses>` declares `createable="false"`, suppressing the Create toolbar button
- `feature-gap` — the generator does not emit the element type at all (e.g., `TransferObjectTableExportButton` has no corresponding emission)
- `unreachable-via-sidebar` — the `VisualElementIds` constant exists but no navigation path from the Actor sidebar reaches the page
- `conditional` — the element renders only under specific runtime conditions (e.g., `actions.update.id` when the view is mutable) and is out of scope for this run

New categories MAY NOT be introduced in-place; adding a category requires a new change modifying this spec.

#### Scenario: ActionGroupTest testreport labels each Not Rendered row

- **WHEN** the ActionGroupTest testreport lists an element (e.g., `TabularReferenceTableRefreshButton`, `Galaxy access table export button`) in the *Not Rendered* section
- **THEN** each row SHALL carry one of the five labels above
- **AND** the chosen label SHALL correspond to the documented cause (e.g., the Stars embedded-table refresh button carries `feature-gap`, not `conditional`)

#### Scenario: CRUDActionsTest, RelationTest, DebateTest testreports each gain the label column

- **WHEN** any of the four testreports currently missing root-cause labels is updated under this change
- **THEN** every *Not Rendered* row SHALL carry one of the five labels
- **AND** rows whose root cause is unclear SHALL be flagged in the testreport with an explicit `TBD — needs generator-team confirmation` marker rather than guessed

### Requirement: Testreports SHALL include the aggregation boilerplate when the model contains `relationKind="AGGREGATION"` targets

Every `test-reports/testreport.md` whose accompanying model's `.model` file contains at least one `relationKind="AGGREGATION"` SHALL begin its *Not Rendered* section with a boilerplate paragraph that:

1. Names the aggregation rule as intentional generator behavior (not a bug).
2. References `memory/project_aggregation_no_testid.md`.
3. Enumerates the aggregated entity names found in the model file.
4. Explains that `VisualElementIds` constants exist for these entities but their `*Form`/`*Table`/`*View` testids are suppressed on access pages.

The boilerplate text SHALL be based on the paragraph at the top of OperationParametersTest's testreport *Not Rendered* section, adapted per model.

#### Scenario: ActionGroupTest testreport gains the aggregation boilerplate

- **WHEN** ActionGroupTest's `.model` is scanned and found to contain 19 `relationKind="AGGREGATION"` relations
- **THEN** the testreport's *Not Rendered* section SHALL begin with the aggregation boilerplate listing the aggregated entities by name
- **AND** each aggregated entity whose `*Form`/`*Table`/`*View` is not asserted in the spec SHALL appear as a *Not Rendered* row with the `AGGREGATION` label

#### Scenario: A model with zero aggregation relations is exempt

- **WHEN** a future model's `.model` contains no `relationKind="AGGREGATION"` relations
- **THEN** the testreport MAY omit the aggregation boilerplate
- **AND** the testreport SHALL state "No aggregation-suppressed entities in this model" in place of the boilerplate, so readers know the check was performed

### Requirement: Aggregated entities SHALL be audited against the spec and accounted for in the testreport

For every entity `E` that appears as the target of `relationKind="AGGREGATION"` in `<Model>.model`, the corresponding `DataTestIdValidation.spec.ts` + `testreport.md` SHALL satisfy at least one of:

1. The spec contains at least one `getByTestId(E*Form._id)`, `getByTestId(E*Table._id)`, or `getByTestId(E*View._id)` assertion reachable via a navigation path from the Actor sidebar (typically through an `Info*` transfer-object variant).
2. The testreport's *Not Rendered* section lists `E*Form` / `E*Table` / `E*View` with the `AGGREGATION` label.

An entity satisfying neither condition is a silent coverage gap and SHALL be resolved by adding either the assertion or the *Not Rendered* row.

#### Scenario: RelationTest audit surfaces a silent aggregation gap

- **WHEN** the RelationTest model lists 13 `relationKind="AGGREGATION"` targets and the spec asserts on 10 of them
- **THEN** the remaining 3 entities SHALL each be added to the testreport's *Not Rendered* section with the `AGGREGATION` label
- **AND** the testreport SHALL explicitly state the count of audited aggregation targets ("13 aggregation targets audited: 10 asserted via Info variants, 3 listed below")

### Requirement: Stability bar SHALL be preserved for specs modified under this quality-standards change

Any `DataTestIdValidation.spec.ts` modified to conform to this spec SHALL pass a 20× stability run with 0 failures and 0 flakes using the command `for i in $(seq 1 20); do npx playwright test tests/DataTestIdValidation.spec.ts --retries=0 --reporter=list; done`. The testreport's stability table SHALL be updated with the new per-iteration timings. Specs whose only changes are comments (e.g., the standardized `.first()` justification) SHALL still be re-run to confirm comment edits did not accidentally disturb the test body.

#### Scenario: ActionGroupTest locator edits pass 20× stability

- **WHEN** ActionGroupTest's `DataTestIdValidation.spec.ts` is edited to remove `.MuiDataGrid-virtualScroller` and `.nth()` row-by-index usages
- **THEN** a 20× stability run SHALL report 28/28 tests passing in each iteration, 0 failures, 0 flakes
- **AND** the testreport's stability table SHALL be updated with the new iteration timings

#### Scenario: DebateTest comment-only edits pass 20× stability

- **WHEN** DebateTest's `DataTestIdValidation.spec.ts` is edited to add the standardized `.first()` justification comments
- **THEN** a 20× stability run SHALL report 16/16 tests passing in each iteration, 0 failures, 0 flakes
