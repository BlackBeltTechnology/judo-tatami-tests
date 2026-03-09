# JUDO Tatami Tests - Project Documentation

## Project Overview


**Repository:** BlackBeltTechnology/judo-tatami-tests
**License:** Eclipse Public License 2.0 (EPL-2.0)
**Java Version:** 21 (Zulu 21.0.4)
**Build System:** Maven 3.9.2 with mvnd 1.0-m6-m40 for parallel builds

1. **Integration test showreel** for the JUDO low-code platform — executes small domain models that demonstrate and test platform capabilities
2. **Code generation system** — a three-layer generator (engine + Handlebars templates + Maven plugin) produces POMs, CI workflows, Karaf features, and shell scripts from `test-models.yaml`
3. **8 test domain models** covering CRUD operations, relations, action groups, operation parameters, recursive structures, application selection, and card layouts
4. **Full-stack deployment** — each model generates backend (Java/OSGi on Karaf) and frontend (React) applications with Keycloak authentication
5. **E2E testing infrastructure** — Playwright-based end-to-end tests with per-model and per-actor test jobs in GitHub Actions

## Code Instructions

1. First think through the problem, read the codebase for relevant files.
2. Before you make any major changes, check in with me and I will verify the plan.
3. Please every step of the way just give me a high level explanation of what changes you made.
4. Make every task and code change you do as simple as possible. We want to avoid making any massive or complex changes. Every change should impact as little code as possible. Everything is about simplicity.
5. Maintain a documentation file that describes how the architecture of the app works inside and out.
6. Never speculate about code you have not opened. If the user references a specific file, you MUST read the file before answering. Make sure to investigate and read relevant files BEFORE answering questions about the codebase. Never make any claims about code before investigating unless you are certain of the correct answer - give grounded and hallucination-free answers.
7. For implementation use TDD (Test-Driven Development): write or update tests first to define the expected behaviour, verify they fail, then write the minimal implementation to make them pass.
8. Use DRY (Don't Repeat Yourself): extract reusable logic into separate classes, utilities, or components. If the same pattern appears in multiple places, refactor it into a shared helper.

## Directory Structure

```
judo-tatami-tests/
├── generator-engine/          # Java + Epsilon code generation orchestrator
├── generator-template/        # Handlebars templates + YAML template registry
├── generator-maven-plugin/    # Maven plugin wrapper (generate/checksum goals)
├── generator-overrides/       # Custom template overrides
├── models/                    # 8 test domain models + Sandbox
│   ├── ActionGroupTest/       # Button action grouping
│   ├── ApplicationSelectionTest/ # Multi-app selector with realms
│   ├── CardsAndLabelsTest/    # Card layouts and labels
│   ├── CRUDActionsTest/       # All CRUD operation types
│   ├── DebateTest/            # Recursive tree structures
│   ├── OperationParametersTest/ # Input/output operations
│   ├── RelationTest/          # All relation type combinations
│   ├── SimpleOrderManagement/ # Registration + order flow
│   └── Sandbox/               # Local-only experiment playground
├── karaf-features/            # Aggregated Karaf OSGi feature definitions
├── karaf-offline/             # Offline Karaf distribution
├── docker/                    # Docker image assembly
├── test-models.yaml           # Source of truth for model definitions
├── full-build-parallel.sh     # Full parallel build script
├── regenerate-project.sh      # Regenerate configs from generator
├── run-keycloak.sh            # Start Keycloak auth server
└── run-postgres.sh            # Start PostgreSQL database
```

## Core Modules

### Generator Layer

| Module | Type | Purpose |
|--------|------|---------|
| `generator-engine/` | Java library | Orchestrates code generation: loads YAML descriptors, manages Handlebars/SpEL template execution with parallel processing via `TatamiTestModelGenerator` |
| `generator-template/` | Resource bundle | Contains Handlebars `.hbs` templates and `tatami-tests.yaml` registry mapping templates to SpEL expressions; includes `ModelHelper` (name transformations) and `StoredVariableHelper` (ThreadLocal context) |
| `generator-maven-plugin/` | Maven plugin | Exposes `generate` and `checksum` goals; resolves Maven artifact URIs, scans classpath for `@TemplateHelper`/`@ContextAccessor` classes, delegates to engine |
| `generator-overrides/` | Resource bundle | Custom template overrides layered on top of base templates |

### Model Layer

| Module | Type | Purpose |
|--------|------|---------|
| `models/<Name>/` | JUDO model project | Each contains a `.model` file (JUDO DSL), `application/` (generated backend + frontend), and optionally `application/e2e/` (Playwright tests) |

### Distribution Layer

| Module | Type | Purpose |
|--------|------|---------|
| `karaf-features/` | Karaf feature | Aggregated OSGi feature definitions — per-model features, per-actor React frontend bundles, and `tatami-tests-all` aggregate |
| `karaf-offline/` | Karaf assembly | Offline Karaf distribution for reproducible deployments |
| `docker/` | Docker image | Container image assembly for the Karaf runtime |

## Technology Stack

### Core Technologies
- **Apache Karaf 4.4.7** — OSGi runtime container
- **Keycloak 23.0** — Authentication and authorization
- **React** — Generated frontend framework
- **Eclipse EMF** — Model representation framework
- **Epsilon Runtime** — Model transformation engine
- **Handlebars 4.4.0** — Template engine for code generation
- **Spring Expression Language 5.0** — Dynamic expressions in templates
- **Jackson 2.17.2** — YAML/JSON serialization for model descriptors
- **Lombok 1.18.34** — Java boilerplate reduction

### Build & Quality
- **Maven 3.9.2** with Maven Wrapper and Flatten Plugin for CI-friendly `${revision}` versioning
- **mvnd 1.0-m6-m40** — Maven Daemon for parallel builds
- **Playwright** — End-to-end testing framework
- **AssertJ 3.4.1** — Test assertions
- **HSQLDB** — Default embedded database (PostgreSQL optional)
- **Maven Bundle Plugin 5.1.9** — OSGi bundle generation

## Build Commands

```bash
# Full parallel build (recommended, uses mvnd)
./full-build-parallel.sh

# Standard Maven build
mvn clean install

# Run tests only
mvn clean test

# Build generator components
mvn clean install -DgeneratorCompile=true

# Build model modules
mvn clean install -Dmodels=true -DmodelModules=true

# Build distribution (Karaf + Docker)
mvn clean install -Ddist=true

# Regenerate all project configs from generator templates
./regenerate-project.sh

# Frontend dev server (in application frontend directory)
mvn install -DskipDist -DrunServer
# Then open http://localhost:5555
```

> **Note:** Maven Wrapper (`mvnw`) is available but the project primarily uses SDKMAN-managed `mvnd` for parallel builds.

### Maven Profiles

| Profile | Activation | Modules Included |
|---------|-----------|-----------------|
| `generator-modules` | `-DgeneratorCompile=true` | generator-engine, generator-maven-plugin, generator-template |
| `model-modules` | `-DmodulesGeneration=true` | Runs generator plugin to regenerate model configs |
| `models` | `-Dmodels=true` | models/ |
| `e2e` | `-De2e=true` | e2e/ |
| `dist` | `-Ddist=true` | karaf-features, karaf-offline, docker |
| `generate-checksum` | Active unless `-Dignore_checksum=true` | Checksum generation for artifacts |
| `sign-artifacts` | Manual | GPG signing via sign-maven-plugin |
| `release-dummy` | Manual | Local filesystem distribution |
| `release-judong` | Manual | Nexus JudoNG repository distribution |
| `release-central` | Manual | Maven Central via Sonatype OSSRH |
| `generate-github-asciidoc-diagrams` | Manual | AsciiDoctor diagram generation |
| `update-source-code-license` | Manual | EPL-2.0 license header updates |

### Key Build Switches

| Switch | Effect |
|--------|--------|
| `skipTestsDist` | Skip Karaf/Docker creation |
| `skipApplicationModules` | Skip generated application builds |
| `skipModelModules` | Skip model project compilation |
| `skipGeneratorCompile` | Skip generator compilation |
| `skipModulesGeneration` | Skip project regeneration |
| `skipModels` | Skip model artifact creation |
| `skipBackendModels` | Skip backend model creation |
| `skipSchema` | Skip schema evolution |
| `skipFrontend` | Skip all frontend compilation |
| `skipFrontendModel` | Skip UI model building |
| `skipKaraf` | Skip Karaf assembly |
| `skipDocker` | Skip Docker image creation |

## Key Configuration Files

| File | Purpose |
|------|---------|
| `test-models.yaml` | Source of truth: defines all test models, actors, and feature flags (playwrightTest, testActor) |
| `pom.xml` | Root POM with `${revision}` CI-friendly versioning, all JUDO dependency versions, and profile definitions |
| `.mvn/jvm.config` | JVM settings: 3GB heap, UTF-8 encoding, module access flags |
| `.sdkmanrc` | SDKMAN tool versions: Java 21.0.4-zulu, Maven 3.9.2, mvnd 1.0-m6-m40 |
| `generator-template/src/main/resources/tatami-tests.yaml` | Template registry: maps template names to Handlebars files and SpEL expressions |
| `full-build-parallel.sh` | Full build orchestration script (6 sequential phases with mvnd parallelism) |
| `regenerate-project.sh` | Builds generator, runs it, copies output to repo root |
| `.github/workflows/build.yml` | Main CI/CD pipeline (generated from template) |
| `.github/workflows/playwright-e2e.yml` | E2E test pipeline (generated from template) |

## Development Environment

**Required:**
- Java 21 JDK (Zulu 21.0.4 recommended)
- Maven 3.9.2+
- mvnd 1.0-m6-m40 (for parallel builds)
- SDKMAN (for toolchain management)
- ~1 GB RAM per parallel build thread

**Optional:**
- Docker (for containerized deployment)
- Keycloak (for authentication testing — use `run-keycloak.sh`)
- PostgreSQL (optional DB — use `run-postgres.sh`, HSQLDB is default)

## Git Workflow

- **Main Branch:** `develop`
- **Release Branch:** `master`
- **Versioning:** CI-friendly `${revision}` (currently `1.0.0-SNAPSHOT`)
- **Branch naming:** `feature/JNG-<number>_<summary>`, `bugfix/JNG-<number>_<summary>`, `release/<version>`
- **Rule:** Every commit must reference a JIRA ticket (`JNG-xxx`)
- **Generated files:** Do not hand-edit. Modify `test-models.yaml` or generator templates, then run `./regenerate-project.sh`

## Important Notes

1. **This project is highly generative.** Most Maven POMs, GitHub workflows, Karaf features, and shell scripts are generated from Handlebars templates. Always edit `test-models.yaml` and templates instead of generated files.
2. **The Sandbox model is local-only.** Changes to `models/Sandbox/` must never be committed. Use `untrack-changes.sh` in the Sandbox folder to ignore local changes.
3. **Build memory requirements** are significant: ~1 GB per parallel thread. With 8 cores, 8 GB RAM is needed.
4. **Template overrides** use a layered system: last URI wins, `.override.hbs` decorates, `exclude: true` removes, `.generator-ignore` prevents overwrites.
5. **E2E tests** require `playwrightTest: true` on the model and `testActor: true` on actors in `test-models.yaml`.
6. **Frontend dev server** is available via `mvn install -DskipDist -DrunServer` at `http://localhost:5555` for rapid UI iteration.
7. **Version pinning**: All JUDO framework dependency versions are pinned with full build timestamps in the root `pom.xml` (e.g., `1.1.0.20260203_104819_8c879552_develop`).

## Related Documentation

- [README.md](README.md) — Project overview, build instructions, test model descriptions
- [CONTRIBUTING.md](CONTRIBUTING.md) — Contribution guidelines and environment setup
- [.github/CIFLOW.md](.github/CIFLOW.md) — CI/CD workflow orchestration and branching strategy
- [generator-maven-plugin/README.md](generator-maven-plugin/README.md) — Generator plugin configuration and template override mechanism
- [PlaywrightTests.md](PlaywrightTests.md) — E2E test catalog
