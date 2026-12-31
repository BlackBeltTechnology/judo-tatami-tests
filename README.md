# JUDO Tatami Tests

The goal of this project is to execute small domain models as a "showreel" for testing purposes. Each model demonstrates specific JUDO platform capabilities — CRUD operations, relations, action groups, operation parameters, recursive structures, and more. The project is **highly generative**: most configuration files (POMs, CI workflows, Karaf features, shell scripts) are produced by a code generator from Handlebars templates and `test-models.yaml`. Hand-editing generated files is almost always wrong — edit templates or model definitions instead.

## Requirements

- **Java 21** (Zulu 21.0.4 via SDKMAN)
- **Maven** through the project wrapper `./mvnw` (never a bare `mvn`); the build scripts and `judo.sh` use **mvnd** by default (`JUDO_MVN` unset, via SDKMAN; falls back to `./mvnw` with a notice when mvnd is missing), `JUDO_MVN=mvnw` selects `./mvnw`
- **JVM heap**: 3 GB minimum (configured in `.mvn/jvm.config`)
- ~1 GB RAM per parallel build thread (8 cores → 8 GB needed)

## Project Structure

```mermaid
graph TD
    subgraph Generator["Code Generator"]
        GE[generator-engine]
        GT[generator-template]
        GMP[generator-maven-plugin]
        GO[generator-overrides]
    end

    subgraph Models["Test Models"]
        AGT[ActionGroupTest]
        AST[ApplicationSelectionTest]
        CLT[CardsAndLabelsTest]
        CRUD[CRUDActionsTest]
        DT[DebateTest]
        OPT[OperationParametersTest]
        RT[RelationTest]
        SOM[SimpleOrderManagement]
        SB[Sandbox]
    end

    subgraph Distribution["Distribution"]
        KF[karaf-features]
        KO[karaf-offline]
        DK[docker]
    end

    GMP --> GE
    GMP --> GT
    GT -.->|overrides| GO
    GMP -->|generates config for| Models
    Models --> KF
    KF --> KO
    KO --> DK
```

| Directory | Purpose |
|-----------|---------|
| `generator-engine/` | Java + Epsilon orchestration engine that reads YAML model descriptors and drives template execution |
| `generator-template/` | Handlebars `.hbs` templates and YAML template registry (`tatami-tests.yaml`) |
| `generator-maven-plugin/` | Maven plugin wrapper exposing `generate` and `checksum` goals |
| `generator-overrides/` | Custom template overrides layered on top of base templates |
| `models/` | 8 test domain models + Sandbox, each independently deployable |
| `karaf-features/` | Aggregated Apache Karaf OSGi feature definitions |
| `karaf-offline/` | Offline Karaf distribution assembly |
| `docker/` | Docker image assembly |

Each model under `models/` contains:
- A `.model` file (JUDO domain definition in JUDO DSL)
- `application/` — generated backend + frontend code
- `application/e2e/` — Playwright end-to-end tests (when enabled)

## Building

### Quick Start

```bash
# Full parallel build (recommended)
./full-build-parallel.sh

# Standard Maven build
./mvnw clean install

# Run tests only
./mvnw clean test
```

### Build Phases

The full build pipeline has six sequential phases (each internally parallelized: mvnd is the default Maven of the scripts, `JUDO_MVN=mvnw` uses `./mvnw` instead):

```mermaid
flowchart LR
    A[Clean] --> B[Generate Project Sources]
    B --> C[Model Build\nESM → PSM]
    C --> D[Clean Application Modules]
    D --> E[Backend + Frontend\nModel Transformation]
    E --> F[Frontend App\nCompilation]
    F --> G[Aggregated\nKaraf Assembly]
```

1. **Clean** — `./mvnw clean`
2. **Generate project source codes** — compile with `-DgenerateProject=true`
3. **Model build (ESM→PSM)** — `./mvnw install -Dmodels=true -DmodelModules=true`
4. **Backend/frontend model transformation** — ESM→UI, PSM→backend
5. **Frontend compilation** — React app build per actor
6. **Karaf assembly** — `./mvnw install -Ddist=true`

### Selective Builds

```bash
# Build generator components only
./mvnw clean install -DgeneratorCompile=true

# Build model modules only
./mvnw clean install -Dmodels=true -DmodelModules=true

# Build distribution (Karaf + Docker)
./mvnw clean install -Ddist=true

# Regenerate all project configs from templates
./regenerate-project.sh

# Frontend dev server (inside an application's frontend directory)
./mvnw install -DskipDist -DrunServer
# Then open http://localhost:5555
```

### Build Switches

All switches are passed as `-D` flags to Maven.

**Project-level switches:**

| Switch | Effect |
|--------|--------|
| `skipTestsDist` | Skip Karaf and Docker creation |
| `skipApplicationModules` | Skip generated application builds |
| `skipModelModules` | Skip model project compilation |
| `skipGeneratorCompile` | Skip generator compilation |
| `skipModulesGeneration` | Skip project regeneration |

**Model-level switches** (only when `skipModelModules` is not set):

| Switch | Effect |
|--------|--------|
| `skipModels` | Skip model artifact creation |
| `generateProject` | Activate project generation (not on by default) |

**Application-level switches:**

| Switch | Effect |
|--------|--------|
| `skipBackendModels` | Skip backend model creation |
| `skipSchema` | Skip schema evolution |
| `skipFrontend` | Skip all frontend compilation |
| `skipFrontendModel` | Skip UI model building |
| `skipKaraf` | Skip Karaf assembly per application |
| `skipDocker` | Skip Docker image creation |
| `skipDist` | Skip web build in actor frontend projects |
| `runServer` | Start frontend dev server (use with `-DskipDist`) |

## Code Generation Pipeline

The project uses a three-layer code generation system:

```mermaid
flowchart TD
    YAML[test-models.yaml\nModel definitions] --> Engine
    TReg[tatami-tests.yaml\nTemplate registry] --> Engine
    Templates[Handlebars .hbs templates] --> Engine

    subgraph Engine["Generator Engine"]
        direction TB
        TG[TatamiTestModelGenerator]
        SpEL[Spring EL Expressions]
        HB[Handlebars Renderer]
        TG --> SpEL
        SpEL --> HB
    end

    Engine --> POMs[Maven POMs]
    Engine --> CI[GitHub Workflows]
    Engine --> Karaf[Karaf Features]
    Engine --> Scripts[Shell Scripts\njudo.sh]
    Engine --> Config[Config Files\njudo.properties, .gitignore]
```

**Key principle:** To add or modify test models, edit `test-models.yaml` and run `./regenerate-project.sh`. Do not hand-edit generated POMs, CI workflows, or Karaf feature files.

### How It Works

1. **test-models.yaml** declares all models with their actors and feature flags (`playwrightTest`, `testActor`)
2. **tatami-tests.yaml** (in `generator-template`) maps template names to Handlebars files and SpEL expressions
3. **TatamiTestModelGenerator** iterates models/actors, evaluates SpEL path expressions, renders Handlebars templates
4. **Generated output** lands in `target/tatami-tests-project/`, then `regenerate-project.sh` copies it to the repo root

### Template Override Mechanism

Templates support layered overrides:
- Add a `<templateName>.override.hbs` file to decorate the original template
- Redefine a template by name in an override YAML to replace it entirely
- Use `exclude: true` to remove a template from generation
- Use `.generator-ignore` (glob format, like `.gitignore`) to prevent overwriting hand-edited files

## Adding a New Test Model

1. Add an entry to `test-models.yaml` with model name, actors, and flags
2. Run `./regenerate-project.sh`
3. Add documentation for the new model in this file

To enable E2E tests for a model:
1. Set `playwrightTest: true` on the model in `test-models.yaml`
2. Set `testActor: true` on each actor that should be tested
3. Run `./regenerate-project.sh`
4. Place Playwright tests in `application/e2e/[actor]/playwright/tests/`
5. To prevent overwriting custom test helpers, add them to `.generator-ignore`:
   ```
   playwright/helpers/ApiHelper.ts
   playwright/helpers/TableHelper.ts
   ```

## Test Models

| Model | Purpose |
|-------|---------|
| **ActionGroupTest** | Button widget that groups actions ([JNG-2594](https://blackbelt.atlassian.net/browse/JNG-2594)) |
| **ApplicationSelectionTest** | Multi-application selector with realm-based visibility |
| **CardsAndLabelsTest** | Card group layouts and group labels ([JNG-2668](https://blackbelt.atlassian.net/browse/JNG-2668)) |
| **CRUDActionsTest** | All CRUD operations across single/many relations with 3 actors |
| **DebateTest** | Recursive debate tree with Pro/Con arguments |
| **OperationParametersTest** | Operations with mapped/unmapped inputs and outputs, confirmations |
| **RelationTest** | All relation type combinations with nested tables, links, and CRUD |
| **SimpleOrderManagement** | Registration flow + order management with Keycloak auth |
| **Sandbox** | Empty playground for local experiments — **never commit changes** |

> **Note:** The Sandbox model is not connected to Karaf features and is invisible to CI. Use `untrack-changes.sh` in the Sandbox folder to tell git to ignore local changes.

## Running in Docker

```bash
# Start Keycloak (required for authentication)
./run-keycloak.sh

# Start PostgreSQL (optional, HSQLDB is default)
./run-postgres.sh
```

Deploy a built version:

```bash
export VERSION=<your-version>
export AUTH_SERVER=https://auth.tatami-tests.judo.technology/auth
docker load --input /tmp/judo-$VERSION.tar
docker run --restart=always -d --name tatami-tests \
  -p 8181:8181 \
  -e JUDO_PLATFORM_KEYCLOAK_AUTH_SERVER_URL=$AUTH_SERVER \
  -e JUDO_PLATFORM_KEYCLOAK_DEFAULT_PASSWORD_POLICY=SAME_EMAIL \
  hu.blackbelt.judo.tatami.itests \
  --entrypoint "/tatami-tests/bin/karaf run clean"
```

Access the test applications at `http://localhost:8181/<ModelName>/<actor-path>`.

## Technology Stack

| Component | Technology |
|-----------|-----------|
| Runtime | Apache Karaf 4.5.1 (OSGi) |
| Authentication | Keycloak 23.0 |
| Frontend | React (generated) |
| E2E Testing | Playwright |
| Default Database | HSQLDB (PostgreSQL optional) |
| Template Engine | Handlebars 4.4.0 |
| Expression Language | Spring EL 5.0 |
| Model Framework | Eclipse EMF + Epsilon |
| Serialization | Jackson 2.17.2 |
| Code Reduction | Lombok 1.18.48 |

## Related Documentation

- [Contributing Guide](CONTRIBUTING.md)
- [CI/CD Flow](.github/CIFLOW.md)
- [Generator Maven Plugin](generator-maven-plugin/README.md)
- [Playwright Test Catalog](PlaywrightTests.md)
