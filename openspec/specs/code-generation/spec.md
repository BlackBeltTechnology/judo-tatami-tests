# Feature: Code Generation Pipeline

## Overview

The code generation pipeline is the infrastructure that produces Maven project scaffolding, configuration files, build scripts, CI/CD workflows, and Karaf feature definitions from a central model registry (`test-models.yaml`). It uses a Handlebars template engine wrapped in a Maven plugin, driven by a YAML descriptor that defines iteration and output paths.

## Behaviors

### Pipeline Flow

```
test-models.yaml (input)
        │
        ▼
┌──────────────────────────────────┐
│   generator-engine               │
│   (Java: reads YAML, builds     │
│    Handlebars + SpEL contexts)   │
└──────────┬───────────────────────┘
           │
           ▼
┌──────────────────────────────────┐
│   generator-maven-plugin         │
│   (Maven Mojo: orchestrates     │
│    template resolution + exec)   │
└──────────┬───────────────────────┘
           │
           ▼
┌──────────────────────────────────┐
│   generator-template             │
│   (Handlebars .hbs templates    │
│    + helper classes)             │
└──────────┬───────────────────────┘
           │
           ▼
target/tatami-tests-project/  (output)
        │
        ▼  (cp -rf)
Working tree (committed generated files)
```

### Input: test-models.yaml

The central registry defining all test models:

```yaml
models:
  - name: ActionGroupTest
    actors:
      - name: ActionGroupTest::God::God
        testActor: true
    playwrightTest: true
```

Each model has:
- `name` (String) — model identifier
- `actors` (List) — actors with FQN names and optional `testActor` flag
- `playwrightTest` (Boolean) — enables E2E test CI job generation
- `skipGitIgnore` (Boolean) — skips .gitignore generation

### Generator Engine

- **Core class**: `TatamiTestModelGenerator` — the main orchestrator.
- **Model classes**: `TestModels` (container), `Model` (individual model), `Actor` (actor within model).
- **YAML loading**: `TestModels.loadYamlURL()` parses test-models.yaml via Jackson.
- **Context building**: For each template, builds two contexts:
  - **Handlebars context**: Variables `$actors`, `$self`, `$model`, `$template`, plus all Maven properties.
  - **Spring Expression Language context**: Same variables accessible via SpEL for `factoryExpression` and `pathExpression` evaluation.
- **Iteration modes**:
  - **Per-model**: Template is rendered once per model (e.g., pom.xml per model).
  - **Per-actor**: Template is rendered once per actor (for actor-type-based templates).
  - **Once**: Template is rendered once over the entire TestModels collection (e.g., parent pom.xml).
- **Concurrent generation**: Each file is generated as a `CompletableFuture` for parallel execution.

### Generator Maven Plugin

- **Mojo**: `AbstractTatamiTestsProjectMojo` and `TatamiTestsProjectGenerateMojo`.
- **Configuration**:
  - `testModels`: Path to test-models.yaml
  - `uris`: Maven artifact coordinates for the template JAR
  - `type`: `tatami-tests` (selects the template descriptor)
  - `contextAccessor`: Class name for template variable access
  - `templateParameters`: Additional variables (e.g., `debugPrint`)

### Template Descriptor

`tatami-tests.yaml` in the template JAR defines 11 template entries:

| # | Template | Iteration | Output Path | Purpose |
|---|---|---|---|---|
| 1 | `models/pom.xml.hbs` | Once (TestModels) | `models/pom.xml` | Parent POM listing all model submodules |
| 2 | `models/model/pom.xml.hbs` | Per Model | `models/{name}/pom.xml` | Per-model POM with ESM generator config |
| 3 | `models/model/gitignore.hbs` | Per Model (filtered) | `models/{name}/.gitignore` | Model .gitignore with E2E test exceptions |
| 4 | `karaf-features/feature.xml.hbs` | Once | `karaf-features/.../feature.xml` | OSGi feature descriptor for all models |
| 5 | `karaf-features/pom.xml.hbs` | Once | `karaf-features/pom.xml` | Karaf features module POM |
| 6 | `github/workflows/build.yml.hbs` | Once | `.github/workflows/build.yml` | CI build workflow with per-model jobs |
| 7 | `github/workflows/playwright-e2e.yml.hbs` | Once | `.github/workflows/playwright-e2e.yml` | E2E test CI workflow |
| 8 | `sdkmanrc` | Per Model (copy) | `models/{name}/.sdkmanrc` | SDK version pinning (static copy) |
| 9 | `models/model/judo.sh.hbs` | Per Model | `models/{name}/judo.sh` | Developer CLI script (~1187 lines) |
| 10 | `models/model/judo.properties.hbs` | Per Model | `models/{name}/judo.properties` | Model config (app_name, dbtype, ports) |
| 11 | `models/model/judo-karaf.env.hbs` | Per Model | `models/{name}/judo-karaf.env` | Karaf environment variables |

### Template Helpers

#### ModelHelper

| Helper | Signature | Description |
|---|---|---|
| `string` | `string(str) → str` | Pass-through; escapes `${}` in GitHub Actions YAML |
| `pathName` | `pathName(fqName) → str` | FQN to filesystem path: `Foo::Bar::Baz` → `foo__bar__baz` |
| `urlName` | `urlName(fqName) → str` | FQN to URL path: `Foo::Bar` → `Foo/Bar` |
| `envName` | `envName(fqName) → str` | FQN to env var: `Foo::Bar` → `FOO_BAR` |
| `generateGitIgnore` | `generateGitIgnore(models) → models` | Filters out models with `skipGitIgnore=true` |

#### StoredVariableHelper (ThreadLocal Context Accessor)

Controls which Maven modules are generated:

| Helper | Default | Controls |
|---|---|---|
| `shouldGenerateModelModule()` | `true` | Model module inclusion |
| `shouldGenerateSdkModule()` | `true` | SDK module |
| `shouldGenerateApplicationModule()` | `true` | Application module |
| `shouldGenerateRestModule()` | `true` | REST module |
| `shouldGenerateInternalModule()` | `true` | Internal module |
| `shouldGenerateFrontendModule()` | `true` | Frontend module |
| `shouldGenerateE2EModule()` | `false` | E2E module |
| `shouldGenerateDockerModule()` | `true` | Docker module |
| `shouldGenerateInterceptorModule()` | `true` | Interceptor module |
| `shouldGenerateSchemaModule()` | `true` | Schema module |
| `shouldGenerateKarafModule()` | `true` | Karaf module |
| `shouldGenerateLauncherModule()` | `false` | Launcher module |

Additional accessors: `getApiPrefixLocal()`, `isGenerateOptionalTypes()`, `isGeneratePayloadValidator()`, `isDebugPrint()`.

### Build Invocation

Two-step process via `regenerate-project.sh`:

```bash
# Step 1: Compile the generator toolchain
mvnd -DgeneratorCompile=true clean install

# Step 2: Run generation against test-models.yaml
mvnd -DmodulesGeneration=true install

# Step 3: Copy generated files to working tree
cp -rf ./target/tatami-tests-project/* ./
cp -rf ./target/tatami-tests-project/.github/* ./.github/
```

### Key Generated Artifacts

#### Per-Model POM (`models/model/pom.xml.hbs`)
- Configures `judo-esm-generator-maven-plugin` to generate the full application stack from the `.model` file.
- References the model name via `{{self.name}}`.

#### judo.sh (`models/model/judo.sh.hbs`)
- ~1187-line developer CLI script.
- Commands: `build`, `start`, `stop`, `clean`, `prune`, `generate`, `update`, `dump`, `import`, `reckless`, `schema-upgrade`, `status`.
- Uses Handlebars expressions for Docker image tags and conditional interceptor module generation.

#### Karaf Feature XML (`karaf-features/feature.xml.hbs`)
- Generates a `tatami-tests-{model}` feature per model.
- Each feature includes bundles: model, rest, sdk, internal, app, and one frontend bundle per actor, selected by the Maven property `${frontendType}` (`react` by default).
- A `tatami-tests-all` umbrella feature includes all model features.

#### GitHub Workflows
- **build.yml**: Generates `prepare` job + one `build_model_{name}` job per model + `dist` job.
- **playwright-e2e.yml**: Only models with `playwrightTest: true` get CI jobs. Each job runs tests for actors with `testActor: true`.

### .generator-ignore Pattern

Files listed in `.generator-ignore` are excluded from regeneration. This protects:
- Custom Playwright test helpers (`ApiHelper.ts`, `TableHelper.ts`)
- Custom Java operations in `app/`
- Hand-edited configuration

## Relation to Domain Model

- **test-models.yaml**: The sole input that drives all generation. Adding a new model to this file (and running `regenerate-project.sh`) scaffolds the entire project structure.
- **ESM Model**: The `.model` file under each model directory is NOT generated by this pipeline — it's authored separately. This pipeline generates the Maven build infrastructure around it.
- **Application generation**: The actual application code (backend Java, frontend React) is generated by the `judo-tatami-workflow-maven-plugin` during `mvn install`, not by this template pipeline.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| *No automated tests* | generator-engine, generator-template, generator-maven-plugin | 0 | **Infrastructure code** — verified by successful project builds, not by unit or E2E tests |

## Gaps & Notes

- **No unit tests**: The generator engine, maven plugin, and templates have no unit tests. Correctness is verified by the fact that generated projects build and run successfully.
- **Template correctness**: If a template produces invalid Maven XML or GitHub workflow YAML, the error is caught during the downstream build, not during generation.
- **Adding new models**: The process for adding a new model is: (1) create the `.model` file, (2) add entry to `test-models.yaml`, (3) run `regenerate-project.sh`, (4) commit generated files.
- **Generated files committed**: Generated files are checked into the repository as living artifacts. This means PRs can diff generated output changes.
