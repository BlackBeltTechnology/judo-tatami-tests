# JUDO Tatami Tests — Generator Maven Plugin

This Maven plugin manages and executes code generation for JUDO ESM test models. It produces text-based source files (POMs, CI workflows, shell scripts, Karaf features) from ESM model metadata using Handlebars templates.

## Requirements

- Maven 3.9.2+
- Java 21

## Architecture

```mermaid
classDiagram
    class AbstractTatamiTestsProjectMojo {
        #testModels : String
        #destination : File
        #actors : List~String~
        +resolveArtifact(uri) File
        +setupContextClassloader()
    }

    class TatamiTestsProjectGenerateMojo {
        -type : String
        -uris : List~String~
        -helpers : List~String~
        -templateParameters : Map
        -contextAccessor : String
        -scanDependencies : boolean
        -scanPackages : List~String~
        +performExecutionOnEsmParameters()
    }

    class TatamiTestsProjectCalculateChecksumMojo {
        +performExecutionOnEsmParameters()
    }

    class TatamiTestModelGenerator {
        +generateToDirectory(params) GeneratorResult
        +recalculateChecksumForDirectory(params)
        +mapTestModelParameters(params) GeneratorParameter
    }

    class TatamiTestsModelGeneratorParameter {
        -testModels : TestModels
        -generatorContext : ModelGeneratorContext
        -actorTypePredicate : Predicate
        -targetDirectoryResolver : Function
        -extraContextVariables : Map
    }

    AbstractTatamiTestsProjectMojo <|-- TatamiTestsProjectGenerateMojo
    AbstractTatamiTestsProjectMojo <|-- TatamiTestsProjectCalculateChecksumMojo
    TatamiTestsProjectGenerateMojo --> TatamiTestModelGenerator : delegates to
    TatamiTestsProjectCalculateChecksumMojo --> TatamiTestModelGenerator : delegates to
    TatamiTestModelGenerator --> TatamiTestsModelGeneratorParameter : configured by
```

## Plugin Goals

### `generate` — Generate Project Files

Reads test model definitions from YAML, resolves Handlebars templates from Maven artifacts, and generates output files.

**Default phase:** `generate-resources`

### `checksum` — Recalculate Checksums

Recalculates file checksums for previously generated files without regenerating them.

**Default phase:** `generate-resources`

## Installation

Include the plugin in your `pom.xml`:

```xml
<plugin>
    <groupId>hu.blackbelt.judo.tatami.itests</groupId>
    <artifactId>hu.blackbelt.judo.tatami.itests.generator.maven.plugin</artifactId>
    <version>${project.version}</version>
    <configuration>
        <testModels>${basedir}/test-models.yaml</testModels>
        <uris>
            <uri>mvn:hu.blackbelt.judo.tatami.itests:hu.blackbelt.judo.tatami.itests.generator.template:${project.version}</uri>
        </uris>
        <type>tatami-tests</type>
        <contextAccessor>hu.blackbelt.judo.tatami.itests.template.StoredVariableHelper</contextAccessor>
        <scanPackages>
            hu.blackbelt.judo.generator.commons,
            hu.blackbelt.judo.tatami.itests.template
        </scanPackages>
    </configuration>
    <executions>
        <execution>
            <id>generate-modules</id>
            <phase>generate-sources</phase>
            <goals>
                <goal>generate</goal>
            </goals>
        </execution>
    </executions>
    <dependencies>
        <dependency>
            <groupId>hu.blackbelt.judo.tatami.itests</groupId>
            <artifactId>hu.blackbelt.judo.tatami.itests.generator.template</artifactId>
            <version>${project.version}</version>
        </dependency>
    </dependencies>
</plugin>
```

## Configuration Parameters

| Parameter | Required | Default | Description |
|-----------|----------|---------|-------------|
| `testModels` | Yes | — | Path or URI to `test-models.yaml` |
| `type` | Yes | — | Generator descriptor name (matches `<type>.yaml` in templates) |
| `uris` | Yes | — | Template URIs (file paths or `mvn:` artifact coordinates). Loaded in reverse order — last URI takes priority |
| `destination` | No | `${project.basedir}/target/tatami-tests-project` | Output directory |
| `helpers` | No | — | Additional helper class names to load |
| `contextAccessor` | No | — | Context accessor class for binding template context |
| `scanDependencies` | No | `true` | Scan classpath for `@TemplateHelper` and `@ContextAccessor` classes |
| `scanPackages` | No | — | Packages to scan for helper classes |
| `templateParameters` | No | — | Key-value pairs passed to templates |
| `actors` | No | all | Comma-separated fully qualified actor names to generate |
| `validateChecksum` | No | `false` | Validate checksums of generated files |

## Template URI Format

URIs support both file paths and Maven artifact coordinates:

```
mvn:<groupId>:<artifactId>[:<extension>[:<classifier>]]:<version>[!path/in/archive]
```

Templates are loaded in **reverse order** — the last URI in the list takes highest priority. This enables a layered override mechanism where custom templates can extend or replace base templates.

## Generation Flow

```mermaid
sequenceDiagram
    participant Maven
    participant Mojo as GenerateMojo
    participant Engine as TatamiTestModelGenerator
    participant Templates as Handlebars + SpEL

    Maven->>Mojo: execute (generate-resources phase)
    Mojo->>Mojo: Resolve template URIs to directories
    Mojo->>Mojo: Scan classpath for helpers
    Mojo->>Mojo: Load test-models.yaml
    Mojo->>Engine: generateToDirectory(params)
    Engine->>Templates: Load tatami-tests.yaml registry
    loop For each template entry
        Engine->>Templates: Evaluate factoryExpression (SpEL)
        Templates-->>Engine: Collection of context objects
        loop For each context object
            Engine->>Templates: Evaluate pathExpression (SpEL)
            Engine->>Templates: Render Handlebars template
            Templates-->>Engine: Generated file content
        end
    end
    Engine-->>Mojo: GeneratorResult with checksums
```

## Template Override Mechanism

Templates support layered overrides for customization:

1. **Decoration**: Create `<templateName>.override.hbs` — the original template can be included using standard Handlebars fragment syntax
2. **Replacement**: Redefine a template entry by `name` in an override YAML — all original properties are replaced
3. **Exclusion**: Set `exclude: true` on a template entry to remove it from generation

## Ignoring Generated Files

To prevent the generator from overwriting hand-edited files, add glob patterns to `.generator-ignore` (same syntax as `.gitignore`):

```
playwright/helpers/ApiHelper.ts
playwright/helpers/TableHelper.ts
```

## Helper Classes

Helper classes provide utility methods available in both Handlebars templates and Spring EL expressions.

**ModelHelper** — String transformation utilities:
- `pathName(name)` — converts qualified names to file path format (camelCase → snake_case, lowercase)
- `urlName(name)` — converts to URL path format (separators → `/`)
- `envName(name)` — converts to environment variable format (UPPER_CASE)

**StoredVariableHelper** — ThreadLocal context accessor providing module generation flags:
- `generateModelModule`, `generateSdkModule`, `generateApplicationModule`
- `generateRestModule`, `generateFrontendModule`, `generateE2EModule`
- `generateDockerModule`, `generateKarafModule`, `generateSchemaModule`
- `debugPrint`, `generateOptionalTypes`, `generatePayloadValidator`

Custom helpers must be annotated with `@TemplateHelper`. If a helper implements `com.github.jknack.handlebars.ValueResolver`, it is automatically registered as a Handlebars value resolver.
