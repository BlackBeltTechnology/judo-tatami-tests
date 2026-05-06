## ADDED Requirements

### Requirement: Tatami-tests SHALL pin matching JNG-6391-line template snapshots

`pom.xml` SHALL pin both `judo-ui-react-template-version` and
`judo-ui-e2e-template-version` to snapshots from the JNG-6391 line of work,
so the regenerated React DOM and the regenerated e2e helper utilities
remain DOM-compatible. Mixing a pre-JNG-6391 e2e template with a
post-JNG-6391 React template (or vice versa) SHALL be considered a
configuration error.

#### Scenario: Both pinned versions reference JNG-6391-line snapshots

- **WHEN** a maintainer reads `pom.xml`
- **THEN** `judo-ui-react-template-version` SHALL resolve to a snapshot
  built from commit `4d151beb` (or a descendant on the JNG-6393 line)
- **AND** `judo-ui-e2e-template-version` SHALL resolve to a snapshot
  built from commit `802f2a5d` (or a descendant on the JNG-6391 line)
- **AND** both snapshots SHALL be retrievable from JudoNG Nexus
  (no `1.0.0-SNAPSHOT` references)

#### Scenario: Generated DebouncedTextField has the onBlur flush handler

- **WHEN** the build pipeline regenerates React frontends
- **THEN** every generated
  `models/*/application/frontend-react/*/src/components/widgets/DebouncedTextField.tsx`
  SHALL contain a `handleBlur` handler wired into the rendered `TextField`
  via the `onBlur` prop, calling `debouncedOnChange.clear()` followed by
  `onDebouncedChangeRef.current(latestValueRef.current)`

#### Scenario: Generated utils.ts has MUI v8 DatePicker handling

- **WHEN** the build pipeline regenerates e2e modules
- **THEN** every generated
  `models/*/application/e2e/*/playwright/helpers/utils.ts` SHALL contain
  segmented-DatePicker handling for `role="group"` + `role="spinbutton"`
  inputs in `fillPrimitiveField`, `clearPrimitiveField`, and
  `checkPrimitiveFieldHasValue`
- **AND** the helper's `fillPrimitiveField` non-filter branch SHALL use
  `getByLabel(label).and(s.locator('input, textarea'))` to disambiguate
  form inputs from same-labeled DataGrid column-menu buttons

### Requirement: Empty-label form inputs SHALL be located by dialog scope + testid

E2E tests SHALL NOT use `page.getByLabel(...)` to fill form fields whose accessible label resolves to empty (i18n key returning `defaultValue: ''`). Instead the test SHALL scope to the topmost dialog via `page.getByRole('dialog').last()` and target the input via the wrapper's stable `data-testid` (form `<actor>/(esm/<UUID>)/<TypeIndicator>`) plus `.locator('input')`. This is required because the label-based locator silently matches unrelated elements behind stacked dialogs, causing `.fill()` to type into the wrong DOM node and the form to submit with empty inner-relation objects.

#### Scenario: Planet form Name field is filled via dialog-scoped testid

- **WHEN** an ActionGroupTest e2e test creates a Galaxy → Star → Planet
  chain and reaches the Planet sub-form's Name field
- **THEN** the test SHALL locate the input via
  `page.getByRole('dialog').last().getByTestId('God/(esm/_QKK8wE7vEeycO-gUAWxcVg)/StringTypeTextInput').locator('input')`
  or equivalent dialog-scoped testid pattern
- **AND** the test SHALL NOT use `page.getByLabel('Name', { exact: true })`
  for this field

#### Scenario: An inline comment documents the empty-label issue

- **WHEN** a maintainer reads the test code at the locator-fix site
- **THEN** an inline comment SHALL describe the i18n empty-label root
  cause and reference the bug-doc supersedence

### Requirement: Direct DatePicker placeholder assertions SHALL be replaced by helper calls

When an e2e test asserts the value of a DatePicker field, it SHALL go
through `checkPrimitiveFieldHasValue` (from the regenerated
`helpers/utils.ts`) which understands the MUI v8 segmented `role="group"`
+ `role="spinbutton"` DOM. Direct assertions via
`expect(page.getByPlaceholder('MM/DD/YYYY')).toHaveValue(...)` SHALL be
removed from affected specs.

#### Scenario: SpaceProbesEntityInFrontend uses the helper for date checks

- **WHEN** `SpaceProbesEntityInFrontend.spec.ts` asserts the value of the
  `LastMissionDate` field
- **THEN** the assertion SHALL use `checkPrimitiveFieldHasValue(page,
  'LastMissionDate', '11/11/1998')` (or an equivalent helper call)
- **AND** SHALL NOT use `expect(page.getByPlaceholder('MM/DD/YYYY')).toHaveValue(...)`

### Requirement: Full ActionGroupTest suite SHALL pass at retries=0 for Class A and Class B failures

A single-pass run of the ActionGroupTest e2e suite at `--retries=0` SHALL produce 0 failures attributable to Class A (i18n empty-label locator targeting) or Class B (direct DatePicker placeholder assertion). Class C (filter / sort / aggregation specifics) and Class D (operation modal flows) residuals MAY remain as documented follow-ups, itemized in the resolution report.

#### Scenario: Acceptance run produces zero Class A / Class B failures

- **WHEN** the implementer runs `npx playwright test --retries=0` over
  the full
  `models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright`
  test suite
- **THEN** all failures (if any) SHALL be itemized in
  `cluster-a-resolution-report.md`
- **AND** none of the itemized failures SHALL be of Class A or Class B
- **AND** Class C / Class D residuals (if any) SHALL be flagged as
  follow-up work with a brief root-cause hypothesis

### Requirement: Non-ActionGroupTest e2e suites SHALL NOT regress

The four other e2e-enabled models SHALL continue to pass at single-pass
retries=0 after the joint template bump. The 20× stability baselines
documented in their existing test reports are NOT re-verified by this
change; only single-pass non-regression is required.

#### Scenario: DebateTest single-pass run passes

- **WHEN** the implementer runs the DebateTest e2e suite at retries=0
- **THEN** all tests SHALL pass

#### Scenario: RelationTest single-pass run passes

- **WHEN** the implementer runs the RelationTest e2e suite at retries=0
- **THEN** all tests SHALL pass

#### Scenario: OperationParametersTest single-pass run passes

- **WHEN** the implementer runs the OperationParametersTest e2e suite at
  retries=0
- **THEN** all tests SHALL pass

#### Scenario: CRUDActionsTest DataTestIdValidation single-pass run passes

- **WHEN** the implementer runs the CRUDActionsTest
  `DataTestIdValidation.spec.ts` at retries=0
- **THEN** all tests SHALL pass
- **AND** the unrelated `selecAllRowsOnTable` failures in
  `CrudActionsOnManyRelationsTest.spec.ts` (tracked by the separate
  `fix-crud-many-relations-bulk-delete-races` change) SHALL NOT count
  toward this requirement

### Requirement: Bug-doc and resolution-report SHALL document the corrected diagnosis

`cluster-a-nested-form-state-bug.md` SHALL be annotated to mark the
original debounce-race diagnosis as **Superseded**, with a pointer to
the corrected diagnosis (i18n empty-label + locator targeting). The
original analysis SHALL be preserved intact. A sibling
`cluster-a-resolution-report.md` SHALL be created capturing the
single-pass full-suite run output and the pass-count delta versus the
bug doc's baseline (42 failed / 46 passed / 2 skipped at retries=4).

#### Scenario: Bug doc has supersedence note at the top

- **WHEN** a maintainer opens `cluster-a-nested-form-state-bug.md`
- **THEN** the document SHALL begin with a clearly-marked supersedence
  note pointing at the corrected diagnosis and the resolution report
- **AND** the original analysis SHALL remain intact below the note

#### Scenario: Resolution report exists with measured pass-count delta

- **WHEN** a maintainer opens `cluster-a-resolution-report.md`
- **THEN** the report SHALL contain the single-pass full-suite run
  output for the ActionGroupTest e2e suite
- **AND** SHALL state the measured pass-count delta versus the bug doc's
  baseline of 42 failed / 46 passed / 2 skipped at retries=4
- **AND** SHALL itemize any residual failures categorized as Class A,
  Class B, Class C, or Class D
