## ADDED Requirements

### Requirement: All empty-label form inputs across the ActionGroupTest e2e suite SHALL be located by dialog scope + testid

The ActionGroupTest e2e suite SHALL apply the dialog-scope + stable
`data-testid` pattern (introduced for `PlanetOperations.spec.ts:prepareTest`
in the parent change) uniformly across all specs whose `getByLabel(...)`
calls target form fields whose i18n label resolves to empty. Specifically:

- `MatterAssociationRelationTablePage.spec.ts` SHALL replace
  `getByLabel('​', { exact: true })` (zero-width-space) with the
  dialog-scoped + testid pattern in its 5 affected tests.
- `PlanetOperationCreateInputModal.spec.ts` SHALL apply the pattern
  in its 3 affected tests.
- `PlanetSingleAssociationViewPage.spec.ts` SHALL apply the pattern
  in its 1 affected test.
- `ActionGroupMainFunctionality.spec.ts` SHALL apply the pattern in
  its 1 affected test (Create Matter operations).
- `GodGalaxiesAccessViewPage.spec.ts` SHALL apply the pattern in its
  1 affected test (nested validation).

#### Scenario: Each affected spec passes at retries=0 after the fix

- **WHEN** the affected spec is executed at `retries=0` against the
  deployed ActionGroupTest stack
- **THEN** all previously-failing tests in that spec SHALL pass
- **AND** no previously-passing test in that spec SHALL regress

#### Scenario: Inline comment links each fix to the resolution report

- **WHEN** a maintainer reads any of the affected fix sites
- **THEN** an inline comment SHALL describe the empty-label root cause
  in one line
- **AND** SHALL reference `cluster-a-resolution-report.md` for context

### Requirement: Direct DatePicker placeholder assertions SHALL be replaced suite-wide

The ActionGroupTest e2e suite SHALL replace all occurrences of
`expect(page.getByPlaceholder('MM/DD/YYYY')).toHaveValue(...)`
and its `MM/DD/YYYY hh:mm:ss` variant with `checkPrimitiveFieldHasValue(page,
'<FieldName>', '<expectedValue>')` helper calls.

#### Scenario: SpaceProbesEntityInFrontend uses the helper for date checks

- **WHEN** `SpaceProbesEntityInFrontend.spec.ts` asserts the value of
  the `LastMissionDate` field
- **THEN** the assertion SHALL use the helper
- **AND** SHALL NOT use any `getByPlaceholder('MM/DD/YYYY')`-based
  expression

#### Scenario: SpaceShipReadonly uses the helper for date checks

- **WHEN** `SpaceShipReadonly.spec.ts` asserts the value of any
  read-only DateTime field
- **THEN** the assertion SHALL use the helper
- **AND** SHALL NOT use `getByPlaceholder` for date or datetime
  assertions

### Requirement: ActionGroupTest e2e suite SHALL pass at retries=0 with no Class A or Class B failures

The full ActionGroupTest e2e suite (90 tests) SHALL pass at
`retries=0` with **0 failures attributable to Class A
(empty-label locator)** and **0 failures attributable to Class B
(direct DatePicker placeholder assertion)**. Class C and Class D
residuals SHALL either be fixed or documented in
`cluster-a-resolution-report.md` with a precise upstream-change
pointer.

#### Scenario: Single-pass full-suite acceptance

- **WHEN** the full suite is executed at `retries=0` after this
  change is applied
- **THEN** the pass count SHALL be ≥ 80 (out of 90 total, with 2
  skipped baseline)
- **AND** no failure in the run SHALL match the Class A or Class B
  patterns documented in the resolution report

#### Scenario: Resolution report captures the post-change baseline

- **WHEN** a maintainer reads `cluster-a-resolution-report.md` after
  this change lands
- **THEN** the pass-count delta table SHALL include a new row with
  this change's date and totals
- **AND** the "Closed-out residuals" section SHALL itemize which
  Class A / B / C / D residuals were fixed in this change
- **AND** any unresolved residuals SHALL be itemized with a precise
  upstream-change pointer
