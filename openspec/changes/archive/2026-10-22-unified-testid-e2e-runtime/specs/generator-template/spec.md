## MODIFIED Requirements

### Requirement: GitHub workflow generation
The module SHALL generate `build.yml` and `playwright-e2e.yml` CI/CD workflows with per-model
build jobs and, for Playwright-enabled models, a runtime-target E2E execution job driven by
`PLAYWRIGHT_BASE_URL` with retries disabled and report/trace artifact upload.

#### Scenario: Build workflow per model
- **GIVEN** multiple models in `test-models.yaml`
- **WHEN** `github/workflows/build.yml.hbs` is rendered
- **THEN** the workflow contains a build job for each model

#### Scenario: Playwright workflow conditional on flag
- **GIVEN** a model with `playwrightTest: true` and actors with `testActor: true`
- **WHEN** `github/workflows/playwright-e2e.yml.hbs` is rendered
- **THEN** test jobs are generated only for models and actors with the flags set to true

#### Scenario: Runtime Playwright target
- **GIVEN** a model with `playwrightTest: true` and actors with `testActor: true`
- **WHEN** `github/workflows/playwright-e2e.yml.hbs` is rendered
- **THEN** the generated runtime job targets the frontend-runtime actor via `PLAYWRIGHT_BASE_URL`
- **AND** the job runs the same checked-in spec files with retries disabled
- **AND** the job does not create or select a duplicate runtime-only spec tree

#### Scenario: Runtime report retention
- **WHEN** a runtime Playwright job fails
- **THEN** the workflow uploads the model and actor's Playwright report and trace artifacts

## ADDED Requirements

### Requirement: Generated target-aware E2E harness
Tatami generation SHALL produce a target-aware Playwright configuration and shared selector
helpers for every actor marked `testActor: true`, pin the exact `@judo/test-ids` version, and
protect the checked-in test sources and custom helpers across regeneration via `.generator-ignore`.

#### Scenario: Generate harness for a test actor
- **GIVEN** a model with `playwrightTest: true` and an actor with `testActor: true`
- **WHEN** the Tatami project files are generated
- **THEN** the actor receives the target-aware Playwright config and the shared selector helper implementation
- **AND** the generated E2E package pins the exact `@judo/test-ids` version used by the runtime actor
- **AND** the actor-specific model and API paths are rendered as metadata

#### Scenario: Regeneration protection
- **WHEN** the fullstack E2E generation runs Tatami generation
- **THEN** `.generator-ignore` protects the target-aware config and custom helpers
- **AND** existing migrated spec files remain unchanged

#### Scenario: Multiple test actors each receive a harness without duplication
- **GIVEN** a model with `playwrightTest: true` and more than one actor marked `testActor: true`
- **WHEN** the Tatami project files are generated
- **THEN** each `testActor` receives its own target-aware config and API metadata
- **AND** the shared checked-in spec files are not copied or duplicated per actor

#### Scenario: Playwright-enabled model with no test actor emits no harness or job
- **GIVEN** a model with `playwrightTest: true` and zero actors marked `testActor: true`
- **WHEN** the Tatami project files and the `playwright-e2e.yml` workflow are generated
- **THEN** no target-aware harness is emitted for that model
- **AND** no empty or non-runnable runtime Playwright job is generated for it
