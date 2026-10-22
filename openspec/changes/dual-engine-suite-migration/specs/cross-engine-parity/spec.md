## Purpose

Keeps one checked-in Tatami Playwright suite passing unchanged on both rendering engines, the React
template and the JUDO frontend runtime, by fixing every divergence in the engine that owns it.

## ADDED Requirements

### Requirement: One spec tree, two engines

The checked-in Playwright specs and helpers SHALL be the only E2E source for both engines. A spec or
helper SHALL NOT read an engine identifier, branch on the engine, or exist as an engine-specific copy.
The engine SHALL be selected only by which deployment serves `PLAYWRIGHT_BASE_URL`.

#### Scenario: The same spec file runs against both engines

- **WHEN** a model's suite runs once against its React deployment and once against its runtime deployment
- **THEN** the identical spec files are executed in both runs
- **AND** no spec or helper contains an engine name, engine conditional or engine capability check

#### Scenario: Engine-specific spec tree is rejected

- **WHEN** the checked-in and generated test layout is inspected
- **THEN** there is exactly one spec tree per test actor and no engine-suffixed copy

### Requirement: One-sided failures are repaired in the owning engine

A test that passes on one engine and fails on the other SHALL be classified as a test-id contract gap
or a behaviour defect, assigned to the owning engine, and repaired in that engine's repository through
a paired OpenSpec change. The spec SHALL NOT be weakened to hide it.

#### Scenario: A one-sided failure is not absorbed

- **GIVEN** a canonical selector that resolves on one engine and not on the other
- **WHEN** the failure is triaged
- **THEN** it is recorded with the failing selector, the classification and the owning engine
- **AND** it is not resolved by a fallback selector, a dual-shape locator, an engine conditional or a skip

#### Scenario: The repair is proven by rerunning the unchanged spec

- **WHEN** the owning engine's paired change is implemented
- **THEN** the engine is rebuilt and the unchanged spec passes on both engines with retries disabled

### Requirement: Alignment direction is decided before work starts

Each divergence SHALL have a recorded owning engine and alignment direction before any engine work
starts. Where the direction is not evident from the model, the user SHALL decide it.

#### Scenario: An unclear divergence is escalated

- **GIVEN** a divergence whose correct behaviour is not determined by the model
- **WHEN** it is found
- **THEN** work on it stops until the user has chosen the direction
- **AND** the decision is recorded in the divergence table

### Requirement: Custom components honour the shared id contract

A model element marked `customImplementation="true"` SHALL be supplied on each engine through that
engine's own customization mechanism. Each implementation SHALL emit the same canonical test ids the
shared specs address. Every element that is not custom SHALL render identically on both engines.

#### Scenario: A customized group passes the same spec on both engines

- **GIVEN** the ActionGroupTest Galaxy view `Discoverer` group, which the model marks as a custom implementation
- **WHEN** the specs addressing its fields run against each engine
- **THEN** each engine renders its own registered implementation
- **AND** the specs pass on both without change

#### Scenario: A customization survives regeneration

- **WHEN** the project is regenerated
- **THEN** each engine's checked-in customization is preserved and still registered

### Requirement: Each engine runs against its own reset deployment

Only one engine SHALL serve a model at a time, at `/{model}/{actor}`. Each run SHALL start from a
re-seeded dataset and an empty browser storage state, with retries disabled.

#### Scenario: Engine order does not matter

- **WHEN** the two engines are run in either order
- **THEN** each engine's result is the same

### Requirement: Complete model-matrix acceptance

Acceptance SHALL require every test that is not a documented product skip to pass on both engines
for all five Playwright models: RelationTest, CRUDActionsTest, OperationParametersTest,
ActionGroupTest and DebateTest. Results SHALL be recorded per model and per engine.

#### Scenario: Single-engine success is not acceptance

- **GIVEN** a model that passes on one engine only
- **WHEN** completion is evaluated
- **THEN** the change is not complete and the failing engine is reported

#### Scenario: Skips carry only product reasons

- **WHEN** the final per-engine totals are published
- **THEN** every remaining skip names a product or JIRA reason
- **AND** no skip exists because of an engine divergence or a legacy locator

### Requirement: Legacy locators are gated at zero for every Playwright model

The legacy-locator inventory SHALL report 0 hits for all five Playwright models, and a
`pull_request` job SHALL fail on any hit in any of them.

#### Scenario: All five models are clean

- **WHEN** `verify-no-legacy-locators.sh` runs with no arguments
- **THEN** it reports 0 hits across ActionGroupTest, CRUDActionsTest, DebateTest, OperationParametersTest and RelationTest and exits 0

#### Scenario: A regression fails the pull request

- **WHEN** a pull request adds a role, label, text, placeholder or positional locator to any of the five models
- **THEN** the build check fails and names the file and pattern

### Requirement: Viewport is pinned for menu-driven specs

Specs that navigate through the application menu SHALL run at a viewport at which both engines show
in-bar navigation. No shared spec SHALL assert the runtime-only menu toggle.

#### Scenario: Menu navigation at the configured viewport

- **WHEN** a menu-driven spec runs on either engine
- **THEN** the navigation items are reachable without opening a drawer
