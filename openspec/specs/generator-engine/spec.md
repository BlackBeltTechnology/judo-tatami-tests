# generator-engine Specification

## Purpose
The generator engine orchestrates code generation by loading test model descriptors from YAML, managing Handlebars template execution with Spring EL expressions, and producing generated files with parallel processing and checksum tracking.

## Architecture
- **TatamiTestModelGenerator** — main orchestrator that bridges Tatami-specific parameters to the generic `ModelGenerator` from `judo-generator-commons`
- **TatamiTestsModelGeneratorParameter** — Lombok `@Builder` parameter object encapsulating test models, generator context, predicates, target directories, and extra variables
- **TestModels** — YAML loader that deserializes `test-models.yaml` into a list of `Model` objects using Jackson
- **Model** — data class with `name`, `actors` list, `playwrightTest` flag, and `skipGitIgnore` flag
- **Actor** — data class with `name` and `testActor` flag

## Requirements

### Requirement: YAML model loading
The engine SHALL load test model definitions from a YAML file into `TestModels` objects.

#### Scenario: Load valid test-models.yaml
- **GIVEN** a YAML file containing a `models` array with model entries
- **WHEN** `TestModels.loadYamlURL()` is called with the file URL
- **THEN** a `TestModels` object is returned containing all models with their actors and flags

#### Scenario: Model with actors and flags
- **GIVEN** a YAML model entry with `name`, `actors` list, and `playwrightTest: true`
- **WHEN** the YAML is deserialized
- **THEN** the `Model` object contains the correct name, actor list, and `playwrightTest` flag value

### Requirement: Template-based file generation
The engine SHALL generate files by evaluating SpEL factory/path expressions and rendering Handlebars templates for each context object.

#### Scenario: Generate per-model files
- **GIVEN** a template with `factoryExpression: "#model.models"` and `pathExpression: "'/models/' + #self.name + '/pom.xml'"`
- **WHEN** `generateToDirectory()` is called
- **THEN** one file is generated per model at the path `models/<modelName>/pom.xml`

#### Scenario: Actor-type-based generation
- **GIVEN** a template with `actorTypeBased: true`
- **WHEN** generation is executed
- **THEN** the template is rendered once per actor with `actorType` set in the context

### Requirement: Parallel execution
The engine SHALL process templates in parallel using `CompletableFuture` for performance.

#### Scenario: Multiple templates processed concurrently
- **GIVEN** multiple template entries in the YAML registry
- **WHEN** `generateToDirectory()` is called
- **THEN** templates are processed concurrently and all generated files are collected into a single `GeneratorResult`

### Requirement: Checksum tracking
The engine SHALL generate and validate checksums for output files to detect manual modifications.

#### Scenario: Checksum generation
- **WHEN** a file is generated
- **THEN** a corresponding checksum is stored alongside it

#### Scenario: Checksum recalculation
- **GIVEN** a directory of previously generated files
- **WHEN** `recalculateChecksumForDirectory()` is called
- **THEN** checksums are recalculated for all files without regenerating content

### Requirement: Parameter mapping
The engine SHALL map Tatami-specific `TatamiTestsModelGeneratorParameter` to generic `GeneratorParameter<Actor>` for the commons generator.

#### Scenario: Map test model parameters
- **GIVEN** a `TatamiTestsModelGeneratorParameter` with test models, context, and extra variables
- **WHEN** `mapTestModelParameters()` is called
- **THEN** a `GeneratorParameter<Actor>` is returned with models as context root and actors as iteration subjects
