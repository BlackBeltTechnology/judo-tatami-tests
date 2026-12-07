## Context

Part of feature: **adopt-yaml-pipeline**

## Upstream Changes

## Upstream Module Changes

### judo-tatami-client


### judo-tatami-pipeline


### judo-esm-fullstack-project-template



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

## Context

Today the generated project builds models in three places:

```
 application/model           judo-tatami-workflow-maven-plugin:default-workflow   (server models)
 frontend-react/model        judo-tatami-client-workflow-maven-plugin             (esm2ui, again)
 e2e/model                   judo-tatami-client-workflow-maven-plugin             (esm2ui, again)
 sdk|internal|rest|app       judo-*-generator-maven-plugin:generate               (PSM generators)
 frontend-react/<actor>      generate x2 (ui-react, ui-typescript-rest)
 e2e/<actor>                 generate x1 (playwright-e2e)
```

The reference implementation is RackInspect develop `c7e8f227` (#259):

```
 application/model           judo-pipeline-maven-plugin:execute  <- pipeline.yaml
                               stages: esm2psm .. rdbms2liquibase, esm2ui   (engine ZETA, parallel)
                               generators: psm-sdk, psm-internal, psm-rest, psm-app,
                                           ui-react, ui-typescript-rest, ui-e2e
                               targetDirectory = each old destination
 frontend-react/model,       maven-resources-plugin:copy-resources of <model>-ui.{model,json}
 e2e/model                     + provided dep on -application-model (reactor order only)
 module poms                 checksum / resetChecksum / synchronizeGitignore only
```

Measured there: full build about 2:20 down to about 1:47. The model files are equal to the workflow output,
except DB table and foreign-key order and the UI model `version` field. All upstream blockers (JNG-6445,
6446, 6450, 6451, 6452, 6454) are merged on judo-ng develop. `versions` develop pins
`judo-tatami-pipeline-version` `890915fa` (2026-12-03).

Constraints verified on judo-tatami-pipeline `origin/develop`:
- `YamlConfigLoader` expands `${...}` from raw pom properties, then system properties. An undefined key throws
  `ConfigException("Undefined property")`.
- `TemplateUriResolver` fails on a template URI that does not resolve.
- `GeneratorWork` fails on a missing `parameterFiles` entry ("parameter file does not exist").
- Every generated file is checksum-tracked (`.generated-files*`). Projects protect hand edits with
  `.generator-ignore`.

## Goals / Non-Goals

**Goals:**
- Generated projects use the pipeline layout by default (`usePipeline=true`), with no hand edits.
- `usePipeline=false` output is byte-identical to today's template output (D2).
- Generated sources land in the same files: same `targetDirectory`, same `.generator-ignore` and
  `.generated-files-*` (C3).
- `judo.sh` build modes keep their meaning (D8).

**Non-Goals:**
- Changing `judo-tatami-pipeline` or any generator.
- RackInspect-specific edits: scheduler `osgi-liquibase`, test-pom `judo.queryModel.mode`, ai_service module
  removal, Karaf `epsilon-runtime` fragment.
- Removing the workflow layout. That is a later change.
- UI validation. The pipeline has no UI validation stage (known gap, documented).
- Byte-for-byte equality with RackInspect's `pipeline.yaml`. RackInspect is the behavioural reference; D3
  lists the deliberate differences.

## Decisions

### D1: `shouldUsePipeline()` = flag (default `true`) AND model module
`StoredVariableHelper.USE_PIPELINE = "usePipeline"`. `shouldUsePipeline()` returns `true` when unset, the
parsed value otherwise, and **always `false` when `shouldGenerateModelModule()` is false**. Without the model
module there is no pipeline run, so the module poms must keep their own `generate` executions. Every
pipeline branch, in templates and registry, tests only `shouldUsePipeline`.
*Alternative:* two template sets. Rejected: duplicated files that drift apart.

### D2: Branch inside the existing templates; the `else` branch is today's text verbatim
Each affected template wraps only the differing blocks in `{{# if shouldUsePipeline }} … {{ else }} … {{/ if }}`.
Branch tags (`{{# if }}`, `{{ else }}`, `{{/ if }}`) MUST stand alone on their own lines, so Handlebars strips
the line and the `else` branch introduces no whitespace. A tag never shares a line with content; for a one-line
addition such as the version property, the tag lines wrap that line.
Everything new appears only in the pipeline branch or in files registered under `#shouldUsePipeline()`:
- `judo-tatami-pipeline-version` and the UI template version properties;
- the override placeholders;
- the per-actor parameter files.

No unrelated cleanup rides along. The stray space in `<judo-tatami-version>{{ judoTatamiVersion }} </…>`
stays and goes to a separate ticket. `usePipeline` is read like the `generate*Module` flags: from
`generator-parameter.properties` (the generator's `parameterDirectory`) or from plugin `templateParameters`.
The template does not add the key to the generated file (that would change workflow-mode output). The
README documents adding `usePipeline=false` there, and a test generates through that file (template-test).

### D3: `model/pipeline.yaml.hbs` (behaviour per RackInspect, values from today's templates)
- **Stages:** fixed list (`esm2psm`, `psm2asm`, `psm2measure`, `asm2expression`, `asm2query`, `asm2keycloak`,
  `asm2script`, `script2operation`, `asm2rdbms`, `rdbms2liquibase`, `esm2ui`), `engine: ZETA`,
  `parallel: true`.
  - `asm2rdbms.dialects` is rendered by a new helper `dialects(sqlDialects)`: split on `,`, trim, drop
    empties, default `["hsqldb"]` (today's `dialectList` default).
  - `properties` maps the eight `rdbms*` keys.
- **Validation:** `enabled: ${pipeline.validateModels}`, `framework: zeta`.
- **Generator fields**, complete list per entry: `name`, `enabled`, `engine`, `type`, `uris`, `classpath`,
  `contextAccessor`, `scanPackages`, `applications`, `targetDirectory`, `parameterFiles`,
  `templateParameters`, `validateChecksum`. Sources:
  - `uris`, `type`, `templateParameters`, `scanPackages`, `contextAccessor`, `applications`: today's
    `generate` executions in the module poms.
  - `classpath`: today's plugin `<dependencies>` of those executions, plus the helper URIs the old shared
    plugin realm supplied implicitly (`sdk-core-operation` for internal/app, `sdk-core-osgi` for app;
    found empirically by RackInspect).
  - `engine`: `psm` or `ui`.
- **PSM generators:** `psm-sdk`, `psm-internal`, `psm-rest`, `psm-app`. Each is guarded by its
  `shouldGenerate*Module` flag.
- **Model inputs:** the plugin execution sets `config`, `esm` (`${maven.multiModuleProjectDirectory}/model/${model-name}.model`,
  or the `esmModel` override that today's `model/pom.xml.hbs` honours), `modelVersion` (`${model-version}`) and
  `destination` (`${project.basedir}/target/generated-resources/model`). It stays inside the existing
  `create-models` profile (`!skipModels`), as in the reference. So do the D4b clean filesets: `-DskipModels`
  must not delete sources it will not regenerate. Without `esm` the mojo logs "No ESM model
  specified" and silently builds nothing.
- **UI generators:** `{{# each actorTypes }}`, frontend/e2e flag-guarded.
  - Names are `ui-react-<actorPath>`, `ui-typescript-rest-<actorPath>`, `ui-e2e-<actorPath>`, so they stay
    unique with several actors. *Deliberate difference from RackInspect's unsuffixed single-actor names.*
  - `classpath`: the subset the reference proved sufficient (ui-react and ui-typescript-rest:
    `judo-ui-typescript-rest-commons`; ui-e2e: `judo-ui-react` + `judo-ui-typescript-rest-commons`), not the
    full plugin `<dependencies>`.
  - `templateParameters` for ui-react are today's actor-pom values, rendered from the **same template
    parameters and defaults** as `frontend-react/actor/pom.xml.properties-definition.fragment.hbs`: `appVersion`,
    `muiLicensePlan` and `appScope` (only when set), the override directory (`overrideDirectory` when it is a
    plain path relative to `frontend-react`, default `generator-overrides`; Maven expressions such as
    `${project.parent.basedir}` do not resolve in the model module, so such a value is a documented migration
    item), plus `uiMetaVersion`, `nodeInstallDir`, `appModelName`,
    `nodeVersion`. Add `pnpmVersion` (the old plugin received it camel-cased from the pom). The e2e
    `targetDirectory` follows the same default as today's `${generation-target}`. A project that set any of
    these parameters gets the same UI output in both modes. A project that overrode the actor fragment itself
    moves that override to the pipeline fragment (migration).
  - Single-actor application mode changes only `Web-ContextPath`, not directories, so no branch is needed. A
    test scenario covers it.
- **Customisation hooks:** every generator entry is its own fragment, overridable (replaced) through
  `generator-overrides`:
  - `model/pipeline.yaml.generator-psm-sdk.fragment.hbs`, `…-psm-internal…`, `…-psm-rest…`, `…-psm-app…`;
  - `…-ui-react…`, `…-ui-typescript-rest…`, `…-ui-e2e…`, rendered once per actor with the actor in context;
  - `model/pipeline.yaml.extra-generators.fragment.hbs` (empty).

  A project changes a generator (e.g. RackInspect's extra `judo-psm-generator-sdk-core-guice` URI and
  `guicePrefix` on psm-internal, added by its own #38) by overriding that one fragment.
- **Template variables:** `GeneratorWork` resolves template variables from the **model module's** project
  properties first, then `templateParameters`, then parameter files. The old per-module plugins saw their own
  module's properties, camel-cased. The model pom therefore carries the properties the generators read today
  (node/pnpm, UI template versions). A project that fed further variables through module-pom properties moves
  them to the generator fragment or to `model/pom.xml.extra-properties.fragment.hbs` (migration).
- **Dialect shape:** each dialect renders as a map entry `- name: <dialect>`. `YamlConfigLoader.parseDialects`
  silently drops non-map items and the translator then falls back to the default dialect. The content test
  parses the YAML and asserts the names.
- **Overrides:** both override URIs are always listed (`../frontend-react/generator-overrides/ui-react`,
  `…/ui-typescript`), backed by D5. *Deliberate difference from RackInspect, which dropped
  `ui-typescript` because the folder was missing.*

### D4a: Generated files the build needs are tracked, not gitignored
The generated root pom's `synchronize-application-gitignore` keeps every application-generated file out of
`application/.gitignore` only if it matches `ignoredFiles` (today `pom.xml,**/pom.xml,**/gitkeep,…feature.xml`).
In pipeline mode, `ignoredFiles` gains `model/pipeline.yaml` and `**/generator-parameter.properties`. A fresh
clone then has the pipeline config and the parameter files without running a generate first. Without this the
mojo would fall back to "Pipeline config not found — using defaults".

### D4b: `clean` must not wipe what the model module generated
The PSM generators write into `../sdk|internal|rest/target/generated-sources`. A reactor `mvn clean install` runs
each module's `clean` in turn, so `sdk|internal|rest` would delete the sources that `application/model` produced
earlier in the same build. In pipeline mode:
- the `maven-clean-plugin` default execution of `sdk|internal|rest` excludes `generated-sources/**`;
- `application/model`'s `clean` gets filesets that delete `../sdk|internal|rest/target/generated-sources`.

The model module is ordered first by the reactor (they depend on it), so stale sources are still removed
exactly once per clean build. `judo.sh` never runs `clean`, which is why RackInspect did not hit this.

### D4c: Model-pom customisation hooks
Today `model/pom.xml.hbs` has no fragment includes, so a project-specific model-pom change (e.g. RackInspect's
CLI profile) can only be kept with `.generator-ignore`. That is exactly what blocks migration. The pipeline
branch adds `model/pom.xml.extra-properties.fragment.hbs`, `model/pom.xml.extra-plugins.fragment.hbs` and
`model/pom.xml.extra-profiles.fragment.hbs` (empty by default) in the template's fragment convention.

### D4: Model-module properties (pipeline branch of `model/pom.xml.hbs`)
- Alias properties `pipeline.validateModels = ${validateModels}` and
  `pipeline.validateChecksum = ${validateChecksum}`, so `-D` overrides reach the raw-property reader.
- `node-version`, `pnpm-version`, `node-install-dir` (same values and defaults as
  `frontend-react/pom.xml.hbs`), and `judo-ui-react-template-version`,
  `judo-ui-typescript-rest-template-version`, `judo-ui-e2e-template-version` from the same parameters that
  `frontend-react/pom.xml.hbs` and `e2e/pom.xml.hbs` use. RackInspect defines all six in its model pom;
  without them config loading fails with "Undefined property".
- No enforcer guard: Maven resolves plugin versions while planning the project, before any mojo runs, so an
  enforcer rule cannot run before a blank `<version>` fails. A project whose `judo-version.properties` predates
  the key therefore fails at plugin resolution, with Maven naming `judo-pipeline-maven-plugin` and its empty
  version. The README maps that error to its remedy, `judo.sh update`, which writes the key from `versions`
  (RackInspect's update produced it, develop `c7e8f227`).

### D5: Placeholders the pipeline needs (pipeline mode only)
- `frontend-react/generator-overrides/ui-react/gitkeep` and `…/ui-typescript/gitkeep`. The name follows the
  template convention (`app/src/main/java/gitkeep`), which the generated `synchronizeGitignore`
  `ignoredFiles …,**/gitkeep` keeps out of `.gitignore`. The override URIs then resolve in a fresh clone too.
- Per actor, `frontend-react/<actorPath>/generator-parameter.properties` with a comment header and no keys.
  The pipeline requires every `parameterFiles` entry to exist; the old plugin read the file only if
  present. Users who edit it add it to the actor's `.generator-ignore` (standard JUDO practice). The
  ui-typescript-rest generator uses the same file; ui-e2e lists none, as in the reference.

### D6: Version wiring
- `<judo-tatami-pipeline-version>{{ judoTatamiPipelineVersion }}</…>` goes into
  `pom.xml.judo-properties-definition.fragment.hbs`, inside `{{# if shouldUsePipeline }}`.
- The template's root pom gets a `judo-tatami-pipeline-version` pin. The test pom passes
  `judoTatamiPipelineVersion` in the application execution and in the root (plugin-level) configuration.
- Generated projects read `judo-version.properties` (`properties-maven-plugin`), and its keys reach the
  templates camel-cased (`judo-tatami-version` -> `judoTatamiVersion`; RackInspect's reference relies on the
  same mapping for `pnpm-version` -> `pnpmVersion`). `judo.sh update` writes the keys from `versions`, which
  carries `judo-tatami-pipeline-version` (`890915fa`). Evidence: RackInspect's `judo.sh update` wrote the key
  (develop `c7e8f227`). A task re-proves the chain on generated Northwind; D4's enforcer covers stale files.

### D7: Verification
- `mvn clean install` (Java 21) must actually build the generated Northwind project. Today the invoker's
  `projectsDirectory` is `${generatedProjectDirectory}` and `cloneProjectsTo` is `${integrationTestDirectory}`,
  both defined nowhere, and the invoker report is empty. Task 1.0 sets both to defined paths with
  `pomIncludes` = `pom.xml` (so the generated root is the invoked project, not `*/pom.xml` children) and proves
  it with a non-empty, green invoker report before anything else relies on it.
- Content assertions (no `generate` goal, generator entries per actor, …) are a JUnit test in the template-test
  module that reads the generated trees in the `test` phase. `requireFilesExist` cannot check content.
- C2 regression: generate Northwind with `usePipeline=false` using the **current develop template** (baseline,
  committed as a test resource) and the changed template. Exclude the derived `.generated-files*` checksum
  files, normalise `[0-9]{8}_[0-9]{6}_[0-9a-f]{8}_[A-Za-z0-9_]+` to `V`, then `diff -r`. The diff must be
  empty.

### D8: judo.sh modes and skip switches in pipeline mode
All generation now runs in the model module, so the existing switches are mapped onto generator `enabled:`
aliases defined in the model pom. Each defaults to `true` and is set to `false` by a profile activated by the
existing property:

The aliases are pom properties that default to `true`. The plugin reads raw pom properties, so a `-D` on the
alias itself would be ignored. Each alias is switched off only by a **profile** that a skip property activates:

| Alias (generator `enabled:`) | Profile activated by | Generators |
|---|---|---|
| `pipeline.generate.psm` | `skipGeneratePsm` (new) | psm-sdk, psm-internal, psm-rest, psm-app |
| `pipeline.generate.uiReact` | `skipGenerateFrontendReact`, `skipFrontendReact`, `skipReact`, `skipFrontendModel` | ui-react-* |
| `pipeline.generate.uiServices` | `skipGenerateServices`, `skipFrontendReact`, `skipReact`, `skipFrontendModel` | ui-typescript-rest-* |
| `pipeline.generate.uiE2e` | `skipGenerateE2E`, `skipE2E` | ui-e2e-* |

The existing switches keep their meaning. The frontend module-removal switches (`-F` = `-DskipReact
-DskipFrontendModel`, `-DskipFrontendReact`) also stop the React and services generators, and `-DskipE2E` stops
the e2e ones. `-F` alone does not skip e2e generation, as today `-F` does not skip the e2e module. `esm2ui` itself
still runs (about 4 s).

`judo.sh.hbs`, pipeline branch only:
- the frontend-only build runs `install -f application/model -DskipGeneratePsm` before frontend-react.
  *Deliberate improvement over the reference*, which regenerates PSM sources there too.
- `-a` (application only) is **unchanged**, as in the reference: it builds `app` against installed artifacts
  with `-DskipModels`. A new custom operation needs a build that includes `application/model` (documented).
  Adding `model` to `-a` would rerun every generator and compile against a stale installed sdk.
- `-M` (`skipModels`) now also skips generation (the pipeline runs inside the `create-models` profile), and
  `judo.sh` prints one line saying so. **Behaviour change:** today `-M` still generates code in each module from
  the installed model artifact; in pipeline mode it relies on the sources of a previous full build (they
  survive because the clean filesets sit in the same profile). `-M` after `judo.sh prune` or a fresh clone
  therefore needs one full build first. Documented.

*Trade-off:* `-DdialectList=…` (including reckless mode's `-DdialectList=$dbtype`), `-DuseCache` and
`-Drdbms*` no longer affect model generation. In reckless mode the database that judo.sh starts must be one of
the project's `sqlDialects`. Dialects are
rendered into `pipeline.yaml` from `sqlDialects` at generation time, the pipeline has no cache switch, and
`rdbms*` are read as raw pom properties. A `dialectList` override in `pom.xml.model-properties-definition.fragment`
likewise has no effect on the pipeline; projects change `sqlDialects` and regenerate. Documented, as
RackInspect did.

### D9: Input-form call actions never self-target (judo-tatami-client esm2ui, ETL + Zeta; scope expansion)
Root cause (diagnosis spike 2026-12-04, `.orchestra/features/adopt-yaml-pipeline/spike-root-cause.md`):
- The JNG-6004 "recursive outputs" rule (`634b62b62`, 2024-11) sets an output page's operation-call action to
  target **the output page being built** when the called operation's input target equals the page operation's
  input target:
  - ETL: `judo-tatami-esm2ui-etl/src/main/epsilon/transformations/ui/modules/ui/operationFormOutput.etl:51-52`;
  - Zeta port: `judo-tatami-esm2ui/.../zeta/transformations/ui/OperationFormOutputTransformations.java:345-361`.
- JNG-6004 ("Recursive mapped output views cause build errors", Done) introduced it to stop an operation whose
  output type exposes the same operation from generating output pages without end: the recursive call action
  reuses the current output page. For a parameterless operation this is a meaningful in-place re-run, which
  ui-react renders as `navigate(routeTo<Self>)` and which compiles.
- For an operation with an input form (`OpenOperationInputFormActionDefinition`), a self-target is meaningless.
  ui-react's input-form fragment then calls an opener that only dialogs declare, which is the TS2552.
- ETL and Zeta produce the identical defect. The OrderInfo copy escapes only through an evaluation-order accident:
  it is built re-entrantly and then overwritten.

Fix, in both engines together (doctrine "ETL and Zeta move together"): apply the self-target only when the called
operation has no input parameter.
- ETL `operationFormOutput.etl:51`: `if (not operationForm.hasInputParameter() and op?.input?.target == …)`.
- Zeta `OperationFormOutputTransformations.java:359`:
  `if (!EsmOperationFormExtensions.hasInputParameter(operationForm) && opInputTarget == formOpInputTarget)`.
- With the guard the recursion protection stays: an input-form action targets the input page, never a new output
  page, so generation still terminates (spike, patched runs).
- Update the rule's rationale comment in `OperationFormOutputTransformations.java` (~348-361; ETL-mirror and
  Epsilon null-semantics note) and record the shared change in `docs/ETL_ZETA_DIFFERENCES.md` (or as an intended
  shared change).

Blast radius (patched copies, both engines):
- Northwind: exactly 2 actions change, the `changeShipment` call copies on the InternationalOrderInfo output page
  for InternalUser and AuthInternalUser. They now target `_sRFjSvKf…/OperationUnmappedInputPageDefinition`.
- 0 changed lines for the 9 judo-tatami-tests models and RackInspect (13 legitimate self-targets kept).
- 0 judo-ui-react itest fixtures affected.

judo-ui-react-template is not changed. A defensive generation-time guard there is an optional follow-up ticket.

Regression:
- an ETL+Zeta dual test in `judo-tatami-esm2ui-etl/.../dual/` (`runDualOn(NorthwindEsmModel.fullDemo())`) asserts
  the 2 targets in both engines, plus the invariant "no `OpenOperationInputFormActionDefinition` /
  `OpenOperationInputSelectorActionDefinition` action targets its container";
- a pin test keeps the parameterless self-target on a **checked-in** copy of the ActionGroupTest ESM model in
  judo-tatami-client test resources, so it runs in the module's standalone CI;
- a blast-radius test compares every output-page call target of the judo-tatami-tests models with a golden
  captured before the fix. It reads `../../judo-tatami-tests/models` and skips when they are absent (as
  `Esm2UiTatamiModelsOrderTest` does), so it runs only in the integrated rank build. Trade-off: documented.
- downstream, the template-test's generated Northwind build turns green (TP-20).

### D10: Feature versions reach generation, in order, without leaking
- **Ordering.** judo-tatami-client is rank 8; judo-tatami-pipeline and the template are both rank 10;
  judo-tatami-tests is rank 11. There is no dependency edge from the template to judo-tatami-pipeline, so the
  order is enforced by the run, not by the graph:
  - this feature runs in `headless` execution mode, where `orchestra.executor.execute_feature` executes the modules
    of a rank **sequentially**; feature-ship drives rank 10 as judo-tatami-pipeline first, then the template;
  - the template's task 1.0b is gated on judo-tatami-pipeline being DONE with a published feature CI version.
- **Who fills the override file.** Template task 1.0b creates `src/test/resources/feature-versions.properties`
  from the feature CI versions of judo-tatami-client and judo-tatami-pipeline (from `./project.py -fv` on the
  feature branch). The feature-ship driver supplies the two version strings in the template agent's prompt.
- **Template-test.** `update-judo-versions` (validate phase) rewrites
  `target/test-classes/esm/root/judo-version.properties` from the judo-versions channel. On the feature branch a
  `feature-versions` profile, activated by the existence of `src/test/resources/feature-versions.properties`, runs
  a `maven-antrun-plugin` `<propertyfile>` step in the `initialize` phase. It writes the file's keys
  (`judo-tatami-client-version`, `judo-tatami-pipeline-version`) over the rewritten file, so every fresh
  `clean install` re-applies them. Properties files outrank `templateParameters` in `EsmProjectGenerateMojo`, so
  the generated Northwind uses them.
- **No leak to develop, sequenced with the merge order.** The file must stay while the upstream fixes exist only
  as feature builds; deleting it earlier sends the template-test back to the unfixed develop esm2ui. So:
  - the file stays through the integrated build and PR creation;
  - in the rank-ordered merge handoff, after the judo-tatami-client and judo-tatami-pipeline PRs are merged and
    their develop versions are in the judo-versions channel, the template's last commit before its own merge
    deletes the file (task 8.5) and re-runs the template-test on the channel.

  The profile is inert without the file. This is a manual handoff step; feature-ship prints it in the merge
  sequence.
- **judo-tatami-tests.**
  - The root `pom.xml` has no `judo-tatami-pipeline-version`, and the test projects' generator configuration
    passes no `judoTatamiPipelineVersion`.
  - `models/*/pom.xml` are generated, by `regenerate-project.sh` from
    `generator-template/src/main/resources/models/model/pom.xml.hbs`. So the parameter goes into that `.hbs`
    (next to `judoTatamiClientVersion`), never into the generated poms.
  - Add the property and add `judo-tatami-pipeline` to its `project-meta.yml` dependencies, so `-fv -up`
    propagates the feature version.
  - `-fv -up` then sets the template, tatami-client and tatami-pipeline feature versions.

### D7 corrections (from the blocked run, 2026-12-04)
- The invoker harness also needs:
  - `projectPostfix=-application` on the application execution (else the application pom shares the root's
    coordinates);
  - `dependency:unpack` of the Northwind ESM into `root/model/northwind.model` (the generated model module
    reads `model/${model-name}.model`);
  - application-execution `parameterFiles` = the root `judo-version.properties` (else version properties render
    empty);
  - invoker skips `skipDocker`, `skipSchemaDocker`, `karafOfflineZip=false`, `skipInstallE2E`.
- Workflow-mode generation (task 1.2) uses explicit `parameterFiles` (root `judo-version.properties` plus
  `workflow-params/generator-parameter.properties`), not a `parameterDirectory`. In
  `EsmProjectGenerateMojo` later sources win (projectProperties < templateParameters < propertiesFiles <
  environment; the `systemProperties` token is not applied by the loop), so the file's `usePipeline=false` wins
  unless an environment variable of the same name is set. The template-test must not set one.
- Fragment templates are `{{> }}` partials and are **not** registered in `fullstack-project.yaml`. Only
  standalone output files (`model/pipeline.yaml`, the `gitkeep` copies, the actor `generator-parameter.properties`)
  are registered.

## Risks / Trade-offs

- [Multi-actor untested by RackInspect] → Northwind has several actor types; the D7 build (after task 1.0) and
  a per-actor entry assertion cover it.
- [`psm-app` writes tracked sources into `app/src/main/java`] → exact old destination; task 7.4 compares
  generated sources file by file against a workflow-mode build.
- [**Partial protection**: a project that lists only some of the affected poms in `.generator-ignore` ends up
  half-migrated] → For example, a protected workflow-mode model pom plus regenerated module poms without
  `generate` gives a build that generates nothing. Mitigations:
  - The migration note names the 10 poms that must move together.
  - The pipeline-mode module poms carry a comment pointing to `application/model/pipeline.yaml`.
  - The release notes call it out.
- [`enabled: ${…}` expansion on generators] → verified for `validation.enabled` in RackInspect, not yet for
  generator `enabled`; task 4.5 checks it before the D8 aliases rely on it.
- [Checksum bookkeeping of the pipeline's `GeneratorWork` vs the old generator plugins] → RackInspect ran
  `judo.sh build -i` green on its existing `.generated-files-*` after the switch (develop `c7e8f227`); task
  7.4 also compares the `.generated-files-*` written by both modes for Northwind.
- [Plugin log noise: `Yaml file not defined …/ui-react/ui-react`] → cosmetic, JNG-6440 issue draft #4.
- [Doubt-review bound overridden by the user (3 cycles, cycle-3 majors folded in but not re-reviewed)] → the
  open risk is carried by stop-gates in the module tasks: 1.0 (the invoker really builds Northwind), 4.5 (generator
  `enabled: ${…}` expansion), 7.7 (schema incremental comparison between modes). Any of them failing stops the
  feature and re-enters planning.
- [Default `true` changes every project's build on its next template bump] → `usePipeline=false` per project.

## Migration Plan

1. Release the template with `usePipeline` defaulting to `true`.
2. A downstream project bumps `judo-esm-fullstack-project-template-version` with `judo.sh update` (this also
   writes `judo-tatami-pipeline-version`) and regenerates.
3. Projects that hand-protected pipeline-related poms (RackInspect):
   - remove **all** of these from `.generator-ignore` / `application/.generator-ignore` together (8 + 2 per
     actor): root `pom.xml`; `application/model/pom.xml`, `frontend-react/model/pom.xml`, `e2e/model/pom.xml`;
     `sdk|internal|rest|app/pom.xml`; `frontend-react/<actor>/pom.xml` and `e2e/<actor>/pom.xml` for every
     actor;
   - a project that protects `judo.sh` (RackInspect does) merges the pipeline branch of `judo.sh` by hand:
     frontend-only model install, `-M` note;
   - **before** regenerating, add an existing hand-written `frontend-react/<actor>/generator-parameter.properties`
     (RackInspect has one with `tablePageLimit` and `useTableRowHighlighting`) to that actor's `.generator-ignore`,
     so the template's empty placeholder does not replace it;
   - delete the hand-written `application/model/pipeline.yaml`, regenerate, and diff;
   - re-apply genuine customisations through the template fragments: model pom fragments, the new
     `pipeline.yaml` fragments of D3. Example: RackInspect's model-pom CLI profile.
   - Customisations of other files (scheduler, test pom, ai_service module removal, Karaf fragment) are not
     touched by this migration and stay protected.
4. Projects not ready: `usePipeline=false` in `generator-parameter.properties`.

Rollback: `usePipeline=false`, or pin the previous template version.
- The database is not touched. The schema content is equal in both modes, but generated RDBMS/Liquibase files
  may differ in table and foreign-key **order**, so switching modes can churn generated schema files and
  `.generated-files-*` checksums. Task 7.4 records the exact per-file differences, and a check runs the schema
  module's incremental comparison between the two modes' models. It must report no change; if it does, this
  is a blocker for the default.
- Customisations moved into the pipeline-only fragments (model-pom fragments, generator fragments) are not
  rendered in workflow mode. A rollback must re-apply them in the workflow-mode poms. The README says so.

## Open Questions

- Keep `useCache` / `dialectList` in pipeline-mode poms (they have no effect there)? Plan: keep them, with a
  comment (D8 trade-off).
- Should `asm2keycloak` always run? Plan: yes, as today's workflow does.

## Doubt Review

Three cycles (the skill's bound). Each cycle ran a single-model `doubt-reviewer` with a clean context and a
cross-model reviewer on `@propose-review-1`. Both got the ARTIFACT and CONTRACT (C1–C9) only.

**Cycle 1** (14 + 10 findings). Fixed:
- missing per-actor parameter files;
- model-module properties (UI template versions);
- UI template parameters;
- gating on the model module;
- the byte-identical `usePipeline=false` branch;
- the `gitkeep` naming convention;
- judo.sh modes;
- the invoker that builds nothing;
- partial-protection migration;
- version fallback;
- the dialects helper;
- the complete generator field list.

Contract misread: C1 means behavioural, not byte, equality with RackInspect, so the per-actor generator names
and the always-listed `ui-typescript` override are deliberate. Noise: single-actor paths (verified: only
`Web-ContextPath` changes).

**Cycle 2** (16 + 8). Fixed:
- plugin `esm`/`modelVersion`/`destination` (without `esm` the mojo silently builds nothing);
- `ignoredFiles` for the generated `pipeline.yaml` and parameter files (D4a);
- reactor `clean` wiping model-generated sources (D4b);
- profile-only alias switching (raw pom properties ignore `-D`);
- UI parameters from the same template parameters;
- `judo.sh` / parameter-file migration;
- model-pom fragment hooks (D4c);
- invoker `pomIncludes`/`cloneProjectsTo`;
- standalone branch tags;
- `-a` kept as in the reference;
- `-F`/`-DskipE2E` mapping;
- the version pin (`890915fa`);
- JUnit content test and test-first helpers;
- baseline definition;
- checksum comparison.

Trade-off: `-Drdbms*` and a `dialectList` fragment override have no effect in pipeline mode (documented).

**Cycle 3** (9 + 6). Fixed:
- dropped the enforcer guard, because plugin versions resolve before any mojo (the README maps the error to
  `judo.sh update`);
- rollback text: fragment customisations and schema-file ordering churn, plus a schema-safety check (task 7.7)
  that blocks the default if the incremental comparison sees a change;
- generator template-variable precedence (model-module properties first; migration note);
- clean filesets inside the `!skipModels` profile, and the `-M` behaviour change documented;
- per-generator fragments, covering RackInspect's own guice generation on psm-internal (its #38);
- dialect map shape asserted on the parsed YAML;
- reference classpath subset;
- `-F` scope corrected;
- invoker goals/skips and the workflow-mode `parameterDirectory` stated.

Trade-offs documented: `overrideDirectory` only as a plain relative path; reckless mode's `-DdialectList`.

**Stop condition:** 3 cycles completed. Every cycle-3 major is folded in, but the reconciled text was not
reviewed a fourth time. The bound was escalated to the user (feature-propose step 3) rather than looped.

### Re-plan review (2026-12-04, after SHIP_IT_BLOCKED at M1.0)

Three rounds, each run by a single-model `doubt-reviewer` with a clean context and by `@propose-review-1` in
parallel, plus one diagnosis spike.

- **Round 1** rejected the first diagnosis (a ui-react self-opener). The self-target was traced to the UI model,
  and the "legitimate recursion" claim and TP-33's premise were disproved (existing fixtures contain self-targets).
- **Round 2** showed the self-target comes from an intentional, ETL-ported rule (JNG-6004), not from an
  inherited-copy lookup. That contradicted an "esm2ui inherited lookup" fix. The open question then went to a
  read-only **diagnosis spike** (pi-dashboard session, `.orchestra/features/adopt-yaml-pipeline/spike-root-cause.md`).
  The spike found:
  - ETL and Zeta produce the same defect;
  - JNG-6004 is about stopping recursive output pages;
  - a self-target is meaningless for input-form actions;
  - the one-guard fix changes exactly 2 Northwind actions and 0 actions in the judo-tatami-tests models and
    RackInspect.
- **Round 3** raised no root-cause objection. It found execution mechanics, all folded in:
  - intra-rank ordering: sequential headless rank 10, plus gate 1.0b;
  - the owner and lifetime of `feature-versions.properties`: 1.0b fills it, 8.5 deletes it in the merge handoff;
  - the judo-tatami-tests `.hbs` source;
  - a standalone TP-31 fixture;
  - no counts in TP-32;
  - the escaped TP-33 regex;
  - TP-34 arms;
  - the comment pointer.

  Unverified: none blocking.

