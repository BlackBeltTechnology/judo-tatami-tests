# AGENTS.md

This file provides guidance to LLM agents when working with code in this repository.

## Project Overview

**judo-tatami-tests** is an integration test suite and showcase for the JUDO low-code platform. It contains multiple test models that generate full-stack applications (Java backend + React frontend) and validates them with Playwright E2E tests. It is a submodule of `judo-ng/runtime/`.

## Prerequisites

Managed via SDKMAN (`.sdkmanrc`):
- Java 21 (Zulu 21.0.4)
- Maven 3.9.2
- Maven Daemon (mvnd) 1.0-m6-m40

Also required: Node 18+, pnpm v8, Docker.

## Build Commands

All Maven builds use profile activation via `-D` properties. There is no default `mvn clean install` that builds everything — you must activate profiles explicitly.

### Full parallel build (uses mvnd)
```bash
./full-build-parallel.sh
```

### Regenerate project scaffolding (pom.xml files, GitHub workflows, Karaf features) from `test-models.yaml`
```bash
./regenerate-project.sh
```

### Building specific parts via Maven profiles

| Profile flag | What it activates |
|---|---|
| `-DgeneratorCompile=true` | Generator engine, Maven plugin, and templates |
| `-DmodulesGeneration=true` | Regenerates project structure from test-models.yaml |
| `-Dmodels=true` | All model modules (ESM compilation) |
| `-Ddist=true` | Karaf features, offline distribution, Docker images |
| `-De2e=true` | E2E test modules |

### Common skip flags

`-DskipModels`, `-DskipBackendModels`, `-DskipFrontend` (`-DskipReact`), `-DskipDocker`, `-DskipKaraf`, `-DskipSchema`, `-DskipFrontendModel`, `-DskipApplicationBuild`, `-DvalidateChecksum=false`

### Building and running a single test model

Each model directory has a `judo.sh` script:
```bash
cd models/ActionGroupTest
./judo.sh build start          # Build and run with hsqldb + Karaf
./judo.sh build -M -F start -K # Rebuild app only, skip model/frontend/keycloak
./judo.sh build -q              # Quick mode (uses cache, skips validations)
./judo.sh reckless              # Fast dev mode: build + hot-reload into running Karaf
./judo.sh stop                  # Stop all services
```

### Running Playwright E2E tests for a model

```bash
cd models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright
pnpm install
pnpm exec playwright test                              # Run all tests
pnpm exec playwright test tests/StarsAggregationTable.spec.ts  # Run single test file
```

The app must be running (default `http://localhost:8181`) before executing E2E tests. The `APP_URL` env var can override the base URL.

## Architecture

### Code Generation Pipeline

1. **test-models.yaml** — central registry of all test models and their actors. Adding a model here triggers generation of pom.xml files, GitHub workflows, and Karaf features.
2. **generator-engine** — Java-based generator using Epsilon transformation language that reads test-models.yaml.
3. **generator-maven-plugin** — Maven plugin wrapping the generator engine.
4. **generator-template** — Handlebars templates (`*.hbs`) that produce model pom.xml files, GitHub workflow YAML, and Karaf feature XML.
5. After generation, each model's `application/` directory is built by the judo-tatami workflow plugin, which runs ESM→PSM→RDBMS→SDK→UI transformations.

### Test Model Structure

Each model under `models/` follows this layout:
```
models/<ModelName>/
├── model/                    # ESM model definition (.xmi)
├── application/
│   ├── app/                  # Backend custom Java operations
│   ├── model/                # Generated PSM/SDK/schema artifacts
│   ├── e2e/<actor_path>/playwright/
│   │   ├── helpers/          # ApiHelper.ts, TableHelper.ts (partially generated)
│   │   └── tests/            # *.spec.ts Playwright test files
│   └── pom.xml
├── judo.sh                   # Build/run script for this model
├── judo.properties           # Model-specific config (app_name, ports, dbtype)
└── .sdkmanrc
```

Actor paths are derived from actor FQN by lowercasing and replacing `::` with `__` (e.g., `ActionGroupTest::God::God` → `action_group_test__god__god`).

### Test Models (defined in test-models.yaml)

- **ActionGroupTest** — Button grouping, aggregation tables, operations, bulk actions
- **CRUDActionsTest** — CRUD on single and collection relations
- **RelationTest** — All relation type combinations, inline editing
- **OperationParametersTest** — Operation inputs/outputs with confirmations
- **DebateTest** — Recursive tree structures
- **ApplicationSelectionTest** — Multi-actor app with realms
- **CardsAndLabelsTest** — Card groups, labels UI
- **SimpleOrderManagement** — Registration and order flow
- **Sandbox** — Empty template for experimentation (not in test-models.yaml)

Models with `playwrightTest: true` in test-models.yaml have E2E test suites.

### `.generator-ignore` Files

Files listed in `.generator-ignore` are excluded from regeneration. This is how custom code (like `ApiHelper.ts` overrides or custom Java operations in `app/`) survives regeneration cycles.

## E2E Test Patterns

Tests use Playwright with TypeScript. Common patterns:

- **ApiHelper** — wraps `page.waitForResponse()` with API URL matching for reliable click-and-wait interactions
- **TableHelper** — row/cell selection helpers for MUI DataGrid tables
- **faker** — test data is prefixed with `TEST_DATA_PREFIX` for easy cleanup
- Tests filter tables to isolate test data, then perform CRUD assertions

## Key Configuration

- **judo.properties** per model: `app_name`, `dbtype` (hsqldb/postgresql), `runtime` (karaf/compose), port assignments
- **judo-karaf.env** per model: extra env vars passed to Karaf runtime
- Default SQL dialect: `hsqldb` (set in root pom.xml `<sqlDialects>`)
- Default frontend: `react` (set in root pom.xml `<frontendType>`)
- Deployment target: `tatami-tests.judo.technology`
