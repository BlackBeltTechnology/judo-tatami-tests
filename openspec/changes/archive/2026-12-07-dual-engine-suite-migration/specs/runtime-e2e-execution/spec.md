## Purpose

Defines how a model is built, deployed and run per rendering engine so that one target-neutral
Playwright suite can be executed reproducibly against either engine on the same actor URL.

## ADDED Requirements

### Requirement: Per-engine actor build and deployment

A model SHALL be built and deployed once per engine, each as its own stack with its own dataset. The
caller SHALL state the engine explicitly. Both engines SHALL serve the actor at `/{model}/{actor}` on
the default Karaf port, one engine at a time.

#### Scenario: Both engines use the same URL

- **WHEN** a model is deployed with either engine
- **THEN** the actor is reachable at `/{model}/{actor}`
- **AND** no `/{model}_runtime/{actor}` context path exists

#### Scenario: Co-declaring both engines is rejected

- **WHEN** a build declares both engines as one frontend target
- **THEN** generation fails instead of producing a co-hosted assembly

#### Scenario: Switching engines

- **GIVEN** one engine's stack is serving a model
- **WHEN** the other engine is requested
- **THEN** the running stack is stopped and its port is free before the other stack starts
- **AND** the dataset is reset and backend readiness is confirmed before any spec runs

### Requirement: Engine builds consume the engine changes under test

Each engine build SHALL consume the engine artifacts that contain the paired engine changes under
test: the locally packed `@judo/*` set for the runtime and the locally installed React template
snapshot for React. A run SHALL NOT silently fall back to a registry or stale artifact.

#### Scenario: A stale engine artifact is detected

- **GIVEN** an engine source checkout that changed after its artifact was built
- **WHEN** a run against that engine is started
- **THEN** the artifact is rebuilt or the run fails before tests start

#### Scenario: CI resolves published template builds

- **WHEN** the build runs in CI
- **THEN** the template versions are overridden with published coordinates
- **AND** the build does not fail with `Could not find artifact …:1.0.0-SNAPSHOT`

### Requirement: One target-neutral Playwright suite

The same spec files SHALL run against the actor URL in `PLAYWRIGHT_BASE_URL` for either engine.
API waits SHALL be derived from that origin. A missing or malformed base URL SHALL fail the run
before any test executes.

#### Scenario: Missing target fails fast

- **WHEN** a run omits `PLAYWRIGHT_BASE_URL` or sets it to a non-absolute URL
- **THEN** the run fails before executing tests and does not fall back to a default

### Requirement: Documented reproducible run flow

The documentation SHALL describe, for both engines, the build, the engine switch, the dataset reset,
the run command, the failure classification and the recorded divergence decisions. It SHALL NOT
describe the co-hosted `_runtime` topology.

#### Scenario: RelationTest runs from the documentation alone

- **WHEN** a developer follows the documented flow for RelationTest
- **THEN** the suite runs on both engines with the same base URL and the documented commands
