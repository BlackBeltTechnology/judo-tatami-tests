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

### Requirement: Reference `judo.sh` SHALL select Maven through the project wrapper

The `judo.sh` template of the reference project SHALL run Maven through the project's `mvnw` by default. `JUDO_MVN` SHALL be able to select `mvnd` only (any other value SHALL be rejected), and `JUDO_SDKMAN=0` SHALL skip sdkman. `JUDO_MVN` validation and argument parsing SHALL precede the sdkman call. It SHALL NOT contain `install_maven_wrapper` or a bare `mvn`/`mvnd` command.

#### Scenario: Default and opt-in Maven selection
- **WHEN** the generated `judo.sh` is scanned
- **THEN** `mvnw` of the project root is the default Maven
- **AND** `mvnd` appears only in the `JUDO_MVN` opt-in branch and its documentation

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

The committed, non-generated shell scripts of the repository root and of the reference projects (everything but the generated `judo.sh`) and the module documentation (`README.md`, `AGENTS.md`, `CONTRIBUTING.md`) SHALL NOT use a bare `mvn` or `mvnd` command; they SHALL use `./mvnw`, and `mvnd` only as an explicit opt-in (`JUDO_MVN=mvnd`). The module `.sdkmanrc` SHALL pin the JDK only.

#### Scenario: No bare Maven command
- **WHEN** the committed scripts and documentation are scanned for command lines that start with `mvn` or `mvnd`
- **THEN** none is found

### Requirement: Regenerating the reference projects SHALL be gated by the static checks

`regenerate-project.sh` SHALL run Maven through `./mvnw` (`JUDO_MVN=mvnd` opts into the daemon, any other value is rejected) and, after copying the regenerated files over the repository, SHALL run the generator-template unit tests so that a stale or non-conforming reference root fails the flow.

#### Scenario: Stale reference root fails the regeneration flow
- **WHEN** `regenerate-project.sh` finishes copying the regenerated files and a reference root violates the toolchain contract
- **THEN** the script exits non-zero from the generator-template test run
