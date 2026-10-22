## ADDED Requirements

### Requirement: One spec tree, two engines

The checked-in Playwright spec files SHALL be the sole source of E2E behavior for both rendering
engines. A spec SHALL NOT branch on the target engine, SHALL NOT read an engine identifier, and SHALL
NOT be duplicated into an engine-specific copy. Engine selection SHALL occur only through the
configured base URL.

#### Scenario: The same spec file runs against both engines

- **GIVEN** a checked-in spec file and a model deployed with both engines
- **WHEN** the suite is run once with the React actor's base URL and once with the runtime actor's base URL
- **THEN** the identical file is executed in both runs
- **AND** no engine-conditional branch, engine name, or engine capability check appears in the spec

#### Scenario: Engine-specific spec tree is rejected

- **WHEN** the generated or checked-in test layout is inspected
- **THEN** there is exactly one spec tree per actor
- **AND** no engine-suffixed duplicate spec directory or file exists

#### Scenario: Engine selection is external to the specs

- **WHEN** a run targets a specific engine
- **THEN** the engine is determined solely by the configured base URL
- **AND** changing engines requires no edit to any spec, helper, or committed config file

### Requirement: Spec outcomes depend only on model and data

A spec's result SHALL be determined by the UI model and the backend data, not by the rendering engine.
Where both engines render the same model element and the same transfer object, the canonical selector
built from the model identity SHALL resolve on both.

#### Scenario: A canonical selector resolves on both engines

- **GIVEN** a model element and a transfer object rendered by both engines
- **WHEN** a canonical selector is built from the model identity and the resolved transfer identity
- **THEN** the selector matches exactly one element on the React engine
- **AND** it matches exactly one element on the runtime engine

#### Scenario: One-sided selector resolution is a contract failure

- **GIVEN** a canonical selector that resolves on one engine and matches nothing on the other
- **WHEN** the suite runs against both
- **THEN** the run fails
- **AND** the failure is reported as a cross-engine contract violation naming the engine that did not emit the selector
- **AND** it is not resolved by adding a fallback locator, an engine conditional, or a skip

#### Scenario: Behavioral defect is distinguished from contract drift

- **GIVEN** a spec that fails on exactly one engine
- **WHEN** the failure is triaged
- **THEN** it is classified either as a selector-contract gap (the element is absent or differently identified) or as an engine behavior defect (the element is correctly identified but behaves differently)
- **AND** the classification is recorded with the failing selector and the owning engine
- **AND** the defect is repaired in the owning runtime or React-template repository before the scenario is accepted
- **AND** the affected engine is rebuilt and the unchanged spec is rerun

### Requirement: Divergences are enumerated, not absorbed

Where the two engines cannot be made identical, each divergence SHALL be explicitly recorded with the
affected element class and the reason. A spec relying on a divergent element SHALL be identified as
engine-specific rather than being silently made tolerant of both shapes.

#### Scenario: Inline-edit controls are a recorded divergence

- **GIVEN** inline-edit row controls that the React template identifies and the runtime does not emit
- **WHEN** a spec exercises inline row editing
- **THEN** the divergence is recorded in the documented divergence list
- **AND** the spec is marked engine-specific for as long as the divergence stands
- **AND** no helper introduces a dual-shape or best-effort locator to hide it

#### Scenario: Unsaved-row identity is discovered, not constructed

- **GIVEN** the two engines mint different temporary identities for a client-created row
- **WHEN** a spec addresses an unsaved row
- **THEN** it discovers the row's resolved identity from the rendered contract rather than constructing the temporary value
- **AND** it does not assert an engine-specific temporary-ID format

#### Scenario: An undocumented divergence fails the run

- **GIVEN** a cross-engine difference that is not present in the documented divergence list
- **WHEN** it causes a one-sided failure
- **THEN** the run fails and the difference is escalated as either a contract gap or a defect
- **AND** it is not added to the divergence list without an owning engine and a rationale

### Requirement: Each engine runs against its own deployment

Each engine SHALL be exercised against its own deployment and its own freshly seeded dataset. The two
engines SHALL NOT be served at the same time; they share the same URL, and the engine is switched by
redeploying. A run SHALL begin from a known re-seeded baseline and an empty browser storage state, so
that a failure is attributable to the engine under test and not to state left by the other engine.

#### Scenario: One engine is served at a time

- **GIVEN** an acceptance run covering both engines
- **WHEN** one engine's stack is serving the model
- **THEN** the other engine's actor is not reachable
- **AND** the run against that engine starts with an empty Playwright storage state, so a session or persisted preference of the previous engine is not reused

#### Scenario: Each run starts from its own re-seeded baseline

- **GIVEN** an engine stack with its own disposable dataset
- **WHEN** the suite is run against that engine
- **THEN** that stack's disposable test data directory is deleted and the known baseline is re-seeded before the spec starts
- **AND** a failure caused by leftover data from a previous run of the same engine is not reported as a selector failure

#### Scenario: Engine order does not matter

- **GIVEN** both engines are run one after the other
- **WHEN** the order is reversed
- **THEN** each engine's result is the same, because each run starts from its own reset baseline

#### Scenario: API traffic belongs to the only actor on the origin

- **GIVEN** one engine served at a time
- **WHEN** a spec waits for a backend response
- **THEN** the wait matches traffic of the actor under test
- **AND** no other engine's actor can produce traffic on that origin

### Requirement: Both engines are exercised before acceptance

A cross-engine acceptance run SHALL cover both engines and SHALL record per-engine results. Passing
on one engine alone SHALL NOT constitute acceptance.

#### Scenario: Per-engine results are recorded

- **WHEN** an acceptance run completes
- **THEN** passed, failed and pre-existing-skipped counts are recorded separately for each engine
- **AND** each failure is linked to its classification and owning engine

#### Scenario: Single-engine success is not acceptance

- **GIVEN** a suite that passes fully against one engine
- **WHEN** the other engine has not been run or has failures
- **THEN** the change is not accepted
- **AND** the outstanding engine's status is reported explicitly

#### Scenario: Retries are disabled for contract runs

- **WHEN** a cross-engine acceptance run executes
- **THEN** retries are disabled so an intermittently resolving selector cannot be masked
- **AND** traces are retained for failures to support per-engine triage

### Requirement: Complete model-matrix acceptance

Cross-engine acceptance SHALL begin with the RelationTest pilot and SHALL then cover all five
Playwright-enabled models: `ActionGroupTest`, `CRUDActionsTest`, `OperationParametersTest`,
`RelationTest` and `DebateTest` (the models with `playwrightTest: true`). Passing the pilot alone SHALL
NOT complete the change.

#### Scenario: RelationTest is the first gate

- **WHEN** cross-engine execution begins
- **THEN** RelationTest is run and repaired to green on both engines before the remaining models
- **AND** its success proves the per-engine build, deployment, selector and baseline wiring

#### Scenario: Remaining models follow the proven loop

- **GIVEN** RelationTest passes on both engines
- **WHEN** acceptance continues
- **THEN** each remaining Playwright-enabled model runs against both engines using the same checked-in specs
- **AND** each engine run starts from a reset and re-seeded baseline of its own dataset
- **AND** every one-sided failure is repaired in the owning implementation and rerun

#### Scenario: All five models are required

- **WHEN** completion is evaluated
- **THEN** every non-pre-existing-skipped test passes on both engines for all five models
- **AND** a missing model, an unrun engine, or an unresolved difference blocks acceptance

### Requirement: Legacy locators are inventoried across every Playwright model

`verify-no-legacy-locators.sh` SHALL check, when run without arguments, every model with a
`models/*/application/e2e/*/playwright` tree and every checked-in `.ts` under it except `node_modules`.
It SHALL report hits per file and pattern and exit non-zero while any hit remains.

#### Scenario: Bare run covers the Playwright models

- **WHEN** the gate runs with no arguments
- **THEN** it checks ActionGroupTest, CRUDActionsTest, DebateTest, OperationParametersTest and RelationTest
- **AND** it does not fail with `Unknown Playwright model`

### Requirement: Legacy locators are gated on every pull request

A `pull_request`-triggered job in the generated `build.yml` SHALL run the inventory on the checked-in
files of the models declared clean and fail the pull request on a hit. A model SHALL join the clean
list once it reaches 0 hits. A structural selector SHALL be accepted only directly relative to an
element found by canonical id.

#### Scenario: A clean model regresses

- **GIVEN** RelationTest is declared clean
- **WHEN** a pull request adds `page.getByRole('button', …)` to a RelationTest spec or support module
- **THEN** the pull request's build check fails and names the file and pattern

#### Scenario: Shared table helper is canonical

- **WHEN** the five `helpers/TableHelper.ts` copies are compared with the template output
- **THEN** they are identical and have 0 gate hits
- **AND** a row is selected through `table::<id>::row::<rid>::cell::__check__` and the `input` inside it
