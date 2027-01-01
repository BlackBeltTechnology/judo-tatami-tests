# distribution Specification

## Purpose
The distribution capability assembles all test model applications into an Apache Karaf offline distribution and Docker image for deployment and testing.

## Architecture
- **karaf-features/** — generates Karaf feature XML from model/actor metadata; produces `tatami-tests-prototype` base feature, per-model features with one frontend bundle per actor (selected by `frontendType`), and `tatami-tests-all` aggregate
- **karaf-offline/** — assembles a complete offline Karaf distribution using `karaf-maven-plugin:assembly`
- **docker/** — produces a Docker image (`hu.blackbelt.judo.tatami.itests`) containing the offline Karaf distribution

## Requirements

### Requirement: Karaf feature aggregation
The distribution SHALL produce a Karaf feature XML containing features for every model and actor.

#### Scenario: Per-model features
- **GIVEN** 8 models defined in `test-models.yaml`
- **WHEN** `karaf-features` is built
- **THEN** the feature XML contains 8 model-specific features (e.g., `tatami-tests-ActionGroupTest`)

#### Scenario: Aggregate feature
- **WHEN** `karaf-features` is built
- **THEN** a `tatami-tests-all` feature is produced that includes all individual model features

#### Scenario: Per-actor frontend bundle
- **GIVEN** a model with multiple actors
- **WHEN** the feature XML is generated
- **THEN** the model's feature lists exactly one frontend bundle for each actor
- **AND** the bundle name contains the Maven property `${frontendType}`

### Requirement: One frontend per combined distribution
The combined Karaf distribution SHALL contain exactly one frontend bundle for each actor: the one selected by `frontendType`. When `frontendType` is not set, the selection SHALL be `react`.

#### Scenario: Default build
- **WHEN** the combined Karaf feature is built without `frontendType`
- **THEN** every actor is listed with its React bundle
- **AND** no runtime frontend bundle is listed

#### Scenario: Runtime build
- **WHEN** the combined Karaf feature is built with `frontendType=runtime`
- **THEN** every actor is listed with its runtime bundle
- **AND** no React frontend bundle is listed

#### Scenario: Selected frontend was not built
- **GIVEN** the frontend bundles of the selected `frontendType` are not available
- **WHEN** the offline Karaf distribution is built
- **THEN** the build fails and names the missing artifact

### Requirement: CI names the frontend it tests
The Playwright workflow SHALL name the frontend that CI builds and deploys in its job names, test step names and report names.

#### Scenario: Reading a CI result
- **GIVEN** CI builds and deploys the React frontend
- **WHEN** a developer opens a Playwright run
- **THEN** the jobs and reports are labelled React
- **AND** none of them is labelled runtime

### Requirement: Offline Karaf assembly
The offline distribution SHALL contain all required bundles, configurations, and features for air-gapped deployment.

#### Scenario: Build offline distribution
- **GIVEN** all model artifacts and Karaf features are built
- **WHEN** `mvn install -Ddist=true` is run
- **THEN** `karaf-offline` produces a self-contained Karaf distribution

### Requirement: Docker image
The Docker module SHALL produce a container image with the offline Karaf distribution.

#### Scenario: Build Docker image
- **GIVEN** the offline Karaf distribution is built
- **WHEN** `docker` module is built
- **THEN** a Docker image tagged `hu.blackbelt.judo.tatami.itests` is produced

#### Scenario: Docker runtime configuration
- **GIVEN** a running Docker container
- **WHEN** environment variables `JUDO_PLATFORM_KEYCLOAK_AUTH_SERVER_URL` and `JUDO_PLATFORM_KEYCLOAK_DEFAULT_PASSWORD_POLICY` are set
- **THEN** the Karaf runtime connects to the specified Keycloak server with the given password policy

### Requirement: Application access
All deployed test applications SHALL be accessible via HTTP on port 8181.

#### Scenario: Access test application
- **GIVEN** the Karaf runtime is started with all features
- **WHEN** a browser navigates to `http://localhost:8181/<ModelName>/<actor-path>`
- **THEN** the frontend selected by `frontendType` for that actor is served

### Requirement: Distribution SHALL run on Karaf 4.5
The generated `karaf-features` module and the `karaf-offline` module SHALL only use features that exist for Karaf 4.5, and SHALL contain every bundle the generated applications need, so that the offline distribution of all test models resolves and starts.

#### Scenario: Features of Karaf 4.4 are not used
- **WHEN** `karaf-features/src/main/feature/feature.xml` is generated
- **THEN** it does not contain the feature `pax-cdi-weld`
- **AND** Spring comes from the `features-spring-legacy` repository of `judo-platform-karaf-features`, not from the `spring-legacy` repository of Karaf

#### Scenario: Generated REST code uses Jakarta
- **WHEN** the applications of the test models are generated
- **THEN** their REST sources use `jakarta.ws.rs` and contain no `javax.ws.rs`

#### Scenario: Old JAXB is not offered by the system bundle
- **WHEN** the offline distribution is built with `-Ddist=true`
- **THEN** its `etc/jre.properties` does not list the `javax.xml.bind` packages

#### Scenario: Offline distribution starts
- **WHEN** the offline distribution is started with a Keycloak server
- **THEN** all test applications start and `/system/health` reports no failed check
- **AND** Log4j accepts `etc/org.ops4j.pax.logging.cfg` and `data/log/karaf.log` contains the messages of the bundles
