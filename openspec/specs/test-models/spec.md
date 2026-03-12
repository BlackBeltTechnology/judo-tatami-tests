# test-models Specification

## Purpose
The test-models capability defines the YAML-based model descriptor format (`test-models.yaml`) and the 8 test domain models that serve as the integration test showreel for the JUDO platform.

## Architecture
- **test-models.yaml** — root descriptor declaring all models, their actors, and feature flags
- **models/<Name>/` directories** — each containing a `.model` file (JUDO DSL), application code, and optional E2E tests
- **Model** data class — `name` (String), `actors` (List<Actor>), `playwrightTest` (Boolean), `skipGitIgnore` (Boolean)
- **Actor** data class — `name` (String, fully qualified), `testActor` (Boolean)

## Requirements

### Requirement: Model descriptor format
The `test-models.yaml` file SHALL define models with names, actor lists, and optional feature flags.

#### Scenario: Model with E2E testing enabled
- **GIVEN** a model entry with `playwrightTest: true`
- **WHEN** the generator processes the model
- **THEN** Playwright E2E workflow jobs are generated for the model

#### Scenario: Actor with test flag
- **GIVEN** an actor entry with `testActor: true` in a model with `playwrightTest: true`
- **WHEN** the Playwright workflow is generated
- **THEN** a per-actor test job is included in the workflow

### Requirement: Model independence
Each test model SHALL be independently buildable and deployable.

#### Scenario: Build a single model
- **GIVEN** a model directory under `models/`
- **WHEN** `mvn clean install` is run in that directory with appropriate parent references
- **THEN** the model compiles, transforms (ESM→PSM, ESM→UI), and produces deployable artifacts

### Requirement: Model transformation pipeline
Each model SHALL support the full JUDO transformation pipeline: ESM→PSM for backend, ESM→UI for frontend.

#### Scenario: Backend transformation
- **GIVEN** a `.model` file containing JUDO DSL definitions
- **WHEN** the model build runs with model modules enabled
- **THEN** ESM→PSM transformation produces backend artifacts

#### Scenario: Frontend transformation
- **GIVEN** a `.model` file with actor definitions
- **WHEN** the application build runs
- **THEN** ESM→UI transformation produces React frontend code per actor

### Requirement: Sandbox isolation
The Sandbox model SHALL remain isolated from CI and Karaf features and SHALL NOT be committed to the repository.

#### Scenario: Sandbox excluded from Karaf
- **GIVEN** the Sandbox model directory exists
- **WHEN** Karaf features are assembled
- **THEN** no Sandbox feature is included

#### Scenario: Sandbox git isolation
- **WHEN** `untrack-changes.sh` is run in the Sandbox directory
- **THEN** git ignores subsequent changes to Sandbox files

### Requirement: New model addition
Adding a new test model SHALL require only YAML edits and regeneration.

#### Scenario: Add new model
- **GIVEN** a new model entry added to `test-models.yaml`
- **WHEN** `./regenerate-project.sh` is executed
- **THEN** all necessary POMs, CI jobs, Karaf features, and configuration files are generated for the new model
