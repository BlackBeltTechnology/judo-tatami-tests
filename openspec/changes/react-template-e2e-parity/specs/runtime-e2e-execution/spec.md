## ADDED Requirements

### Requirement: Per-engine actor build and deployment

A model SHALL be buildable and deployable once per rendering engine, each engine as its own stack with
its own origin and its own backend dataset. The frontend target SHALL be selectable explicitly by the
caller rather than being hardcoded by the local build tooling, and selecting one engine SHALL NOT
change the context path the other engine uses in its own stack.

#### Scenario: Each engine is built and served as its own stack

- **GIVEN** a model built once for the React target and once for the runtime target
- **WHEN** each resulting Karaf assembly is started
- **THEN** each stack serves exactly one engine's actor
- **AND** each stack exposes its own backend model API and its own dataset

#### Scenario: Context paths are stable per engine

- **GIVEN** the two engine stacks of one model
- **WHEN** each is deployed
- **THEN** the React actor is reachable at its established context path in its own stack
- **AND** the runtime actor is reachable at its established `_runtime` context path in its own stack
- **AND** neither engine's selection alters the other's path

#### Scenario: Frontend target is explicit in the local build flow

- **WHEN** the local build script is invoked for a model
- **THEN** the frontend target is stated explicitly by the caller
- **AND** the script produces either engine's stack without being edited

#### Scenario: Co-declaring both engines is rejected

- **WHEN** a build declares both rendering engines as one frontend target
- **THEN** generation fails rather than producing a co-hosted assembly

#### Scenario: A partial install fails loudly

- **GIVEN** one engine's Karaf feature install
- **WHEN** an actor bundle fails to install
- **THEN** the failure is surfaced rather than leaving a silently half-served actor

#### Scenario: Concurrent local stacks do not contend for resources

- **WHEN** both engine stacks are started on one machine at the same time
- **THEN** each stack has its own HTTP, shell and management ports and its own data directory
- **AND** neither stack fails to start because another holds a port or a data directory

#### Scenario: An actor root serving static content is not treated as readiness

- **WHEN** either actor root returns a successful response
- **THEN** readiness is additionally confirmed against the backend model API before any spec runs
- **AND** a backend-not-yet-started response is diagnosed as such rather than as a frontend routing error

### Requirement: Consistent frontend-template version propagation

The React template coordinate SHALL be configurable at the project level and SHALL propagate
consistently into every generated artifact that resolves it. A generated file SHALL NOT retain a stale
coordinate after the project-level value changes.

#### Scenario: A changed coordinate reaches generated POMs

- **GIVEN** the project-level React template version is changed
- **WHEN** project regeneration runs
- **THEN** every generated POM that declares or resolves that coordinate carries the new value
- **AND** no generated file retains the previous coordinate

#### Scenario: A stale generated coordinate is detectable

- **WHEN** the project-level coordinate and a generated coordinate disagree
- **THEN** the discrepancy is detectable without building
- **AND** the build does not silently resolve the stale released artifact

#### Scenario: Regeneration remains idempotent

- **WHEN** project regeneration runs twice in succession after a coordinate change
- **THEN** the second run produces no further changes
- **AND** no `models/Sandbox` output becomes tracked

## MODIFIED Requirements

### Requirement: One target-neutral Playwright suite

The same checked-in spec files SHALL run against a complete actor URL supplied through
`PLAYWRIGHT_BASE_URL`, for **either** rendering engine. Execution against an engine SHALL NOT require
copied, renamed, or conditionally divergent engine-specific specs. `ApiHelper` SHALL derive
same-origin API waits from the configured actor origin and API path, never from a hardcoded engine URL
or port.

#### Scenario: Either engine can be targeted

- **GIVEN** `PLAYWRIGHT_BASE_URL` points at the React actor context of its stack or the generated `_runtime` actor context of its stack
- **WHEN** the model's Playwright command runs
- **THEN** all selected specs use that actor's base URL
- **AND** API wait helpers observe requests of that same deployed actor

#### Scenario: Missing or malformed target configuration fails fast

- **WHEN** a run omits `PLAYWRIGHT_BASE_URL`, or sets it to an empty string or a malformed value (missing scheme, not an absolute URL)
- **THEN** the run fails before executing tests
- **AND** it does not silently fall back to a default engine or a legacy URL

#### Scenario: ApiHelper derives waits from the configured origin

- **GIVEN** a configured actor origin and API path
- **WHEN** a spec performs a CRUD action
- **THEN** `ApiHelper` waits on a same-origin API response
- **AND** it does not assume a hardcoded port or engine-specific URL

#### Scenario: One actor per origin

- **GIVEN** an engine stack serving a single actor
- **WHEN** a spec running against that actor waits for a backend response
- **THEN** the traffic satisfying the wait belongs to that actor
- **AND** no second engine's actor is reachable on that origin to interfere

### Requirement: Documented reproducible run flow

The documented run flow SHALL cover both engines end to end: making the pinned contract artifacts
resolvable, selecting the frontend target, building and deploying each engine as its own stack,
confirming backend readiness, setting `PLAYWRIGHT_BASE_URL` per stack, and running the unified suite
against each. It SHALL state how to run the two stacks concurrently on one machine, including the
ports and data directory that must be distinct. The RelationTest pilot SHALL be runnable end to end on
both engines from the documentation alone.

#### Scenario: Contract artifact publish step is documented

- **WHEN** a developer follows the documented flow while no public contract package release is available
- **THEN** the documentation states the exact coordinates and the local publish command
- **AND** it states that registry and local package sets are never mixed

#### Scenario: The React template snapshot dependency is documented

- **WHEN** a developer prepares a two-engine run
- **THEN** the documentation states how to build and install the React template locally as the consumed snapshot
- **AND** it states that project regeneration is required after changing the coordinate

#### Scenario: Both engine run commands are documented

- **WHEN** a developer follows the documented flow for RelationTest
- **THEN** the exact base URL and run command are given for each engine
- **AND** the per-stack build, port, data-directory and dataset-reset steps are stated
- **AND** the documented divergences that make a spec engine-specific are listed

#### Scenario: Failure classification is documented

- **WHEN** a spec fails on one engine
- **THEN** the documentation describes how to classify it as a selector-contract gap or an engine behavior defect
- **AND** it states that a one-sided failure is not resolved by an engine conditional or a fallback locator
