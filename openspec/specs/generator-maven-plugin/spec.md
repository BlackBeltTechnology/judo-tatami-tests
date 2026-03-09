# generator-maven-plugin Specification

## Purpose
The generator Maven plugin integrates the code generation engine into the Maven build lifecycle, providing `generate` and `checksum` goals that resolve template artifacts, scan for helper classes, and delegate file generation to the engine.

## Architecture
- **AbstractTatamiTestsProjectMojo** — base class handling Maven project integration, classloader setup, artifact resolution, and archive extraction
- **TatamiTestsProjectGenerateMojo** — `@Mojo(name="generate")` at `GENERATE_RESOURCES` phase; resolves template URIs, loads helpers, delegates to `TatamiTestModelGenerator.generateToDirectory()`
- **TatamiTestsProjectCalculateChecksumMojo** — `@Mojo(name="checksum")` at `GENERATE_RESOURCES` phase; delegates to `TatamiTestModelGenerator.recalculateChecksumForDirectory()`

## Requirements

### Requirement: Template URI resolution
The plugin SHALL resolve template URIs including Maven artifact coordinates (`mvn:` protocol) and file system paths.

#### Scenario: Resolve Maven artifact URI
- **GIVEN** a URI in format `mvn:<groupId>:<artifactId>:<version>`
- **WHEN** the plugin resolves the URI
- **THEN** the Maven artifact is downloaded, extracted if necessary, and a file system directory is returned

#### Scenario: Resolve file system URI
- **GIVEN** a file system path as a URI
- **WHEN** the plugin resolves the URI
- **THEN** the path is used directly

### Requirement: Classpath scanning for helpers
The plugin SHALL scan project dependencies for classes annotated with `@TemplateHelper` and `@ContextAccessor`.

#### Scenario: Automatic helper discovery
- **GIVEN** `scanDependencies=true` and `scanPackages` containing package names
- **WHEN** the plugin initializes
- **THEN** all classes annotated with `@TemplateHelper` in the specified packages are discovered and registered

#### Scenario: Explicit helper specification
- **GIVEN** `helpers` parameter containing class names
- **WHEN** the plugin initializes
- **THEN** the specified classes are loaded and merged with scanned helpers

### Requirement: Generate goal execution
The `generate` goal SHALL load test models, build generator parameters, and delegate file generation to the engine.

#### Scenario: Full generation pipeline
- **GIVEN** configured `testModels`, `uris`, `type`, and `templateParameters`
- **WHEN** the `generate` goal executes
- **THEN** test models are loaded from YAML, template URIs are resolved, and `TatamiTestModelGenerator.generateToDirectory()` is called with assembled parameters

#### Scenario: Output directory
- **GIVEN** `destination` parameter set (default: `${project.basedir}/target/tatami-tests-project`)
- **WHEN** generation completes
- **THEN** all generated files are written to the destination directory

### Requirement: Checksum goal execution
The `checksum` goal SHALL recalculate checksums for previously generated files without regenerating content.

#### Scenario: Recalculate checksums
- **GIVEN** a destination directory with previously generated files
- **WHEN** the `checksum` goal executes
- **THEN** `TatamiTestModelGenerator.recalculateChecksumForDirectory()` is called and checksums are updated

### Requirement: Context classloader setup
The plugin SHALL configure the thread context classloader to include project dependencies and plugin dependencies.

#### Scenario: Classloader includes dependencies
- **GIVEN** a Maven project with generator-template as a plugin dependency
- **WHEN** the plugin executes
- **THEN** helper classes from the template module are loadable via the context classloader
