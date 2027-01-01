## Why

This change is part of the multi-module feature: **karaf45-jakarta-runtime**

### Master Feature Context
> Batch position 3 of 4. `karaf45-jakarta-spike` has the verdict `GO`; the scope comes from its findings.

## Why

Karaf 4.4 does not run on JDK 25, so the Karaf runtime of JUDO is limited to Java 21. Karaf 4.5 supports both. It runs on Java 21, which lets JUDO move the container first and the JDK later.

Karaf 4.5 uses Jakarta EE. Inside one container a bundle that uses `javax.ws.rs` or `javax.servlet` cannot work with services of the `jakarta` packages. Libraries, runtime, generators and application code therefore have to move together.

## What Changes

- **BREAKING**: Karaf 4.4.7 and 4.4.8 become 4.5.1, still on Java 21.
- **BREAKING**: REST, servlet and JAXB move from `javax.*` to `jakarta.*` in runtime, generators and templates. All other `javax` packages stay, because Karaf 4.5 and the libraries still work with them.
- CXF moves to 4.2.5, Jetty to 12, Jackson to 2.23.1. CXF 4 has no Karaf support any more, so JUDO maintains its own feature file and five classes.
- **BREAKING**: a new major version. Karaf 4.4 and the `javax` line get no more fixes after the switch.
- A migration guide for custom operations, interceptors and hand-written REST code.

## Capabilities

### New Capabilities
- `jakarta-karaf-runtime`: running JUDO applications on Karaf 4.5 with Jakarta APIs.

### Modified Capabilities
None at master level.

## Impact

- **19 modules** need real changes. Most work: `judo-platform`, `judo-runtime-core`, `cxf-jaxrs-application-manager`.
- **20 modules** only need the conversion script, for their integration tests.
- **Applications**: regenerate, and convert custom code that uses `javax` APIs.
- `judo-documentation` gets the migration guide; two of its pages show `javax.ws.rs` code.
- **`standalone-guice-runtime`** uses the same `judo-runtime-core` and moves to Jakarta too. Its application jars are rebuilt, or converted with Eclipse Transformer. Decided on 2026-12-30.
- **Out of scope**: JDK 25, removing Karaf, Spring Boot 4, the lightweight Karaf services (`karaf-web`, `karaf-light`).


### Module-Specific Context (judo-tatami-tests)
# judo-tatami-tests — module agent doctrine

## Module purpose

`judo-tatami-tests` is the estate's **end-to-end proof that the ESM-authored
Tatami chain still produces a working application**. It is not a unit-test
module: it is a reactor that, for each of ~28 small domain models authored in
the graphical ESM editor (`models/<Name>/model/<Name>.model` plus its Sirius
`representations.aird`), runs the entire platform pipeline — ESM → PSM → ASM /
RDBMS / expression / OpenAPI / SDK on the server side, and ESM → UI model →
generated React frontend on the client side — then assembles the result into a
Karaf feature, boots it against Keycloak and a database, and drives the running
UI with Playwright.

What is under test is therefore *every* Tatami transformation at once, plus the
generators that consume their output. The fixture models are deliberately
narrow and adversarial rather than realistic: `RelationTest` enumerates every
relation-type combination, `CRUDActionsTest` every CRUD operation shape,
`ActionGroupTest` button/action grouping, `DebateTest` recursive tree
structures, `OperationParametersTest` input/output operation signatures,
`ApplicationSelectionTest` multi-app selection across Keycloak realms,
`CardsAndLabelsTest` card layout rendering. A failure here rarely means "a test
is wrong" — it means a transformation or generator changed the artifact it
emits, and the breakage would have reached a customer project next.

The second thing this repo is: a **generator of itself**. `test-models.yaml` is
the source of truth listing every model, its actors, and its feature flags
(`playwrightTest`, `testActor`); a three-layer generator (engine + Handlebars
template bundle + Maven plugin) expands it into the model POMs, GitHub
workflows, Karaf feature descriptors and shell scripts checked into this tree.
Editing those generated files by hand is a defect — edit `test-models.yaml` or
the templates and run `./regenerate-project.sh`.

**Difference from `judo-tatami-jsl-tests`:** same intent, different front end
of the pipeline. This repo's fixtures are ESM models built in the Eclipse/Sirius
modelling tooling; `judo-tatami-jsl-tests` drives the *same* downstream chain
from JSL textual DSL sources. Both must stay green: a break in only one localises
the fault to that model front end rather than to the shared transformation core.

**Repository:** BlackBeltTechnology/judo-tatami-tests ·
**License:** EPL-2.0 · **Java:** 21 (Zulu 21.0.4) ·
**Build:** Maven through `./mvnw` (+ `mvnd` 1.0.2, the default Maven of the build scripts and `judo.sh`; `JUDO_MVN=mvnw` selects `./mvnw`), `${revision}` = `1.0.0-SNAPSHOT`.

## Reactor map

The root `pom.xml` declares **no unconditional `<modules>`** — every reactor
entry lives in a profile, so a bare `./mvnw clean install` builds the parent alone.
Activate the layer you need with the property in the profile table below.

<modules>
  <!-- profile: generator-modules  (-DgeneratorCompile=true) -->
  <module>generator-engine</module>
  <module>generator-maven-plugin</module>
  <module>generator-template</module>
  <!-- profile: models  (-Dmodels=true) -->
  <module>models</module>
  <!-- profile: e2e  (-De2e=true) -->
  <module>e2e</module>
  <!-- profile: dist  (-Ddist=true) -->
  <module>karaf-features</module>
  <module>karaf-offline</module>
  <module>docker</module>
</modules>

| Module | Profile | What it contributes |
|---|---|---|
| `generator-engine` | `generator-modules` | Turns `test-models.yaml` into a project tree. `TatamiTestModelGenerator` loads the YAML into `TestModels`/`Model`/`Actor` descriptors and drives Handlebars + SpEL template expansion in parallel, parameterised by `TatamiTestsModelGeneratorParameter`. This is the component that decides what files this repository *contains*. |
| `generator-maven-plugin` | `generator-modules` | Makes the engine runnable from a build. Exposes goals `generate` and `checksum` (`TatamiTestsProjectGenerateMojo`, `TatamiTestsProjectCalculateChecksumMojo` over `AbstractTatamiTestsProjectMojo`), resolves `mvn:` template URIs, and scans configured packages for `@TemplateHelper`/`@ContextAccessor` contributions before delegating. The checksum goal is what detects that a generated file drifted from its template. |
| `generator-template` | `generator-modules` | The template bundle the generator expands: `.hbs` sources for model POMs, `judo.sh`/`judo.properties`/`judo-karaf.env`, Karaf `feature.xml`, and the `build.yml`/`playwright-e2e.yml` CI workflows, indexed by the `tatami-tests.yaml` registry. `ModelHelper` supplies the name transformations templates call; `StoredVariableHelper` carries per-thread context across a parallel generation run. |
| `models` | `models` | Aggregator over the fixture model projects (`ActionGroupTest`, `ApplicationSelectionTest`, `CardsAndLabelsTest`, `CRUDActionsTest`, `OperationParametersTest`, `SimpleOrderManagement`, `RelationTest`, `DebateTest` and further models in the tree). Its own `model-modules` profile builds the `.model` artifacts; `application-modules` builds each `<Name>/application` — backend `app`, `rest`, `sdk`, `schema`, `interceptors`, `frontend-react`, `launcher`, `karaf-features` and `integration-test`. `models/Sandbox` is a local-only playground and must never be committed with changes. |
| `e2e` | `e2e` | Playwright end-to-end suite entry point, built only under `-De2e=true`. The directory is materialised by the generator/CI flow rather than tracked at rest, which is why a bare checkout has no `e2e/`. Scope is per model and per actor, gated by `playwrightTest: true` on the model and `testActor: true` on the actor in `test-models.yaml`. |
| `karaf-features` | `dist` | The aggregated OSGi feature repository: one feature per fixture model, one per actor React frontend bundle, plus the `tatami-tests-all` roll-up that a container installs in a single command. |
| `karaf-offline` | `dist` | An offline Apache Karaf assembly with the features pre-provisioned and runtime config (`org.ops4j.pax.logging.cfg`, `users.properties`) baked in, so a test run is reproducible without resolving bundles from a repository. |
| `docker` | `dist` | Packages that Karaf assembly as a container image — the artifact CI and manual test environments actually boot. |

## Build commands

```bash
# Full parallel build (mvnd is the default; JUDO_MVN=mvnw selects ./mvnw, mvnd missing falls back to ./mvnw with a notice)
./full-build-parallel.sh

# Standard Maven build
./mvnw clean install

# Run tests only
./mvnw clean test

# Build generator components
./mvnw clean install -DgeneratorCompile=true

# Build model modules
./mvnw clean install -Dmodels=true -DmodelModules=true

# Build distribution (Karaf + Docker)
./mvnw clean install -Ddist=true

# Regenerate all project configs from generator templates
./regenerate-project.sh

# Frontend dev server (in application frontend directory)
./mvnw install -DskipDist -DrunServer
# Then open http://localhost:5555
```

> **Note:** Always use the project-local Maven wrapper `./mvnw`; never a bare `mvn`. The build scripts and `judo.sh` use mvnd by default (`JUDO_MVN` unset; no mvnd means `./mvnw` plus one notice); `JUDO_MVN=mvnw` forces `./mvnw`, an explicit `JUDO_MVN=mvnd` requires mvnd. Selection and the guarded `sdk env` (`JUDO_SDKMAN=0` skips sdkman) live in `toolchain-env.sh`.

Further repo-root helpers: `full-build-frontend-models.sh` (frontend model
build only), `compare-from-esm.sh` (ESM-derived output comparison),
`prepare-test-model-module.sh` (scaffold a model module),
`refresh-playwright-test.sh` (refresh generated E2E specs), `run-keycloak.sh` /
`run-postgres.sh` (start the auth server / optional database),
`ssh-tatami-tests-vm.sh` (connect to the test VM) and `tatami-health-check.py`
(environment sanity check).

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

## Technology stack

- **Apache Karaf 4.4.7** — OSGi runtime container the generated applications boot in
- **Keycloak 23.0** — authentication and authorization for the test actors
- **React** — generated frontend framework
- **Eclipse EMF** — model representation framework
- **Epsilon Runtime** — model transformation engine
- **Handlebars 4.4.0** — template engine for code generation
- **Spring Expression Language 5.0** — dynamic expressions in templates
- **Jackson 2.17.2** — YAML/JSON serialisation of the model descriptors
- **Lombok 1.18.48** — Java boilerplate reduction
- **Maven** via the project wrapper `./mvnw`, with Flatten Plugin for CI-friendly `${revision}` versioning
- **mvnd 1.0.2** — Maven Daemon for parallel builds (default Maven of the scripts; `JUDO_MVN=mvnw` switches to `./mvnw`)
- **Playwright** — end-to-end browser testing
- **AssertJ 3.4.1** — test assertions
- **HSQLDB** — default embedded database (PostgreSQL optional)
- **Maven Bundle Plugin 5.1.9** — OSGi bundle generation

## Architecture pointers

- `test-models.yaml` is the single source of truth for the fixture set: every
  model, its actors, and the `playwrightTest` / `testActor` flags that decide
  which E2E jobs CI generates.
- The root `pom.xml` carries `${revision}` versioning, every pinned JUDO
  framework dependency version (full build timestamps, e.g.
  `1.1.0.20260203_104819_8c879552_develop`), and all profiles above.
- `generator-template/src/main/resources/tatami-tests.yaml` is the template
  registry mapping template names to their `.hbs` files and SpEL expressions.
- Toolchain pinning lives in `.sdkmanrc` (JDK only, Java 21.0.4-zulu; Maven comes from `./mvnw`) and `.mvn/jvm.config` (3 GB heap, UTF-8, module access flags).
- CI is itself generated: `.github/workflows/build.yml` (main pipeline) and
  `.github/workflows/playwright-e2e.yml` (E2E pipeline) come from the templates
  under `generator-template/src/main/resources/github/workflows/`.
- `full-build-parallel.sh` orchestrates the full build in six sequential phases
  with `mvnd` parallelism inside each (the default; `JUDO_MVN=mvnw`); `regenerate-project.sh` builds the
  generator, runs it, and copies its output back over the repo root.
- [README.md](README.md) — overview, build instructions, per-model descriptions.
- [CONTRIBUTING.md](CONTRIBUTING.md) — contribution guidelines and environment setup.
- [.github/CIFLOW.md](.github/CIFLOW.md) — CI/CD orchestration and branching strategy.
- [generator-maven-plugin/README.md](generator-maven-plugin/README.md) — plugin configuration and template override mechanism.
- [PlaywrightTests.md](PlaywrightTests.md) — E2E test catalog.

## Development environment

**Required:**
- Java 21 JDK (Zulu 21.0.4 recommended)
- Nothing for Maven: `./mvnw` provisions it
- mvnd 1.0.2 (default Maven of the scripts, via SDKMAN; without it they fall back to `./mvnw`, `JUDO_MVN=mvnw` forces it)
- SDKMAN (for toolchain management)
- ~1 GB RAM per parallel build thread

**Optional:**
- Docker (for containerized deployment)
- Keycloak (for authentication testing — use `run-keycloak.sh`)
- PostgreSQL (optional DB — use `run-postgres.sh`, HSQLDB is default)

## Git workflow

- **Main branch:** `develop` · **Release branch:** `master`
- **Versioning:** CI-friendly `${revision}` (currently `1.0.0-SNAPSHOT`)
- **Branch naming:** `feature/JNG-<number>_<summary>`, `bugfix/JNG-<number>_<summary>`, `release/<version>`
- **Rule:** every commit must reference a JIRA ticket (`JNG-xxx`)
- **Generated files:** do not hand-edit. Modify `test-models.yaml` or generator templates, then run `./regenerate-project.sh`

## Scope guard — invariants an edit must not break

1. **This project is highly generative.** Most Maven POMs, GitHub workflows,
   Karaf features and shell scripts are generated from Handlebars templates.
   Always edit `test-models.yaml` and the templates instead of generated files.
2. **The Sandbox model is local-only.** Changes to `models/Sandbox/` must never
   be committed. Use `untrack-changes.sh` in the Sandbox folder to ignore local
   changes.
3. **Build memory requirements are significant** — ~1 GB per parallel thread.
   With 8 cores, 8 GB RAM is needed.
4. **Template overrides are layered**: last URI wins, `.override.hbs` decorates,
   `exclude: true` removes, `.generator-ignore` prevents overwrites.
5. **E2E tests require both flags** — `playwrightTest: true` on the model and
   `testActor: true` on the actor in `test-models.yaml`.
6. **Frontend dev server** is available via `./mvnw install -DskipDist -DrunServer`
   at `http://localhost:5555` for rapid UI iteration.
7. **Version pinning is exact** — all JUDO framework dependency versions are
   pinned with full build timestamps in the root `pom.xml`. Loosening one turns
   a deterministic regression signal into an unreproducible one.
8. **A bare `./mvnw clean install` builds nothing but the parent** — every reactor
   entry is profile-gated. A "build passed" claim without the relevant `-D`
   switch is meaningless here.

## Code instructions

1. First think through the problem, read the codebase for relevant files.
2. Before you make any major changes, check in with me and I will verify the plan.
3. Please every step of the way just give me a high level explanation of what changes you made.
4. Make every task and code change you do as simple as possible. We want to avoid making any massive or complex changes. Every change should impact as little code as possible. Everything is about simplicity.
5. Maintain a documentation file that describes how the architecture of the app works inside and out.
6. Never speculate about code you have not opened. If the user references a specific file, you MUST read the file before answering. Make sure to investigate and read relevant files BEFORE answering questions about the codebase. Never make any claims about code before investigating unless you are certain of the correct answer - give grounded and hallucination-free answers.
7. For implementation use TDD (Test-Driven Development): write or update tests first to define the expected behaviour, verify they fail, then write the minimal implementation to make them pass.
8. Use DRY (Don't Repeat Yourself): extract reusable logic into separate classes, utilities, or components. If the same pattern appears in multiple places, refactor it into a shared helper.

<!-- dox-doctrine -->
## Documentation Update Protocol (WRITE discipline)

Per-directory `AGENTS.md` files form a tree. Each directory `AGENTS.md` is the
per-file record for the files in that directory. This module-root `AGENTS.md`
holds doctrine + architecture pointers only — never a per-file index.

**Keep the root lean.** This file loads into every agent turn — every byte costs
tokens on every turn. A verbose root file buries the rules the model must follow
(signal dilution) and measurably degrades adherence; a lean file keeps doctrine
salient. Default assumption: your update does NOT belong in the root — route it
by the table below.

**Route every doc update by kind:**

| Kind of update | Goes in |
|---|---|
| New file in a directory, or its per-file detail / change history | Nearest directory `AGENTS.md`. Add a `` | `<basename>` | <purpose> | `` row, path-alphabetical. |
| Data flow, protocol, architecture rationale | `docs/architecture.md` or a `docs/<topic>.md` |
| End-user / developer setup | `README.md` |
| Cross-cutting rule every agent needs every turn (rare) | this module-root `AGENTS.md` |

**Read before editing (chain walk).** Before editing a file, read the nearest
`AGENTS.md` chain root→leaf so you know the file's recorded purpose, contracts,
and change history. Do not edit blind.

**Update after editing (closeout pass).** After changing a file, update its row
in the nearest directory `AGENTS.md`: find the file's row, update its purpose in
place; if absent, add it in path-alphabetical order. New directory → scaffold
its `AGENTS.md`. One row per file. The purpose carries a one-line summary, key
exported symbols, contracts/invariants, and `See change: <id>` history.

**Row style (caveman).** Short declarative fragments. Drop articles. Subject →
verb → object, present tense. One fact per row. Prefer concrete tokens (paths,
symbols, env vars) over prose. Keep identifiers verbatim.

**Size rule — split an over-large directory `AGENTS.md` file-based.** pi
auto-injects a directory `AGENTS.md` on every turn when cwd sits at/below it, so
an over-large directory `AGENTS.md` is not supported. Split it file-based: a row
exceeding the length threshold promotes to a per-file `<File>.AGENTS.md`
sidecar carrying that file's full detail (including every `See change:`). The
sidecar is pull-only — its name is not `AGENTS.md`, so pi never auto-injects it
— yet it stays search-indexed (`agents` doc_type). The directory `AGENTS.md`
keeps a one-line summary plus a `→ see `<File>.AGENTS.md`` pointer. Rows within
the threshold stay verbatim (lossless).

## Finding docs (READ discipline)

`kb_*` tools are faster and cheaper than raw search — they return a one-line
purpose + key exports per file, not raw bytes. **This fires on the ACTION, not
the intent** — before you `grep`/`rg` for a symbol, `cat`/read a file to learn
what it does, or chase an import, the kb call goes first. It fires **even
mid-task when you already know the file**; knowing the file does not exempt you.
When your reflex is the left column, run the right column instead:

| You're about to… | Do this FIRST instead |
|---|---|
| `grep -rn "SymbolName" src/` — find where a fn / type / const lives | `kb_search --doc-type agents "SymbolName"` — tree indexes key exports per file |
| `grep -rn "feature\|topic" src/` — how does X work / where's X handled | `kb_search "feature topic"` |
| `cat` / read a file just to learn its purpose before editing | `kb agents <path>` — one-line purpose + exports + change history |
| chase imports / callers across files | `kb_neighbors <path\|heading>` |
| read one doc section in full | `kb_get <path> <section>` |

**Fall-through (explicit):** if the kb call returns nothing relevant, `rg` /
source read is allowed — then add the missing directory `AGENTS.md` row per the
WRITE discipline. kb does NOT replace grep; it goes first.


## What Changes

Changes specific to `judo-tatami-tests` as part of the karaf45-jakarta-runtime feature.
See design.md and tasks.md for implementation details.
