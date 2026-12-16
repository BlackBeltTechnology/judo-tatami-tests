## ADDED Requirements

### Requirement: Reference project root SHALL carry the project-local toolchain

The template descriptor `tatami-tests.yaml` SHALL define entries that generate, in the root of every reference project (`models/<Model>/`), the script-only Maven wrapper (`mvnw`, `mvnw.cmd`, `.mvn/wrapper/maven-wrapper.properties`), the pnpm wrapper (`pnpmw`, `pnpmw.cmd`), a `.gitattributes` and a `.sdkmanrc` pinning only `java` and `mvnd`. The wrapper templates SHALL be byte-identical to those of the ESM fullstack project template.

#### Scenario: Reference project carries the wrappers
- **WHEN** the reference projects are regenerated
- **THEN** `models/ActionGroupTest/` contains `mvnw`, `mvnw.cmd`, `.mvn/wrapper/maven-wrapper.properties`, `pnpmw`, `pnpmw.cmd`, `.gitattributes` and `.sdkmanrc`
- **AND** `mvnw`, `pnpmw` and `judo.sh` are executable
- **AND** `.mvn/wrapper/maven-wrapper.jar` is absent

#### Scenario: sdkman pins no Maven
- **WHEN** the reference project's `.sdkmanrc` is read
- **THEN** it holds exactly a `java=` and a `mvnd=` line

### Requirement: Reference project `.gitignore` SHALL ignore `.nodejs` and no toolchain file

The generated `.gitignore` of a reference project SHALL contain `.nodejs` (the Node/pnpm that `pnpmw` provisions) and SHALL NOT ignore any toolchain file, so the wrappers are committed.

#### Scenario: Toolchain files are committed, `.nodejs` is not
- **WHEN** git evaluates the ignore rules for the reference project
- **THEN** none of the toolchain files is ignored
- **AND** the project's `.gitignore` contains `.nodejs`

### Requirement: Toolchain defaults SHALL equal the ESM template defaults

`ModelHelper` SHALL provide the toolchain defaults (`toolchainMavenVersion`, `toolchainMavenRepoUrl`, `toolchainNodeVersion`, `toolchainPnpmVersion`, `toolchainFrontendPluginVersion`, `toolchainSdkmanJava`, `toolchainSdkmanMvnd`) that the wrapper templates render. They are duplicated from the ESM fullstack project template and SHALL be verified equal to its defaults by a unit test on every build of the generator-template.

#### Scenario: Defaults drift is caught
- **WHEN** a default of the ESM template (for example the Node version) differs from the one in `ModelHelper`
- **THEN** the generator-template build fails

#### Scenario: Regenerated root pins the defaults
- **WHEN** the reference project root is regenerated
- **THEN** `pnpmw` pins the default Node, pnpm and frontend-maven-plugin versions, `maven-wrapper.properties` points at the default Maven version in the default repository, and `.sdkmanrc` pins the default JDK and mvnd

### Requirement: Reference `judo.sh` SHALL select Maven through JUDO_MVN with the mvnd default

The `judo.sh` template of the reference project SHALL select the Maven of the build commands through `JUDO_MVN`: `mvnd` by default, the project's `./mvnw` as fallback or on `JUDO_MVN=mvnw`, any other value rejected. `JUDO_MVN` SHALL be validated before the usage, the profile and sdkman, and resolved lazily after sdkman. `JUDO_SDKMAN=0` SHALL skip sdkman. It SHALL NOT contain `install_maven_wrapper` or a bare `mvn`/`mvnd` command.

#### Scenario: Selection order
- **WHEN** the generated `judo.sh` is scanned
- **THEN** `validate_judo_mvn` is called before the usage, the profile and `setup_sdkman`
- **AND** `resolve_maven` (once-only) is called only inside the build functions and commands, before the first `"$MVN"` invocation and, for `update`, after `sdkman_selfupdate`

#### Scenario: Default, fallback and wrapper Maven
- **WHEN** `JUDO_MVN` is unset or empty
- **THEN** `mvnd` is selected when it is on the PATH (`mvnd.cmd` under MSYS/Cygwin), otherwise `./mvnw` with one stderr notice
- **AND** `JUDO_MVN=mvnw` (or `mvnw.cmd`, or the path of this project's `./mvnw`) selects `./mvnw`
- **AND** an explicit `JUDO_MVN=mvnd` exits naming `JUDO_MVN=mvnw` when it cannot be executed, and trying `mvnd.cmd` under MSYS/Cygwin before failing
- **AND** the daemon is stopped and purged whenever the selected Maven is `mvnd`, and the version helper stays on `./mvnw`

#### Scenario: Usage
- **WHEN** the usage text is read
- **THEN** it names `mvnd` as the default with its embedded Maven, the `./mvnw` fallback and `JUDO_MVN=mvnw`

#### Scenario: Invoked executions exist
- **WHEN** the generated `judo.sh` is scanned for `goal@execution-id` invocations
- **THEN** every execution id of an invocation that does not target the generated application is declared in the reference project's root `pom.xml`
- **AND** every execution id of an invocation aimed at `-f ${APP_DIR}` is declared in `application/pom.xml` when that generated pom is present
- **AND** `judo.sh` has no gitignore refresh step (the reference `.gitignore` is static)

#### Scenario: Validation order
- **WHEN** the generated `judo.sh` is scanned
- **THEN** `resolve_maven` is called before `parse_command_args`, and `parse_command_args` before `setup_sdkman`

### Requirement: Template sources SHALL keep their line endings

The repository `.gitattributes` SHALL store the `*.cmd.hbs` templates byte for byte (CRLF in the index) and the shell script templates (`mvnw.hbs`, `pnpmw.hbs`, `judo.sh.hbs`, `*.sh.hbs`) as LF, and SHALL keep the generated reference-root files stable (`*.cmd` CRLF; `mvnw`, `pnpmw`, `*.sh` LF) whatever `core.autocrlf` is set to. The generated reference roots SHALL hold CRLF in `mvnw.cmd` and `pnpmw.cmd` and no CR in the scripts.

#### Scenario: Template line endings in the index
- **WHEN** `git ls-files --eol` is run on the generator-template sources
- **THEN** `mvnw.cmd.hbs` and `pnpmw.cmd.hbs` are `i/crlf`
- **AND** `mvnw.hbs`, `pnpmw.hbs`, `judo.sh.hbs` and `maven-wrapper.properties.hbs` are `i/lf`

#### Scenario: Generated line endings
- **WHEN** the reference root is regenerated
- **THEN** every line of `mvnw.cmd` and `pnpmw.cmd` ends with CRLF
- **AND** `mvnw`, `pnpmw`, `judo.sh`, `.sdkmanrc` and `.gitattributes` contain no CR

### Requirement: Committed scripts and module documentation SHALL run Maven through the wrapper

The committed, non-generated shell scripts (everything but the generated `judo.sh`) and the module documentation (`README.md`, `AGENTS.md`, `CONTRIBUTING.md`) SHALL NOT use a bare `mvn` or `mvnd` command; they SHALL use `./mvnw` or the selected `$MVN`. The documentation SHALL name `mvnd` as the default and `JUDO_MVN=mvnw` as the wrapper switch. The module `.sdkmanrc` SHALL pin the JDK only.

#### Scenario: No bare Maven command
- **WHEN** the committed scripts and documentation are scanned for command lines that start with `mvn` or `mvnd`
- **THEN** none is found

### Requirement: Regenerating the reference projects SHALL be gated by the static checks

`regenerate-project.sh` SHALL run the generator-template unit tests after copying the regenerated files over the repository, so that a stale or non-conforming reference root fails the flow. It and the `full-build-*.sh` scripts SHALL select Maven through `toolchain-env.sh`.

#### Scenario: Maven selection of the scripts
- **WHEN** a script runs with `JUDO_MVN` unset, `JUDO_MVN=mvnw`, `JUDO_MVN=mvnd` or an invalid value
- **THEN** it uses `mvnd` (falling back to `./mvnw` with one notice when missing), `./mvnw`, `mvnd` (exit 22 without it) or exits 22 before sdkman
- **AND** a failing sdkman only warns under `set -e`, and `JUDO_SDKMAN=0` skips it

#### Scenario: Stale reference root fails the regeneration flow
- **WHEN** `regenerate-project.sh` finishes copying the regenerated files and a reference root violates the toolchain contract
- **THEN** the script exits non-zero from the generator-template test run
