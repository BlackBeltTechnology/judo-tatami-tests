## Context

Part of feature: **system-actor-no-frontend**

## Upstream Changes

## Upstream Module Changes

### judo-esm-fullstack-project-template (feature version 1.0.0.20261208_161627_929caec1_feature_JNG_6466_SystemActorNoFrontend, PR #177)

**API Surface:**

- `generator parameter systemActorFrontends`



## Module: judo-tatami-tests

### Module Architecture (from AGENTS.md)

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
**Build:** Maven 3.9.2 (+ `mvnd` 1.0-m6-m40 for parallel builds), `${revision}` = `1.0.0-SNAPSHOT`.

## Reactor map

The root `pom.xml` declares **no unconditional `<modules>`** — every reactor
entry lives in a profile, so a bare `mvn clean install` builds the parent alone.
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
- **Lombok 1.18.34** — Java boilerplate reduction
- **Maven 3.9.2** with Maven Wrapper and Flatten Plugin for CI-friendly `${revision}` versioning
- **mvnd 1.0-m6-m40** — Maven Daemon for parallel builds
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
- Toolchain pinning lives in `.sdkmanrc` (Java 21.0.4-zulu, Maven 3.9.2, mvnd
  1.0-m6-m40) and `.mvn/jvm.config` (3 GB heap, UTF-8, module access flags).
- CI is itself generated: `.github/workflows/build.yml` (main pipeline) and
  `.github/workflows/playwright-e2e.yml` (E2E pipeline) come from the templates
  under `generator-template/src/main/resources/github/workflows/`.
- `full-build-parallel.sh` orchestrates the full build in six sequential phases
  with `mvnd` parallelism inside each; `regenerate-project.sh` builds the
  generator, runs it, and copies its output back over the repo root.
- [README.md](README.md) — overview, build instructions, per-model descriptions.
- [CONTRIBUTING.md](CONTRIBUTING.md) — contribution guidelines and environment setup.
- [.github/CIFLOW.md](.github/CIFLOW.md) — CI/CD orchestration and branching strategy.
- [generator-maven-plugin/README.md](generator-maven-plugin/README.md) — plugin configuration and template override mechanism.
- [PlaywrightTests.md](PlaywrightTests.md) — E2E test catalog.

## Development environment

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
6. **Frontend dev server** is available via `mvn install -DskipDist -DrunServer`
   at `http://localhost:5555` for rapid UI iteration.
7. **Version pinning is exact** — all JUDO framework dependency versions are
   pinned with full build timestamps in the root `pom.xml`. Loosening one turns
   a deterministic regression signal into an unreproducible one.
8. **A bare `mvn clean install` builds nothing but the parent** — every reactor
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


## Design

# Design

## Context

See proposal.md for motivation; requirements are in `specs/actor-frontend-selection` and the
`specs/model-build-pipeline` delta.

Current state (template develop `661100c5`, after JNG-6460):

- The ESM generator engine (`judo-meta-esm` `EsmGenerator` over `judo-generator-commons`) iterates the ESM
  `ActorType`s. Templates see `model`, `actorTypes` and, for `actorTypeBased` entries, `actorType` — in
  Handlebars as `actorTypes` / `actorType`, in SpEL (`pathExpression`, `conditionExpression`) as
  `#actorTypes` / `#actorType`.
- ESM `ActorType.kind` is an `ActorKind` enum (`HUMAN` default, `SYSTEM`). Nothing in the template reads it.
- `StoredVariableHelper` (`-common`, `@TemplateHelper` + `@ContextAccessor`) exposes the `generateXxx`
  generator parameters as no-arg static helpers usable from both Handlebars and SpEL
  (`shouldGenerateFrontendModule()`, `shouldGenerateE2EModule()`, `shouldUsePipeline()` …), reading the
  parameters from a `ThreadLocalContextHolder` map.
- Per-actor frontend artifacts come from 5 `actorTypeBased: true` entries in
  `-application/src/main/resources/fullstack-project.yaml` and from 6 Handlebars `{{# each actorTypes }}` loops
  (`frontend-react/pom.xml.hbs`, `frontend-react/README.adoc.hbs`, `e2e/pom.xml.hbs`,
  `karaf-features/pom.xml.hbs`, `feature.xml.model-bundles.fragment.hbs`, `model/pipeline.yaml.hbs`).
- `shouldGenerateFrontendModule` / `shouldGenerateE2EModule` appear 20 times: 14 in `fullstack-project.yaml`
  (4 of them on the `actorTypeBased` entries above, 10 on aggregator/model entries; implementation also gates `e2e/gitignore`, making 11), 2 in `pom.xml.hbs`, 2 in
  `model/pipeline.yaml.hbs`, 1 each in `karaf-features/pom.xml.hbs` and `feature.xml.model-bundles.fragment.hbs`.
  The 16 non-actor sites gate the frontend/e2e *aggregators, model modules and module lists*.
- `EsmGenerator` passes templates the actor types *after* the `actors` filter (`-Dactors=…`,
  `AbstractEsmProjectMojo` discriminator predicate), so `actorTypes` can be a subset of the model's actors.
- Generator parameters reach `StoredVariableHelper` through the `ThreadLocalContextHolder` map; the `-test`
  module runs every generation as a Maven plugin execution in `generate-sources` (`validateModels=false`) and
  only invoker-builds `esm/root` (Northwind) in the `generatorTest` profile.
- esm2ui (`judo-tatami-client`) builds a UI `Application` for every actor, SYSTEM included; that stays. The UI
  model may contain an application nobody generates code for; that is harmless.

## Goals / Non-Goals

**Goals:**
- One place decides "is this actor a frontend actor"; every per-actor frontend site and every frontend/e2e
  aggregator site asks it.
- Byte-identical output for models without SYSTEM actors (Northwind, all `judo-tatami-tests` models), in both
  layouts.
- Fail fast on a mistyped or stale `systemActorFrontends` entry.

**Non-Goals:**
- Deleting the *remaining* content of `frontend-react/<system-actor>` / `e2e/<system-actor>` (see Risks).
- Changing esm2ui, the UI model, Keycloak client generation or any backend module.
- The JSL fullstack Karaf template (follow-up ticket).
- `judo.sh` build modes: the frontend-only mode on a project without frontend actors is a user error and keeps
  failing as it does today with `generateFrontendModule=false`.

## Decisions

**D1 — Pure selection helpers plus one validating gate, all in `StoredVariableHelper`.**
`ModelGenerator.generateFile` evaluates every entry's `conditionExpression` but renders the Handlebars template
of *every* entry regardless of the result (the condition only decides whether the file is written). Anything a
Handlebars helper does therefore happens on every generation. Hence the split:
- constant `SYSTEM_ACTOR_FRONTENDS = "systemActorFrontends"` and list parsing (trim, drop empties, de-duplicate);
- *pure, never throw* (usable from Handlebars and SpEL): `isFrontendActor(ActorType)` (`kind != SYSTEM` or its
  `fQName` listed), `frontendActorTypes(Collection<ActorType>)` (filter, order preserved), and
  `hasFrontendActors(model)`: false only when *the model* (all `ActorType`s of the model's ResourceSet, never the
  `actors`-filtered `actorTypes`) has at least one SYSTEM actor and no frontend actor; a model with no actor at
  all keeps today's output (true). Aggregators are model-level so a run limited to a SYSTEM actor cannot switch
  off (and let the generator delete) the HUMAN actors' aggregators;
- *validating* (SpEL only): `systemActorFrontendsValid(model)` returns `true` or throws (D3). It is called only
  from `conditionExpression`s, after the module flag, so SpEL `&&` short-circuiting decides whether validation
  runs.
No caching: the actor set is recomputed per call from the ResourceSet (a handful of actors, cheap). `ModelCache`
deliberately joins the scopes of runs that share a ResourceSet, so it must not hold anything that depends on a
generator parameter (selection results, "already logged" flags). The actor collection is an explicit argument
(`#actorTypes` / `actorTypes`, `#model` / `model`) rather than read from the ThreadLocal map, which is an engine
detail. *Alternative:* the existing `EsmProjectHelper` (`-common`, model-derived helpers such as `pathName`) —
rejected, these are driven by a generator parameter like every other `StoredVariableHelper` method, and
`StoredVariableHelperTest` already covers parameter parsing. *Alternative:* filter actors in `EsmGenerator` via
`actorTypePredicate` — rejected: it would also drop backend per-actor output and change `judo-meta-esm`.

**D2 — Sites switch from "all actors" to "frontend actors".**
- The 5 frontend `actorTypeBased` entries (`frontend-react/actor/*` ×3, `e2e/actor/pom.xml`,
  `launcher/RunFrontend.launch`) get `&& #systemActorFrontendsValid(#model) && #isFrontendActor(#actorType)`
  after their existing module flag.
- The 11 frontend/e2e aggregator/model entries in `fullstack-project.yaml` (incl. `e2e/gitignore`) get
  `&& #systemActorFrontendsValid(#model) && #hasFrontendActors(#model)` after their existing flag.
- Handlebars: the 6 loops become `{{# each (frontendActorTypes actorTypes) as |actorType| }}`; the 6 frontend/e2e
  conditions in `pom.xml.hbs`, `model/pipeline.yaml.hbs`, `karaf-features/pom.xml.hbs` and
  `feature.xml.model-bundles.fragment.hbs` also require `(hasFrontendActors model)`. Handlebars never calls the
  validating helper.
- Whitespace of the edited Handlebars blocks must render unchanged for HUMAN-only models (D4 byte identity).
  The no-arg `shouldGenerateFrontendModule()` keeps meaning "the user flag"; root templates are untouched.
Fragment partials (`pipeline.yaml.generator-ui-*`) are only reached through the filtered loop, so project
overrides of those fragments (RackInspect) keep working and their name checks become redundant.

**D3 — `systemActorFrontends` format and validation.**
Comma-separated fully qualified actor names, the same `fQName` string the templates already render for the
actor (`actorType.fQName`, e.g. `rackinspect::services::ai_service::AiService`). `systemActorFrontendsValid`
throws `IllegalArgumentException` when an entry is not the `fQName` of a SYSTEM actor among *all* actor types
of the model; the message names the entry and lists the SYSTEM actors' `fQName`s. Because `ModelGenerator`
rethrows a failed SpEL condition as "Could not evaluate condition expression" *without* the cause, the helper
logs the same message at ERROR before throwing; several entries may evaluate it in parallel, so the line may
appear more than once (accepted; no shared "logged" state, see D1). Validation runs exactly when at least one
frontend-side module flag (frontend, e2e, launcher) is on, independent of the model's actors; with all three off
the parameter is inert. *Alternative:* validate from an always-evaluated root entry — rejected, it would add a
helper call to every project for a parameter that has no effect there. *Alternative:* silently ignore unknown
names — rejected, a typo would silently drop a wanted frontend. *Alternative:* match simple `name` too —
rejected, ambiguous across packages.

**D4 — Tests: build-time SYSTEM fixtures, generation-only variants, a pipeline baseline.**
Northwind (`judo-meta-esm` northwind-model) has five HUMAN actors and no SYSTEM actor; changing it would ripple
through every Northwind consumer. In the `-test` module:
- *Fixtures*: new executions in the `initialize` phase (before every `generate-sources` generation) unpack
  `northwind-esm.model` into their **own** directory (`target/fixtures/`, never `esm/root/model/`, which the
  Northwind invoker build uses) and rewrite `kind="HUMAN"` → `kind="SYSTEM"` for `ExternalUser`
  (`northwind-system.model`) and for all actors (`northwind-systemonly.model`). Variants reference them with a
  plain file path in `<esm>` (`getArtifact` accepts non-`mvn:` paths).
- *Variants* (application templates only, `validateModels=false`, generation-only like `nofrontend`), all with
  `generateLauncherModule=true` and `generateE2eModule=true` (both default `false`) so launcher and e2e sites are
  exercised: `systemactor`, `systemactor-optin` (`systemActorFrontends=<ExternalUser fQName>`),
  `systemactor-workflow` (`usePipeline=false`) with its reference `northwind-launcher-workflow` (Northwind,
  `usePipeline=false`, same flags), `systemactor-filtered` (`actors=<ExternalUser>`), `systemonly`,
  `inert` (all frontend-side modules off, bogus list), `upgrade` (Northwind, then `northwind-system.model` into
  the same directory), and `northwind-launcher` (HUMAN-only Northwind, same flags) as the reference for the
  opt-in comparison and for HUMAN launcher/e2e byte identity. They are never invoker-built, so ESM validation rules on SYSTEM actors
  sharing access points with HUMAN actors (`relationFeature.evl`) do not apply to the fixtures.
- *Assertions*: new `SystemActorFrontendTest` (modelled on `PipelineLayoutTest`, `GeneratedTrees`, `Poms`):
  presence/absence per spec, opt-in tree equals Northwind's tree for `ExternalUser` paths, workflow variant
  omissions, `systemonly` has no `frontend-react/`/`e2e/` and every listed `<module>` exists, backend files equal
  between `systemactor` and `systemactor-optin` (excluding `.generated-files*`, as `GeneratedTrees.files` does),
  and between `systemactor` and `northwind-launcher` (same model except `ExternalUser.kind`): every file outside
  `frontend-react/`, `e2e/`, `launcher/` identical, and `model/pipeline.yaml` / Karaf files identical after
  removing exactly `ExternalUser`'s UI generators / frontend dependency and bundle lines. This catches a
  backend regression that the opt-in comparison (same template on both sides) cannot.
  `GeneratedTrees.frontendActors()` lists `application/frontend-react` and must tolerate its absence.
- *Byte identity, both layouts*: `WorkflowByteIdentityTest` already covers the workflow layout. Before any
  template edit, the template-generated files of the pipeline-layout tree `esm/root` (+ `application`) and of
  `northwind-launcher` are captured from the current template into `src/test/resources/baseline-pipeline/`; a
  `PipelineByteIdentityTest` compares against it with the same normalisation as `WorkflowByteIdentityTest`
  (root `<revision>`) and excludes files the template does not generate (`verify.groovy`, `model/*.model`,
  `judo-version.properties`).
- *Unit*: `StoredVariableHelperTest` covers parsing (trim, empty, duplicates), `isFrontendActor`, filtering order,
  `hasFrontendActors`, the unknown-entry and HUMAN-entry exceptions and their message, and validation against
  the ResourceSet rather than the passed subset (EMF actors built in-memory).
- *Not automated*: the end-to-end generation-failure message through the Maven plugin, and a full reactor build
  of a SYSTEM-only project (manual-only rows in `test-plan.md`).
- *Documentation*: `systemActorFrontends` is documented in the template repository (`README.md` parameter table,
  `doc/`), **not** in generated root files (`generator-parameter.properties.hbs`, `README.adoc.hbs`), which would
  break byte identity.

**D5 — `judo-tatami-tests` only bumps the template version.**
Its models have no SYSTEM actor (checked: no `kind="SYSTEM"`), so generated projects must not change; its
regular generate-and-build is the product-level regression gate (green build). Byte identity is proven in the
template module (TP-15/TP-16), not here: the product harness has no develop-tree comparison. No new test model there.

## Risks / Trade-offs

- [Existing projects lose a SYSTEM-actor frontend they used] → on regeneration the engine deletes every file
  listed in the previous `.generated-files-<actor>` that is no longer produced (unless `.generator-ignore`
  covers it): the SYSTEM actor's `frontend-react/<S>/pom.xml`, `generator-parameter.properties`,
  `e2e/<S>/pom.xml` and its launcher go away, its `<module>` and bundle entries disappear.
  `frontend-react/<S>/.generator-ignore` lists itself, so it protects itself and stays. What remains is that file
  plus the earlier UI-generator output in `frontend-react/<S>/` and `e2e/<S>/`, with no pom — inert (not in the reactor, not matched by `judo.sh`'s `find … -name pom.xml`) but clutter.
  **BREAKING** in proposal + release note: delete both folders, or set `systemActorFrontends` before
  regenerating to keep the frontend. A `SystemActorFrontendTest` case regenerates the `systemactor` variant over
  a Northwind-generated tree to pin this behaviour.
- [Template overrides of `frontend-react/pom.xml`, `e2e/pom.xml`, `karaf-features/pom.xml`, `feature.xml` in a
  project's `.generator-ignore`] → unaffected (ignored files are not regenerated); documented in the release
  note that they can be dropped.
- [The helper exception surfaces wrapped in a Handlebars/SpEL exception] → unit test asserts the message;
  the end-to-end failure output is a manual-only check.
- [Handlebars sub-expression helpers with collection arguments] → `StaticMethodValueResolver` helpers already
  take model arguments (`plainName actorType.fQName`); a collection argument is new and is covered by the
  `systemactor` variant failing loudly if unsupported. Fallback: a block helper
  `{{# eachFrontendActor actorTypes }}` or a SpEL-computed context variable via the entry's factory expression.
- [Launcher path uses the actor's short `name`] → two actors with the same short name in different packages
  already share one launcher path today; with a HUMAN/SYSTEM pair the SYSTEM actor's stale-file pass could delete
  the shared file. Pre-existing path collision, not introduced here; out of scope (recorded for a follow-up).
- [A model with no frontend actor] → the root `README.adoc` and `judo.sh` still describe frontend build modes
  (known limitation, spec'd).
- [esm2ui still emits a UI application for SYSTEM actors] → accepted; nothing consumes it. Filtering there would
  widen scope to `judo-tatami-client`.

## Migration Plan

1. Merge template PR, then `judo-tatami-tests` version bump (rank order), then superproject develop versions.
2. Projects with SYSTEM actors: either set `systemActorFrontends` before regenerating (keeps the frontend), or
   regenerate and delete the remaining `frontend-react/<actor>` / `e2e/<actor>` folders plus any
   `.generator-ignore` entries / fragment overrides that only existed as the workaround. Entries in
   `.generator-ignore` protect their files from deletion, so the workaround files stay until removed by hand.
3. Rollback: revert the template PR; output returns to "frontend for every actor"; no data or schema impact.

## Doubt Review

Three fresh-context `doubt-reviewer` cycles (single-model, author's model, no inherited context), then one
cross-model cycle on `@propose-review-3` (GPT family; first attempt hit the Codex usage limit, retried after a
successful probe; `@propose-review-1` model-not-available, `@propose-review-2` stalled on the first attempt).
No unresolved blocker or major finding.

| cycle | # | severity | finding | resolution |
|---|---|---|---|---|
| 1 | 1 | blocker | SYSTEM fixture produced after generation (`process-test-resources`) and over the Northwind invoker model | D4: own `initialize` executions into `target/fixtures/`, file path in `<esm>` |
| 1 | 2 | major | documenting the parameter in generated root files breaks byte identity | D4: document in template repo only |
| 1 | 3 | major | no byte-identity check for the pipeline layout | D4/TP-15: `baseline-pipeline` + `PipelineByteIdentityTest` |
| 1 | 4 | major | validation against `actors`-filtered subset | D1/D3: validate against the ResourceSet; TP-7 |
| 1 | 5 | major | validation short-circuited when frontend off, spec said unconditional | spec: inert when no frontend-side module; TP-19 |
| 1 | 6 | major | stale-folder consequences misdescribed | Risks + Migration rewritten (see cycle 2 #1) |
| 1 | 7 | major | SYSTEM-only reactor build not executable in `-test` | spec: structural "every module exists"; build → TP-22 manual-only |
| 1 | 8 | major | generation-failure test impossible in `-test` | unit (TP-5/6) + TP-21 manual-only |
| 1 | 9–14 | minor | SpEL `#` syntax, site count, fixture validation, Keycloak claim, module-change wording, root README | fixed in D2/Context/D4/spec/proposal; README = known limitation |
| 2 | 1 | major | engine *does* delete stale `.generated-files-<actor>` entries | Risks/Migration/spec requirement "Regeneration…"; TP-17 |
| 2 | 2 | major | aggregator rule on filtered `actorTypes` would delete HUMAN aggregators | D1: `hasFrontendActors(model)` model-level; TP-18 |
| 2 | 3 | major | launcher (default off) never exercised | variants enable launcher + e2e; `northwind-launcher` baseline |
| 2 | 4 | major | launcher condition validates although spec said frontend/e2e only | spec trigger = frontend, e2e or launcher |
| 2 | 5–9 | minor | D3 wording, wrapped SpEL cause, baseline exclusions, template-local spec deltas, memo leak | ERROR log, exclusions, module deltas listed, `ModelCache` scope |
| 3 | 1 | major | `frontend-react/<S>/.generator-ignore` protects itself, never deleted | spec/Risks/TP-17 corrected |
| 3 | 2 | major | zero-actor model would lose aggregators (byte identity) | rule = "has SYSTEM actor and no frontend actor"; TP-4, new spec scenario |
| 3 | 3 | major | backend-equality scenario fails on `.generated-files*` | excluded in spec + TP-12 |
| 3 | 4–6 | minor | HUMAN-only launcher typo not validated; log spam; workflow requirement contradiction; `EsmProjectHelper` exists; `GeneratedTrees.frontendActors()` on missing dir | validate-first in `isFrontendActor`, once-per-run log, MODIFIED workflow requirement, D1 text, D4 note |

Cycle-3 fixes were applied without a fourth cycle (bounded loop, 3 cycles); they are textual corrections
verified against the cited source lines.
| X | 1 | blocker | engine renders every Handlebars template even when the condition is false, so validating helpers in Handlebars break `inert` | D1/D2/D3: Handlebars helpers pure; validation only via SpEL `systemActorFrontendsValid(#model)` after the module flag |
| X | 2 | major | TP-13 compared launcher-enabled variant with launcher-less `root-workflow` | new reference variant `northwind-launcher-workflow` |
| X | 3 | major | `actors`-filtered regeneration does not clean the SYSTEM actor | spec scoped to runs that include `S`; TP-17 extended |
| X | 4 | major | launcher path keyed on short name; HUMAN/SYSTEM same-name collision | pre-existing collision, accepted, recorded in Risks for follow-up |
| X | 5 | major | `ModelCache` joins scopes across runs; parameter-dependent caching / log flags unsafe | no caching, no shared log flag (duplicate ERROR lines accepted) |
| X | 6 | major | TP-20 claimed byte identity the product harness cannot check | TP-20 = green generate+build; byte identity stays in TP-15/16 |
| X | 7 | major | TP-12 compared two outputs of the changed template only | TP-12(b): `systemactor` vs `northwind-launcher` incl. `pipeline.yaml`/Karaf minus `E`'s lines |
| X | 8 | minor | pipeline-files requirement ignored `generateFrontendModule` | delta conditioned on frontend module + frontend actor |

(X = cross-model cycle.)

