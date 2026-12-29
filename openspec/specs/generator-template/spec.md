# generator-template Specification

## Purpose
The generator template module provides Handlebars templates and helper classes that produce Maven POMs, GitHub Actions workflows, Karaf feature definitions, shell scripts, and configuration files from test model metadata.

## Architecture
- **tatami-tests.yaml** — template registry with 9+ entries mapping template names to `.hbs` files and SpEL expressions
- **Handlebars templates** (15 `.hbs` files) — produce all generated project files
- **ModelHelper** — `@TemplateHelper` class providing name transformation utilities (`pathName`, `urlName`, `envName`)
- **StoredVariableHelper** — `@ContextAccessor` class managing ThreadLocal template context with module generation flags

## Requirements

### Requirement: Template registry definition
The module SHALL define a `tatami-tests.yaml` registry that maps template names to Handlebars files, SpEL factory expressions, and path expressions.

#### Scenario: Template entry structure
- **GIVEN** a template entry in `tatami-tests.yaml`
- **WHEN** the registry is loaded
- **THEN** each entry contains `name`, `pathExpression`, `templateName`, and `factoryExpression` fields

#### Scenario: Static file copy
- **GIVEN** a template entry with `copy: true`
- **WHEN** generation is executed
- **THEN** the template file is copied as-is without Handlebars rendering

### Requirement: Per-model POM generation
The module SHALL generate a `pom.xml` for each test model with correct plugin configurations, profiles, and dependency versions.

#### Scenario: Model POM generation
- **GIVEN** a model entry in `test-models.yaml`
- **WHEN** the `models/model/pom.xml.hbs` template is rendered
- **THEN** a `models/<modelName>/pom.xml` is produced with `build-application` and `generate-application` profiles

### Requirement: GitHub workflow generation
The module SHALL generate `build.yml` and `playwright-e2e.yml` CI/CD workflows with per-model build jobs.

#### Scenario: Build workflow per model
- **GIVEN** multiple models in `test-models.yaml`
- **WHEN** `github/workflows/build.yml.hbs` is rendered
- **THEN** the workflow contains a build job for each model

#### Scenario: Playwright workflow conditional on flag
- **GIVEN** a model with `playwrightTest: true` and actors with `testActor: true`
- **WHEN** `github/workflows/playwright-e2e.yml.hbs` is rendered
- **THEN** test jobs are generated only for models and actors with the flags set to true

### Requirement: Karaf feature generation
The module SHALL generate Karaf feature XML with per-model features and a `tatami-tests-all` aggregate.

#### Scenario: Feature XML structure
- **GIVEN** multiple models in `test-models.yaml`
- **WHEN** `karaf-features/src/main/feature/feature.xml.hbs` is rendered
- **THEN** the XML contains `tatami-tests-prototype` base feature, per-model features with one frontend bundle per actor (named with the Maven property `${frontendType}`), and `tatami-tests-all` aggregate

### Requirement: Name transformation helpers
`ModelHelper` SHALL provide correct name transformations for file paths, URLs, and environment variables.

#### Scenario: pathName transformation
- **GIVEN** a fully qualified name like `"MyModel::SomeActor"`
- **WHEN** `pathName()` is called
- **THEN** the result is lowercase snake_case with separators replaced by underscores (e.g., `my_model__some_actor`)

#### Scenario: envName transformation
- **GIVEN** a fully qualified name
- **WHEN** `envName()` is called
- **THEN** the result is UPPER_CASE with separators replaced by underscores

### Requirement: ThreadLocal context management
`StoredVariableHelper` SHALL provide thread-safe access to template context variables and module generation flags.

#### Scenario: Module generation flags default values
- **WHEN** `StoredVariableHelper` is accessed without explicit configuration
- **THEN** default values are returned (e.g., `generateModelModule=true`, `generateE2EModule=false`)

#### Scenario: Context binding
- **GIVEN** a `Map<String, ?>` context from the generator
- **WHEN** `bindContext()` is called
- **THEN** the context is stored in ThreadLocal and accessible via getter methods
