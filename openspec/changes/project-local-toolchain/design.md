## Context

Part of feature: **project-local-toolchain**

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

See proposal.md (Why). Facts that constrain the approach, verified in the module sources (several corrected by the doubt review, see the end):

- **Two fullstack templates, one root layout.** ESM (`template/judo-esm-fullstack-project-template`) and JSL Karaf (`template/judo-jsl-fullstack-karaf-project-template`) both render from their `-root` module: `judo.sh.hbs`, `pom.xml.hbs` (`synchronize-root-gitignore` `ignoredFiles` = `pom.xml,**/pom.xml,judo.sh,.mvn/jvm.config`), `.mvn/jvm.config`, `sdkmanrc` (copied, tracked, and therefore listed in the `.gitignore` generator block, i.e. not committed) and `README.adoc.hbs`. Only ESM generates `AGENTS.md`, once (in `.generator-ignore` since JNG-6380). An unregistered `-application/src/main/resources/sdkmanrc` also exists in both.
- **`judo.sh` today.** ESM has 13 `mvnd` call sites, JSL 12. Version evaluation uses a global `mvn …help:evaluate` (`start_karaf` without `-f`, `load_application_image` with `-f ${MODEL_DIR}`; `MODEL_DIR` can be set in `judo.properties`). `setup_sdkman` runs first on every call in `$PWD`: it installs SDKMAN with `curl | bash` if missing (then `sdk env install`), otherwise `sdk env`. `update` runs `sdk selfupdate; sdk env install` in `$PWD`, then Maven with `-DgenerateRoot -DupdateJudoVersions=true`. Maven interpolates the template version into `<uris>` when it builds the model, so this run still renders with the **old** template and only bumps the version properties. The next `generate-root` executes the old `judo.sh` against the new template (reproduced by the cross-model reviewer). `.sdkmanrc` pins `java=21.0.7-zulu`, `maven=3.9.10`, `mvnd=1.0.2`. `install_maven_wrapper` is dead code. `-F` passes `-DskipReact -DskipFrontendModel -DskipPrepareNodeJS`, `-q` passes `-DskipPrepareNodeJS`, reckless/profile passes `-Dmaven.test.skip=true`, and `-f` (frontend-only) builds `model` + `frontend-react` only.
- **node/pnpm pins.** ESM `frontend-react`, `e2e`, `model` poms render `<node-version>`/`<pnpm-version>` with literal defaults 24.13.1 / 10.15.0 and install into `${maven.multiModuleProjectDirectory}/.nodejs`. JSL `frontend-react` uses `.nodejs`. JSL `e2e` uses `.nodejs/e2e` on purpose: parallel builds raced on shared binaries (JNG-6459). `model-build-pipeline` requires the pipeline-mode model pom to define `node-version`, `pnpm-version`, `node-install-dir`. `web-root` has no node setup today and sits in the `build-sdk` profile with no reactor dependency on `frontend-react`. In ESM workflow mode the actor pom passes `nodeVersion` but not `pnpmVersion` to the ui-react generator. The frontend-maven-plugin version literal `1.12.1` is repeated in several poms.
- **frontend-maven-plugin 1.12.1 / pnpm 10.** The plugin puts the pinned node first on `PATH` for pnpm. Its `pnpm` goal binds `skipTests` only to `${skipTests}`. `NodeInstaller` compares `node --version` (with leading `v`) to the configured version. pnpm 10 defaults `manage-package-manager-versions=true` (it downloads and re-executes a `packageManager` version), and the check also runs on `pnpm -v`.
- **Generator semantics.** Tracked files are checksummed in `.generated-files` (actor-scoped templates in `.generated-files-<actor>`), and the root `.gitignore` is itself tracked. The checksum goal runs after the gitignore sync. The delete pass removes tracked files the template no longer produces before checksum validation, even modified ones, and a modified one then fails validation. Templates render concurrently, so the first helper exception wins. A pre-existing file that is not tracked and not ignored is overwritten without warning. `.generator-ignore` paths are skipped. Overrides replace, fragments merge. Generation renders every template even when its condition is false. Validation therefore goes into SpEL-only gate helpers that log at ERROR before throwing (the `systemActorFrontendsValid` pattern from JNG-6466). Within one Maven invocation, the gitignore sync uses the pom read at start.
- **Product tests.** `runtime/judo-tatami-tests` (8 ESM models) and `runtime/judo-tatami-jsl-tests` (1 JSL model) render each model's root (`pom.xml`, `judo.sh` with 12 `mvnd`, `sdkmanrc` pinning `java=21.0.4-zulu`, `maven=3.9.4`, `mvnd=1.0-m7-m39`, a static `gitignore` without `.nodejs`) from their own `generator-template/src/main/resources/models/model/*.hbs`. They have no gitignore sync and no generator parameters. CI builds the models as reactor modules with the module root's `./mvnw -f models/<M>`. Nothing runs a model's `judo.sh`. Reference models already have `.mvn/jvm.config`. Only the module roots carry jar-based wrappers.
- **Frontend/e2e templates.** `judo-ui-react-template` (rank 6) registers `actor/setup-node-env.sh` (global NVM via `curl | bash`) and `actor/.nvmrc` (`v{{ nodeVersion }}`). Its README makes the script the setup step and lists bare `pnpm` commands. Its output is also consumed outside the fullstack root layout. `judo-ui-e2e-template` (rank 7) README instructs a global NVM install with hard-coded Node 18.15.0 and `npm i -g pnpm`.
- **Generated docs/scripts with bare tools (both templates).** `application/`, `frontend-react/`, `schema/`, `keycloak-theme/` READMEs use bare `mvn`. `keycloak-theme/test-theme-with-compose.sh` runs `mvn help:evaluate`.
- **Test harnesses.** ESM `-test`: JUnit over generated trees plus an invoker `clean install` of Northwind (plain Maven, no `judo.sh`). JSL `-test`: generator executions only. `judo-ui-react`: JUnit plus a `target/` itest with `src/**/*.tsx` snapshots. `judo-ui-e2e-template`: `target/` itest, no JUnit.

## Goals / Non-Goals

**Goals:**
- A generated fullstack project (ESM or JSL) can be built, tested and developed, backend and frontend including dev server and debugger, with project-local wrappers only. sdkman remains the JDK and opt-in mvnd installer.
- One source per tool version: `mavenVersion` (Maven), `nodeVersion`/`pnpmVersion` (node/pnpm), `.sdkmanrc` (JDK, mvnd).
- Existing projects get the toolchain through the standard `./judo.sh update` + `./judo.sh generate-root` (+ generate), unless they fully override `judo.sh.hbs` or `web-root/pom.xml.hbs`, or list toolchain files in `.generator-ignore`.
- ESM, JSL and the product-test reference roots implement one contract (`project-toolchain`). Wrappers are verified by execution.

**Non-Goals:**
- `judo-jsl-springboot-archetype`, override drift detection (`judo-generator-commons`), agent-side enforcement (JUDO pi plugin), a JSL `customFrontendDir` slot.
- Removing sdkman; moving node/pnpm pins out of module poms.
- Eclipse launchers (`M2_RUNTIME=EMBEDDED`), product-test CI workflows (`playwright-e2e.yml.hbs`), judo-ng modules' own developer scripts.
- Interactive parity of `pnpmw.cmd` with POSIX `pnpmw`, and automated Windows runtime tests.

## Decisions

### D1: Generate the Maven wrapper; default to today's Maven
Register `mvnw`, `mvnw.cmd`, `.mvn/wrapper/maven-wrapper.properties` in both root `fullstack-project.yaml` files and both product-test generator-templates. Use the script-only distribution type (no jar). `distributionUrl` comes from `mavenVersion` (default **3.9.10**, the Maven sdkman provides today) and `mavenRepoUrl` (default Maven Central; a committed setting for internal mirrors). The wrapper's `MVNW_REPOURL` still overrides it per machine. Delete the dead `install_maven_wrapper`. A hand-made wrapper in an existing project is replaced on the first generation (generator semantics). The release notes say so and point to `mavenVersion`/`MVNW_REPOURL`. A leftover `maven-wrapper.jar` is unused and can be deleted. For the product tests, 3.9.10 replaces their sdkman 3.9.4.

### D2: Commit the toolchain files; second gitignore sync inside `generate-root`; upgrade runs `generate-root` twice
Add `mvnw,mvnw.cmd,.mvn/wrapper/maven-wrapper.properties,pnpmw,pnpmw.cmd,.sdkmanrc,.gitattributes` to `synchronize-root-gitignore` `ignoredFiles` in both root poms. `.sdkmanrc` must be committed, otherwise a fresh clone's `sdk env` has nothing to apply. The new `judo.sh` `generate-root` runs the gitignore sync **and the root checksum goal** once more as a separate non-recursive `mvnw` invocation after generation (only if `mvnw` exists, so a rollback that deletes it doesn't fail). Later `ignoredFiles` changes then take effect in one command without leaving a stale `.gitignore` checksum.

For **this** upgrade the first `generate-root` still runs the old `judo.sh` with the old pom (Context), and gitignores the new files. The documented upgrade is therefore `update`, then `generate-root` **twice**. The template test reproduces this deterministically: pass 1 generates the root with the last released template artifact (resolved like the develop baseline) and runs that generated pom's own gitignore sync. Pass 2 generates with the in-tree template into the same directory and runs the newly generated pom's sync and checksum executions (invoker against the generated root, not inline test-pom configuration). The test asserts the block after pass 1 (wrappers listed) and pass 2 (clean). It does not rely on `update`, which resolves the latest published `judo-versions`. Rollback mirrors the upgrade: pin the previous version in `judo-version.properties`, then run `generate-root` twice. Product tests have no gitignore sync. Their static `gitignore` template gains `.nodejs` and must not list toolchain files.
- *Alternative:* make the sync read the freshly written pom. Rejected: `judo-generator-commons` change, out of scope.

### D3: `judo.sh` Maven selection
`PROJECT_ROOT` is resolved from the script location. `validate_judo_mvn` (syntax only: `mvnd*`, `mvnw`, `mvnw.cmd` or the path of this project's `mvnw`, otherwise an error naming `JUDO_MVN`) runs first. `resolve_maven` runs lazily, once, before the first Maven invocation (after sdkman): unset or empty selects `mvnd` when available, else `MVN="$PROJECT_ROOT/mvnw"` with one stderr notice; `JUDO_MVN=mvnw` selects the wrapper; an explicit `JUDO_MVN=mvnd` that cannot be executed exits naming `JUDO_MVN=mvnw` (bare `mvnd` also tries `mvnd.cmd` under MSYS/Cygwin). A notice is printed for `JUDO_MVN` selections and the fallback, none for the default `mvnd`; daemon stop/purge runs whenever `mvnd` is selected (change `mvnd-default`). The usage notes that mvnd uses its own embedded Maven, not `mavenVersion`. Argument parsing and `JUDO_MVN` validation move before `setup_sdkman`. Informational output (`Java home`, `Schema name`, sdkman's `Using …`, the mvnd notice) goes to stderr. Version evaluation lives in one function used by `start_karaf` and `load_application_image`, exposed as `./judo.sh version` (prints only the version on stdout, no Docker/Karaf). `PROJECT_ROOT` is the script directory. A `model_dir` in `judo.properties` that differs from it is reported as unsupported for the toolchain (warning). It runs `"$PROJECT_ROOT/mvnw" -q -f "${MODEL_DIR}" … -DforceStdout`, with wrapper download output kept off stdout (warm-up `-v` to stderr when Maven is not yet downloaded). This also fixes `start_karaf`'s missing `-f`. An empty `JUDO_MVN` counts as unset.

### D4: sdkman pins the JDK and mvnd, applied from the project root
The root `sdkmanrc` becomes a template (`sdkmanJava`, `sdkmanMvnd` parameters, one default per template) with `java=` and `mvnd=` and no `maven=`. Teams change the JDK through the parameter instead of editing a tracked file. The unregistered application `sdkmanrc` is deleted. The product-test generator-templates get the same content with literal defaults. All sdkman calls (`setup_sdkman` and the `update` branch's `sdk selfupdate`/env) go through one function that `cd`s to `PROJECT_ROOT`, runs `sdk env || sdk env install` (no network call when the candidates are installed; installs only missing ones; tolerates candidates retired from the sdkman API), and returns immediately when `JUDO_SDKMAN=0`. README text: sdkman provides the JDK and mvnd, `mvnw` provides Maven, and direct `./mvnw`/`./pnpmw` use needs the pinned JDK in the shell (`sdk env` in the project root, or sdkman's `sdkman_auto_env=true`). `judo.sh` applies it only inside its own process.

### D5: `pnpmw`: baked-in versions, provisions through `mvnw`
`pnpmw`/`pnpmw.cmd` are rendered by root generation with `nodeVersion`, `pnpmVersion` and the frontend-maven-plugin version baked in (D6). They never parse a pom. `pnpmw` (POSIX sh):
1. export `npm_config_manage_package_manager_versions=false` first, before any pnpm invocation, and also pass `--config.manage-package-manager-versions=false` on the final call (CLI beats project `.npmrc`);
2. resolve `PROJECT_ROOT` from the script location. Under MSYS/Git Bash, use `node.exe`, strip `\r` from captured output and convert paths passed to Java with `cygpath -w`;
3. check `.nodejs/node/node --version` against `v<nodeVersion>` and the installed pnpm package version (read from its `package.json`, not by running pnpm). If either differs, run `"$PROJECT_ROOT/mvnw" -q -N -f "$PROJECT_ROOT/pom.xml" com.github.eirslett:frontend-maven-plugin:<ver>:install-node-and-pnpm` with `nodeVersion=v<nodeVersion>`, `pnpmVersion`, `installDirectory=$PROJECT_ROOT/.nodejs` (exact property names are confirmed in the first task). All its output goes to stderr. `MAVEN_ARGS` (settings, local repo, offline) is inherited. Without a JDK, the error says one is needed (`sdk env` in the project root provides it);
4. prepend `.nodejs/node` to `PATH` and `exec` the pinned node on the pinned `pnpm.cjs` with arguments unchanged, in the caller's working directory.

`pnpmw.cmd` does the same with batch constructs. It has no `exec`, so Ctrl-C and signals behave like any batch launcher (documented). `pnpmw` uses `.nodejs`, shared with the ESM frontend/model and JSL frontend modules, with identical versions. JSL e2e (`.nodejs/e2e`) and the custom-frontend `web-root` (`.nodejs/web-root`, D7) are isolated.
- *Alternative:* run pnpm through `./mvnw …frontend:pnpm`. Rejected for interactive use (about 2 s per call, no TTY, Ctrl-C). It remains the CI path through bound executions.

### D6: One source for node/pnpm/plugin versions; pins stay in the modules
One helper per template defines the defaults (`nodeVersion`, `pnpmVersion`, frontend-maven-plugin version). Every pom template, `pnpmw` and the ui-react generator parameters use it instead of literals. Both root and application generation receive `nodeVersion`/`pnpmVersion`. The ui-react generator already reads `<pnpm-version>`/`<node-version>` from the actor project properties. The ui-e2e generator does not: its pipeline fragment (`model/pipeline.yaml.generator-ui-e2e.fragment.hbs`) and workflow configuration gain `nodeVersion`/`pnpmVersion` template parameters, so its README can name them. The React `.nvmrc` and READMEs are rendered by the UI generators during the build, so they follow a parameter change after the next build. Module poms keep their properties (`model-build-pipeline`, JNG-6459). Users change versions in `generator-parameter.properties` and regenerate. A module override of `node-version` is an unsupported divergence: `pnpmw` follows the parameters (Risks). Product tests have no parameter channel. Their generator-templates repeat the default, and a product-test check asserts it equals the template default.

### D7: Optional custom-frontend slot in the ESM `web-root`
New ESM parameters `customFrontendDir` (relative to `application/`, default empty = off) and `customFrontendDist` (default `dist`). An empty or unset `customFrontendDir` means off, and then `customFrontendDist` is ignored. When `customFrontendDir` is set:
- `web-root/pom.xml.hbs` declares node/pnpm (from D6) with install directory `.nodejs/web-root`, so parallel builds never share binaries with `frontend-react`. Default web-root content is not generated, and `customFrontendDist` is packaged.
- Executions: `install-node-and-pnpm` + `pnpm install --frozen-lockfile` (`generate-resources`), `pnpm run build` (`process-resources`), `pnpm run test` (`test`), `pnpm run lint` (`verify`), `pnpm run test:e2e` (`verify`, profile `custom-frontend-e2e`). Every pnpm execution sets `npm_config_manage_package_manager_versions=false`. A frontend whose `packageManager` names yarn or npm is unsupported.
- Skips: `skipCustomFrontend` (all pnpm steps), `skipPrepareNodeJS` (install), `skipTests` and `maven.test.skip` (both `test` and `test:e2e`). The pom computes one `customFrontend.skipTests` property, true when either is set, through profiles activated by each property. It never turns a user's `-DskipTests=false` into true. `judo.sh -F` adds `-DskipCustomFrontend`. When skipped and `customFrontendDist` is missing, the build warns (naming the directory and `./pnpmw -C application/<dir> run build`) and packages a generated placeholder page, so `-F` keeps working on a fresh clone. `judo.sh -f` (frontend-only) does not build `web-root` (documented).
- Validation: templates render concurrently and several of them already call `shouldGenerateSingleActorApplication()`/`shouldGenerateWebrootModule()`, so a check on a few registry entries could lose the race to an unrelated exception. The custom-frontend checks therefore live in one private validation that **every** web-root/single-actor accessor in `StoredVariableHelper` runs first. Whichever template evaluates first throws the same message, logged at ERROR. It rejects (only when `customFrontendDir` is non-empty) `generateSingleActorApplication=true`, `generateWebrootModule=false`, explicit `generateWebrootContent=true`, and path rules for both parameters (absolute/drive, `..`, backslash, `.`/whitespace-only, inside or equal to a generated directory). JNG-6466 kept validation out of Handlebars-called helpers. These accessors already throw from Handlebars today (the single-actor/webroot conflict), so this follows their existing behaviour.
- Script names `build`, `test`, `lint`, `test:e2e` are a convention. A missing script fails the build.

### D8: JSL template mirrors D1–D6 and the docs part of D11
Same wrapper, `ignoredFiles`, `judo.sh`, sdkman, version source and `pnpmw` changes, with identical wrapper file contents. JSL has no `AGENTS.md`. Its `-test` module gets static JUnit checks and the smoke run (D13).

### D9: React actor frontends drop the global installer
In `judo-ui-react-template`:
- Remove `actor/setup-node-env.sh` from `ui-react.yaml` and delete the template. The delete pass removes unmodified tracked copies.
- `README.md.hbs`: setup says "use the project's pnpm wrapper `pnpmw` (at the root of JUDO fullstack projects: `./pnpmw -C <path to this module> …`); other setups need pnpm {{pnpmVersion}} and Node {{nodeVersion}}". Every command in the list and the CI section is written as `pnpmw …`.
- No `packageManager` field. It would make Maven-run pnpm switch versions on a mismatch, and the README already names the versions.
- `.nvmrc` unchanged (`v{{ nodeVersion }}`).
- Tests: a JUnit rendering test (exemplar `ReactStoredVariableHelperTest`) for README content and the absence of `setup-node-env.sh` in the registry. The itest seeds one actor directory with an unmodified `setup-node-env.sh` and its entry in the actor-scoped checksum file (`.generated-files-<actor>`) before generation, and asserts it is deleted. A user who modified the script must back it up or list it in `.generator-ignore` before upgrading: the delete pass removes it and the checksum check then fails (release note).

### D10: Product tests mirror the root contract
`judo-tatami-tests` and `judo-tatami-jsl-tests` update `generator-template/src/main/resources/models/model/*`: wrapper templates, `pnpmw`, `.gitattributes`, `judo.sh` (D3, D4), `sdkmanrc` (D4), `gitignore` (`.nodejs`, no toolchain files). They regenerate and commit their reference projects. Their CI build stays as is (module-root `./mvnw -f models/<M>`) and must stay green. A static check asserts the reference roots satisfy the contract and the duplicated defaults equal the template defaults. Running `models/<M>/pnpmw` provisions a per-model `.nodejs` (models already carry `.mvn/`). That is accepted, because the reference projects are not used interactively.

### D11: E2E README and generated docs/scripts
- `judo-ui-e2e-template` `actor/playwright/README.md.hbs`: no global NVM/Node/pnpm, no hard-coded Node version; commands as `pnpmw exec playwright test` with the same wording as D9. A content check goes into its itest pom (no JUnit in that module).
- Both fullstack templates: application/module READMEs and `keycloak-theme/test-theme-with-compose.sh` use the project root's `mvnw`.
- ESM `AGENTS.md.hbs`: wrapper-only commands. It is one-shot, so existing projects keep their copy. The JUDO pi plugin's doctor covers that.

### D12: Rank order and version wiring
`judo-ui-react-template` (6) → `judo-ui-e2e-template` (7) → ESM and JSL templates (10) → `judo-tatami-tests` and `judo-tatami-jsl-tests` (11) → `judo-versions` (12). `judo-tatami-pipeline` is in the computed scope as a dependency. It needs no change and is confirmed or dropped at fan-out.

### D13: Wrapper smoke run in the template builds
ESM and JSL `-test` modules gain a POSIX smoke run (an exec step bound after generation, skipped on Windows) against a freshly generated project:
- `PATH` without `mvn`, with decoy `node`/`pnpm` scripts that fail if called, a recording stub `mvnd`, and a fake `$HOME/.sdkman` whose `sdk` function records its calls and working directory;
- an isolated `MAVEN_USER_HOME` (so the "not downloaded yet" scenarios really run), with the Maven distribution (`org.apache.maven:apache-maven:<mavenVersion>:zip:bin`) resolved by the outer build into its local repository and served through `MVNW_REPOURL=file://…`. This works offline and behind mirrors;
- `MAVEN_ARGS` carrying the outer build's settings files, local repository and offline flag (as the existing invoker passes them);
- Maven selection observed with recording stubs: the real `mvnw` is moved aside and replaced by a recorder for the `judo.sh` selection checks, which run a cheap command such as `./judo.sh build -KA -M` with Docker steps skipped;
- checks: `./mvnw -v` version; `./pnpmw -v` provisioning then reuse (no Maven call on the second run, stdout = version only); `./pnpmw -C <fixture module> exec node -v`; exit code 3 pass-through; `packageManager` mismatch; `judo.sh` `JUDO_MVN` unset / empty / `mvnd` / rejected; `judo.sh version` from another directory; sdkman calls from the project root, `sdk env` first, `JUDO_SDKMAN=0` makes no call (including `update`).

ESM also builds a generated custom-frontend fixture project (invoker run with a minimal fixture SPA). It checks packaging, test/lint phases, both test-skip properties, skip with and without output (placeholder), missing script, foreign `packageManager` and the separate `.nodejs/web-root`. Validation failures are asserted by generation-only variants expected to fail.

Interactive TTY/Ctrl-C behaviour and Windows runtime stay manual-only.

### D14: Line endings
`mvnw.cmd`/`pnpmw.cmd` templates are stored with CRLF. Each template repository (ESM, JSL, both product tests) adds its own `.gitattributes` so the template bytes survive `core.autocrlf`: `*.cmd`, `*.cmd.hbs` as `eol=crlf`; `mvnw`, `pnpmw`, `*.sh`, `*.hbs` for those scripts (`judo.sh.hbs`, `pnpmw.hbs`, `mvnw.hbs`, `*.sh.hbs`) as `eol=lf`. The existing index entries are renormalised in the same commit. A generated root `.gitattributes` (`*.cmd text eol=crlf`, `mvnw`, `pnpmw`, `*.sh` `text eol=lf`) keeps generated projects stable, with an extra fragment hook in `generator-overrides` for project rules (for example LFS). An existing project `.gitattributes` is replaced on upgrade. The release notes say to move its rules into the fragment first. Static checks assert the bytes.

## Risks / Trade-offs

- **[Risk] Full overrides or `.generator-ignore` entries shadow the change** (`judo.sh.hbs`, `web-root/pom.xml.hbs`, ignored `judo.sh`/`.sdkmanrc`; GhibliPOC overrides both templates). → Release notes list each case with merge steps. `customFrontendDir` lets `web-root` overrides be deleted. Drift detection is the follow-up.
- **[Risk] Hand-made wrappers and an existing `.gitattributes` are replaced on upgrade.** → Release notes, `mavenVersion`, `MVNW_REPOURL`, the `.gitattributes` fragment hook.
- **[Trade-off] This upgrade needs `generate-root` twice** (the old `judo.sh` runs the first pass). → Documented, and reproduced by the two-pass template test. Later upgrades need one run (second sync in the new `judo.sh`).
- **[Trade-off] `-F` on a fresh clone packages a placeholder web root** instead of failing. → Loud warning naming the build command.
- **[Risk] `pnpmw` provisioning races a parallel Maven build on `.nodejs`.** Same versions, so only on first use or after a version change. → Documented. JSL e2e and custom-frontend `web-root` use their own directories.
- **[Risk] A module override of `node-version`** makes `pnpmw` and that module replace each other's `.nodejs` content. → Unsupported divergence, documented.
- **[Trade-off] `pnpmw.cmd` batch limits; no automated Windows runtime tests.** → Documented; static line-ending checks; Git Bash users use `pnpmw`.
- **[Trade-off] Product-test defaults duplicated.** → Equality check (D10).
- **[Risk] Many generated files change** (baselines, reference projects). → Re-captured in the same change, with master deltas to `model-build-pipeline` and `actor-frontend-selection`. Reviewed against an allow-list.
- **[Risk] mvnd ignores `mavenVersion`.** → mvnd stays the default (change `mvnd-default`); `JUDO_MVN=mvnw` documented as the pinned-Maven switch, embedded-Maven note in usage, one notice on the `./mvnw` fallback.

## Migration Plan

1. Land modules in rank order (D12). Release each. Pin in `judo-versions`.
2. Consumer upgrade: move custom `.gitattributes` rules into the new fragment hook (if any), then `./judo.sh update`, then `./judo.sh generate-root` **twice**, then a normal generate. Wrappers, `.gitattributes` and committed `.sdkmanrc` appear. `judo.sh` and poms are rewritten. An unmodified `setup-node-env.sh` is removed. Then:
   - commit the new toolchain files (`git add mvnw* pnpmw* .mvn/wrapper .sdkmanrc .gitattributes`);
   - full `judo.sh.hbs` override, or `judo.sh`/`.sdkmanrc` in `.generator-ignore`: merge by hand;
   - full `web-root/pom.xml.hbs` override for a custom SPA (ESM): set `customFrontendDir` (+ `customFrontendDist`), delete the override, regenerate, diff;
   - the daemon stays the default; pin the project's Maven with `export JUDO_MVN=mvnw` (or run `JUDO_MVN=mvnw ./judo.sh …`);
   - a hand-made wrapper was replaced: set `mavenVersion` / `MVNW_REPOURL` if needed; optionally delete `maven-wrapper.jar`.
3. Rollback: pin the previous template versions and regenerate. Tracked toolchain files are deleted, and `judo.sh` returns to sdkman's Maven/mvnd.

## Doubt Review

Three cycles over proposal, design and specs (`doubt-driven-review`). Reviewers: `doubt-reviewer` with a fresh context on the author's model, and the cross-model reviewer running automatically on `@propose-review-1` (Gemini, different family; probed OK). Both got ARTIFACT and CONTRACT only. Stop condition: 3 cycles reached. The remaining open points were escalated to the user (see the end).

| Cycle | Reviewer | Findings (blocker / major / minor) |
|---|---|---|
| 1 | single-model | 2 / 6 / 9 |
| 1 | cross-model | 3 / 6 / 2 |
| 2 | single-model | 1 / 7 / 14 |
| 2 | cross-model | 3 / 7 / 3 |
| 3 | single-model | 0 / 7 / 12 |
| 3 | cross-model | 1 / 5 / 7 |

Findings that changed the plan (class → action):

| Finding (cycle) | Class | Action |
|---|---|---|
| Product-test reference roots come from their own generator-template; they never run `judo.sh` or the model's `mvnw` (1, 2) | valid, actionable + user decision | User chose mirroring (D10); runtime verification moved to template smoke runs (D13) |
| sdkman installs global Maven/mvnd; effective Maven is 3.9.10 (1) | valid, actionable + user decision | User chose sdkman for JDK + mvnd (D4); `mavenVersion` default 3.9.10 (D1) |
| Moving pins to the root pom contradicts `model-build-pipeline`, reverts JNG-6459, breaks product tests (1) | valid, actionable | Pins stay in modules; one parameter source (D6) |
| Byte-identity / workflow-unchanged requirements contradicted (2) | valid, actionable | MODIFIED deltas for `model-build-pipeline` and `actor-frontend-selection` |
| `.sdkmanrc` is gitignored, fresh clone has none (2) | valid, actionable | Committed (D2); parametrised (D4) |
| `update` renders with the old template; first `generate-root` runs old `judo.sh` (1, 3; contradicted in 2) | valid (reproducer in 3) → trade-off | Upgrade runs `generate-root` twice; two-pass test; second sync in new `judo.sh` (D2) |
| `packageManager` makes pnpm self-switch (2) | valid, actionable | Field dropped (D9); env + CLI flag in `pnpmw`, env in web-root executions (D5, D7) |
| web-root shares `.nodejs` under `-T`/mvnd; no node setup today (2) | valid, actionable | `.nodejs/web-root` (D7) |
| Custom-frontend dist dir, skips, `maven.test.skip`, single-actor/webroot conflicts, validation order (1–3) | valid, actionable | `customFrontendDist`, placeholder on skip, property mapping, gate before module flags (D7) |
| `JUDO_MVN` other values / path-qualified mvnd / empty (2, 3) | valid, actionable | Only `mvnd*` and `mvnw*` accepted, empty = unset (D3, `mvnd-default`) |
| sdkman in `$PWD`, `update` branch, network on every call, hermetic CI (2, 3) | valid, actionable | One function, project root, `sdk env \|\| sdk env install`, `JUDO_SDKMAN=0` (D4) |
| Windows: CRLF `.cmd`, template repos without `.gitattributes`, MSYS paths and `\r` (2, 3) | valid, actionable | D14 + D5 MSYS handling; runtime manual-only |
| User `.gitattributes` overwritten (3) | valid trade-off | Fragment hook + release note (D14) |
| Many runtime scenarios had no harness (2, 3) | valid, actionable | Smoke run with stubs, custom-frontend fixture build, seeded deletion itest (D9, D13) |
| Bare `mvn` in application READMEs and keycloak-theme script; e2e README NVM/Node 18 (2) | valid, actionable | Scope extended (D11) |
| Stale ESM module draft contradicts master (3) | valid, actionable | Module draft realigned with the folded module tasks |
| Context errors (13 vs 12 call sites, dead `install_maven_wrapper`, committed jars, itest projects not committed) | contract misread / factual | Context corrected |
| Eclipse launchers use embedded Maven (2) | noise for this scope | Non-goal |
| pnpm honouring the env override for future majors (3) | unverified | Covered by the smoke run's `packageManager` scenario on every build |

**Cycle 4 (beyond the skill's 3-cycle bound, explicitly approved by the user).** Single-model: 0 blocker / 5 major / 13 minor. Cross-model (`@propose-review-1`): 1 blocker / 6 major / 3 minor. All verified findings folded:

| Finding | Class | Action |
|---|---|---|
| Second gitignore sync leaves a stale `.gitignore` checksum (blocker) | valid, actionable | Second invocation runs sync and checksum (D2) |
| Upgrade test with inline sync and in-tree template can't reproduce the bug | valid, actionable | Pass 1 with the last released template, syncs through the generated pom (D2) |
| `./pnpmw exec` fails at a root without `package.json` | valid, actionable | Scenario and smoke run use a module (spec, D13) |
| `judo.sh` stdout noise; sdkman before arg/`JUDO_MVN` validation | valid, actionable | Info to stderr, validation first (D3) |
| Concurrent template rendering races the validation | valid, actionable | Validation inside every web-root/single-actor accessor (D7) |
| Wrapper download ignores `MAVEN_ARGS`; cached Maven hides first-use | valid, actionable | Isolated `MAVEN_USER_HOME`, `MVNW_REPOURL` to local repo (D13) |
| Blank vs empty `customFrontendDir`; `customFrontendDist` validation scope | valid, actionable | Empty = off, whitespace-only = error (spec, D7) |
| Template repos need LF rules too | valid, actionable | D14 extended, renormalised |
| e2e generator gets no node/pnpm params | valid, actionable | Fragment and workflow parameters (D6) |
| Internal mirror lost on wrapper replacement | valid, actionable | `mavenRepoUrl` parameter (D1) |
| JDK not selected for direct `mvnw`/`pnpmw` | valid, actionable | README: `sdk env` / auto-env; correct error text (D4, D5) |
| Tautological baseline scenarios | valid, actionable | Explicit allow-list in the `model-build-pipeline` delta |
| mvnd mode vs helper invocations; `test:e2e` skip; actor-scoped checksum file; delete-pass order; `.nvmrc` on build; rollback sequence; `model_dir` | valid, actionable | Spec/design wording, release notes |
| Eclipse launchers embedded Maven; Playwright browser cache | trade-off | Non-goals (IDE, cache rather than tool pin) |
| ESM main specs still mention bare `mvn` commands | valid, actionable | ESM module deltas (`template-application`, `template-resources`) cover them |

**Conclusion.** Review stopped after cycle 4 by user decision. The user explicitly accepted the remaining trade-offs: (a) this upgrade runs `generate-root` twice, (b) the tracked `.gitattributes` replaces an existing one (fragment hook + release note), (c) `-F` on a fresh clone packages a placeholder web root with a warning. No unresolved blocking finding remains.

