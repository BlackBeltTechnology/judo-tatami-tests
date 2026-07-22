## ADDED Requirements

### Requirement: Hand-authored Playwright spec files SHALL use getByTestId as the primary locator strategy

Hand-authored Playwright spec files under `models/<Model>/application/e2e/<actor>/playwright/tests/*.spec.ts` SHALL locate UI elements via `page.getByTestId(<id>)` whenever a corresponding entry exists in the actor's auto-generated `helpers/visualElementIds/VisualElementIds.ts`. Label-based locators
(`getByRole`, `getByLabel`, `getByText`, `getByTitle`, `getByPlaceholder`,
`getByAltText`) SHALL only be used for the bounded exemption set defined
below, or for content assertions scoped inside a testid-located ancestor.

The auto-generated `DataTestIdValidation.spec.ts` per actor SHALL remain
the canonical reference for the testid pattern and SHALL NOT be modified
by this convention.

#### Scenario: An action button addressable by catalogue is reached via testid
- **WHEN** a spec file needs to click a model-derived action button
  (e.g. `actions.create`) on a form or table
- **AND** the actor's `VisualElementIds.ts` contains a single entry
  whose `label` matches the visible button text on the lexically
  nearest imported view/form/table
- **THEN** the spec SHALL use `page.getByTestId(<view>.actions.<name>.id)`
- **AND** SHALL NOT use `page.getByRole('button', { name: '<label>' })`

#### Scenario: A form field addressable by catalogue is reached via testid
- **WHEN** a spec file needs to fill or read a model-derived form field
- **AND** the actor's `VisualElementIds.ts` contains a single entry
  whose `label` matches the field label (with any trailing required-marker
  ` *` stripped) on the lexically nearest imported form
- **THEN** the spec SHALL use
  `page.getByTestId(<form>.<field>.id).locator('input')`
  (or `.locator('textarea')` / `.locator('div[role="combobox"]')` as
  appropriate for the field type)
- **AND** SHALL NOT use `page.getByLabel('<label>')` or
  `page.getByRole('textbox', { name: '<label>' })`

#### Scenario: A label maps to multiple catalogue entries
- **WHEN** a label appears as `label:` on ≥2 catalogue entries reachable
  from the spec's imports
- **THEN** the spec SHALL leave the original non-testid locator in place
- **AND** the per-spec audit log SHALL bucket the call as `ambiguous`
- **AND** automatic conversion SHALL NOT attempt to disambiguate from
  surrounding locator context

### Requirement: Permanent exemptions from testid-only locators

The following locator patterns SHALL be permanently exempt from conversion because they fall outside the platform testid contract, and SHALL NOT appear as findings.

- **Keycloak login form** — external auth surface, not JUDO-rendered.
- **MUI menu options or list items inside an open dropdown** where the
  option's identity is its data value (e.g. selecting a filter
  operation, picking an enum value). `getByRole('option', { name })`
  and `getByRole('listitem', { name })` may stay.
- **`getByText(...)` content assertions** whose purpose is to verify
  visible text (not to interact with an element), AND which are scoped
  inside a testid-located ancestor via `.locator(...)` or
  `getByTestId(...).getByText(...)`.
- **Lone-icon Select carets** (`'󰅀'`, `'󰍝'`) emitted by MUI inside a
  testid-located Select component.

#### Scenario: A Keycloak login locator stays as-is
- **WHEN** a spec file authenticates against Keycloak before reaching
  the application
- **THEN** the spec MAY use `getByLabel('Username')`,
  `getByLabel('Password')`, and `getByRole('button', { name: 'Sign In' })`
- **AND** no finding SHALL be raised

#### Scenario: A MUI dropdown option is selected by its data value
- **WHEN** a spec needs to pick an option from an open MUI menu
  (filter operation chooser, enum selector)
- **THEN** the spec MAY use
  `page.getByRole('option', { name: '<value>', exact: true })`
- **AND** no finding SHALL be raised

#### Scenario: A content assertion verifies visible text inside a testid'd row
- **WHEN** a spec asserts the visible text of a cell inside a row it
  already located via `getByTestId`
- **THEN** the spec MAY use
  `getByTestId(<row>).getByText('<expected>')`
- **AND** no finding SHALL be raised

### Requirement: Runtime testid contract violations SHALL be recorded as findings

A converted `getByTestId(<id>)` call that fails at runtime SHALL be classified as a finding in the change's report and SHALL NOT be silently reverted. Three classes are defined:

- **`missing-dom-testid`** — Playwright reports "locator resolved to 0
  elements" on a `getByTestId(<id>)` call whose `<id>` is sourced from
  the catalogue. The catalogue promises the testid; the DOM does not
  emit it.
- **`duplicate-dom-testid`** — Playwright reports "strict mode
  violation: locator resolved to N elements" on a `getByTestId(<id>)`
  call whose `<id>` is sourced from the catalogue. The catalogue
  promises uniqueness; the DOM violates it.
- **`missing-catalog-entry`** — A non-testid locator in the original
  spec conceptually addresses a model element (e.g. confirm dialog
  button, row checkbox, pagination, page-level Submit, `󰁍 Back`
  action, filter chrome) but the catalogue does not enumerate it.
  Detected at conversion time (Pass 2), not at runtime.

#### Scenario: A converted testid resolves to zero elements
- **WHEN** a spec is converted and a `page.getByTestId(<id>)` call
  fails with "locator resolved to 0 elements"
- **THEN** the report's Findings section SHALL gain a
  `missing-dom-testid` entry containing: spec file, line, the
  catalogue path used to derive `<id>`, the original locator that was
  replaced, and triage status `open`
- **AND** the spec's `getByTestId(<id>)` call SHALL remain in place
  pending operator triage

#### Scenario: A converted testid resolves to multiple elements
- **WHEN** a spec is converted and a `page.getByTestId(<id>)` call
  fails with "strict mode violation: locator resolved to N elements"
- **THEN** the report's Findings section SHALL gain a
  `duplicate-dom-testid` entry containing: spec file, line, the
  catalogue path used to derive `<id>`, the count N, the original
  locator that was replaced, and triage status `open`
- **AND** the spec's `getByTestId(<id>)` call SHALL remain in place
  pending operator triage

#### Scenario: A non-testid locator addresses a model element absent from the catalogue
- **WHEN** a non-testid locator survives Pass 1 because no catalogue
  entry's `label` matches
- **AND** the locator conceptually addresses a model-derived element
  (per Decision D5 examples in `design.md`)
- **THEN** the report's Findings section SHALL gain a
  `missing-catalog-entry` entry containing: spec file, line, the
  original locator, the suspected catalogue path that should exist,
  and triage status `open`
- **AND** the original locator SHALL remain in place

### Requirement: Findings SHALL be triaged by the operator with one of two resolutions

Every finding SHALL carry a triage status in the report's Findings section, which the operator SHALL update from `open` to one of:

- **`confirmed-bug`** — the platform should emit/dedupe the testid
  (for `missing-dom-testid` / `duplicate-dom-testid`) or should add
  the catalogue entry (for `missing-catalog-entry`). The spec's
  `getByTestId(<id>)` call SHALL remain in place even though it fails;
  the failing test acts as an enforcement probe until the platform
  fix lands.
- **`confirmed-exempt`** — the element legitimately falls outside
  the testid contract. The spec's locator SHALL be reverted to the
  original label-based form, and the spec+line SHALL be added to the
  report's per-spec exempt allow-list.

A spec is considered "done" only when every test in it either passes
OR fails for a `confirmed-bug` finding.

#### Scenario: A missing-dom-testid finding is triaged as a platform bug
- **WHEN** the operator marks a `missing-dom-testid` finding as
  `confirmed-bug`
- **THEN** the spec's `getByTestId(<id>)` call SHALL remain in place
- **AND** the failing test SHALL be tolerated as a contract enforcement
  probe
- **AND** the spec SHALL still be considered done

#### Scenario: A missing-dom-testid finding is triaged as exempt
- **WHEN** the operator marks a `missing-dom-testid` finding as
  `confirmed-exempt`
- **THEN** the spec's `getByTestId(<id>)` call SHALL be reverted to
  the original label-based locator
- **AND** the report SHALL add the spec+line to that spec's exempt
  allow-list

### Requirement: A progress report SHALL be maintained outside the repo

The change SHALL maintain a report at `/home/balazs/Asztal/prompts/reports/canonize-e2e-locators-to-testid.md`, fully rewritten after each spec's conversion completes (no append-only updates). It SHALL contain three top-level
sections in this order:

1. **Summary** — per-model and total progress, with columns: model,
   specs done / total, locators converted, locators left exempt
   (sum of per-category counts), status.
2. **Per-model spec status** — for each spec: done / in-progress /
   pending. For each done spec: converted count, per-category exempt
   counts (`keycloak-login`, `mui-menu-option`, `content-assertion`,
   `mui-icon-caret`, `ambiguous`), and final Playwright run result.
3. **Findings** — every `missing-catalog-entry`, `missing-dom-testid`,
   and `duplicate-dom-testid` discovered to date, each with: spec
   file, line, original locator, catalogue path attempted (if any),
   error class, and operator triage status (`open` /
   `confirmed-bug` / `confirmed-exempt`). Findings SHALL persist
   across spec boundaries and SHALL be deduplicated when raised by
   multiple specs (single entry with all originating spec+line
   references listed).

The per-spec entry in the report SHALL show only the end-state of the
spec, not intermediate failures encountered during conversion.

#### Scenario: The report reflects a newly completed spec
- **WHEN** a spec's conversion completes (passing OR all failures
  triaged-as-`confirmed-bug`)
- **THEN** the report's Summary table SHALL increment that model's
  "specs done" counter and add the converted/exempt counts
- **AND** the spec's entry under "Per-model spec status" SHALL move
  from pending to done with its final counts
- **AND** any new findings raised during this spec's runtime
  validation SHALL appear in the Findings section with status `open`

#### Scenario: A finding is raised by a second spec
- **WHEN** a `missing-dom-testid` finding with identical (catalogue
  path, error class) is raised by spec B after already being recorded
  by spec A
- **THEN** the report SHALL keep a single Findings entry
- **AND** SHALL list both spec A's and spec B's originating file+line
  under that entry

### Requirement: Generated artifacts SHALL NOT be modified by this change

This change SHALL NOT modify any of the following generator-owned files:

- `helpers/utils.ts`, `helpers/testIdHelpers.ts`,
  `helpers/visualElementIds/VisualElementIds.ts` in any actor
  (regenerated on every `mvn install -DmodulesGeneration=true`).
- `helpers/ApiHelper.ts` or `helpers/TableHelper.ts` in any actor
  (regenerated; partially frozen via `.generator-ignore` in some
  actors, but treating them as authoritative is unsafe).
- `DataTestIdValidation.spec.ts` in any actor (already canonical and
  generator-maintained).
- Any generated frontend source under `frontend-react/<actor>/src/`.
- Any generator code under `generator-engine/`, `generator-template/`,
  `generator-maven-plugin/`, `generator-overrides/`.

This change SHALL NOT add any new tracked files inside the
`playwright/` directories of any actor (no `lib/`, no shim modules,
no new helper files).

#### Scenario: A spec needs a helper function that doesn't exist
- **WHEN** a spec's conversion would benefit from a new shared helper
- **THEN** the helper SHALL NOT be created in this change
- **AND** the repeated logic SHALL stay inline in the spec
- **AND** a follow-up change MAY be proposed separately to refactor
