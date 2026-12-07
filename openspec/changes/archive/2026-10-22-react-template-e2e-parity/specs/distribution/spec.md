## MODIFIED Requirements

### Requirement: Karaf feature aggregation

The distribution SHALL produce a Karaf feature XML containing features for every model and actor. A
model's feature SHALL carry the actor bundles of exactly the rendering engine the build declared, and
the same source tree SHALL be able to produce a separate assembly per engine.

#### Scenario: Per-model features

- **GIVEN** 8 models defined in `test-models.yaml`
- **WHEN** `karaf-features` is built
- **THEN** the feature XML contains 8 model-specific features (e.g., `tatami-tests-ActionGroupTest`)

#### Scenario: Aggregate feature

- **WHEN** `karaf-features` is built
- **THEN** a `tatami-tests-all` feature is produced that includes all individual model features

#### Scenario: Per-actor React bundles

- **GIVEN** a model with multiple actors
- **WHEN** the feature XML is generated
- **THEN** each actor's React frontend is listed as a bundle in the model's feature

#### Scenario: The feature carries only the declared engine

- **GIVEN** a build that declares the frontend-runtime engine
- **WHEN** the model's feature XML is generated
- **THEN** each actor's runtime frontend is listed as a bundle in the model's feature
- **AND** no React frontend bundle is referenced

#### Scenario: Each engine yields its own assembly

- **GIVEN** one source tree
- **WHEN** the distribution is built once per engine, each declaring its own frontend target
- **THEN** each build produces an assembly whose features reference only that engine's frontend bundles
- **AND** neither assembly contains a bundle belonging to the other engine

#### Scenario: A partial install fails loudly

- **GIVEN** an assembly for one engine
- **WHEN** an actor's frontend bundle fails to install
- **THEN** the failure is surfaced rather than leaving a silently half-served actor
