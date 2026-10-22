## MODIFIED Requirements

### Requirement: GitHub workflow generation
The module SHALL generate `build.yml` and `playwright-e2e.yml` CI/CD workflows with per-model build
jobs. The generated E2E workflow SHALL express the rendering engine as an explicit target of a test
job, so a model's specs can be executed against either engine without duplicating the spec selection.

#### Scenario: Build workflow per model
- **GIVEN** multiple models in `test-models.yaml`
- **WHEN** `github/workflows/build.yml.hbs` is rendered
- **THEN** the workflow contains a build job for each model

#### Scenario: Playwright workflow conditional on flag
- **GIVEN** a model with `playwrightTest: true` and actors with `testActor: true`
- **WHEN** `github/workflows/playwright-e2e.yml.hbs` is rendered
- **THEN** test jobs are generated only for models and actors with the flags set to true

#### Scenario: Engine is an explicit job target
- **GIVEN** a model whose actors are enabled for Playwright testing
- **WHEN** the E2E workflow is rendered
- **THEN** each engine's execution is expressed as its own job target with its own base URL
- **AND** both engines select the same spec set for that actor
- **AND** no engine-only spec tree is created or selected

#### Scenario: Engine jobs disable retries and publish traces
- **WHEN** an engine's test job is rendered
- **THEN** it runs with retries disabled
- **AND** it uploads its report and retained traces for per-engine triage

#### Scenario: Engine jobs target the same URL

- **WHEN** the React and the runtime job of one actor are rendered
- **THEN** both set `PLAYWRIGHT_BASE_URL` to `/{model}/{actor}`
- **AND** neither job uses a `_runtime` context path

#### Scenario: Build workflow gates legacy locators

- **WHEN** `github/workflows/build.yml.hbs` is rendered
- **THEN** it contains a `pull_request`-triggered job that runs `verify-no-legacy-locators.sh` on the declared-clean models before generation

#### Scenario: No job is emitted without a test actor
- **GIVEN** a model with `playwrightTest: true` and no actor with `testActor: true`
- **WHEN** the E2E workflow is rendered
- **THEN** no test job is emitted for that model for either engine
