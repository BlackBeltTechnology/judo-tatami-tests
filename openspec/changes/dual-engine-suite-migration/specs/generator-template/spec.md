## MODIFIED Requirements

### Requirement: GitHub workflow generation
The module SHALL generate `build.yml` and `playwright-e2e.yml` CI/CD workflows with per-model build
jobs. The generated E2E workflow SHALL run each test actor once per rendering engine, each engine as
an independent job with its own build and dataset, and SHALL gate all Playwright models against
legacy locators.

#### Scenario: Build workflow per model
- **GIVEN** multiple models in `test-models.yaml`
- **WHEN** `github/workflows/build.yml.hbs` is rendered
- **THEN** the workflow contains a build job for each model

#### Scenario: Playwright workflow conditional on flag
- **GIVEN** a model with `playwrightTest: true` and actors with `testActor: true`
- **WHEN** `github/workflows/playwright-e2e.yml.hbs` is rendered
- **THEN** test jobs are generated only for models and actors with the flags set to true

#### Scenario: One independent job per engine and actor
- **GIVEN** a model with one or more test actors
- **WHEN** the E2E workflow is rendered
- **THEN** each test actor has one React job and one runtime job, each building its own single-engine stack
- **AND** both jobs select the same spec set and share no build output or dataset

#### Scenario: Engine jobs target the same URL
- **WHEN** the React and runtime jobs of one actor are rendered
- **THEN** both set `PLAYWRIGHT_BASE_URL` to `/{model}/{actor}`
- **AND** neither uses a `_runtime` context path

#### Scenario: Engine jobs disable retries and publish traces
- **WHEN** an engine job is rendered
- **THEN** it runs with retries disabled and uploads its report and traces

#### Scenario: No job is emitted without a test actor
- **GIVEN** a model with `playwrightTest: true` and no actor with `testActor: true`
- **WHEN** the E2E workflow is rendered
- **THEN** no test job is emitted for that model for either engine

#### Scenario: Build workflow gates every Playwright model
- **WHEN** `github/workflows/build.yml.hbs` is rendered
- **THEN** its `pull_request` locator-gate job runs `verify-no-legacy-locators.sh` over all five Playwright models
