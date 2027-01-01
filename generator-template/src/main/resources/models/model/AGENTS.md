# AGENTS.md — `generator-template/src/main/resources/models/model`

Handlebars templates that the generator renders into the root of each generated JUDO project: ignore rules, properties, wrapper scripts, the root POM and the `judo.sh` runner.

| File | Purpose |
| --- | --- |
| `gitattributes.hbs` | Template for `.gitattributes`: `*.cmd` CRLF; `mvnw`, `pnpmw` and `*.sh` LF. Header says this wins over `core.autocrlf`. |
| `gitignore.hbs` | Template for `.gitignore`: ignores `target`, `.nodejs`, `launcher/*`, `application/**/*`. The `playwrightTest` block un-ignores `application/e2e` and each actor's Playwright tests. |
| `judo-karaf.env.hbs` | Karaf environment template. Holds a literal `JUDO_PLATFORM_IDENTIFIER_SIGNER_SECRET` value, not a placeholder, so every generated project gets the same signer secret. Also sets `SAME_EMAIL` password policy, SMTP log flag and `rdbms` filestore. |
| `judo.properties.hbs` | Project properties template: `app_name`, `schema_name`, `keycloak_name`, `path_name` from `self.name`. Defaults: `dbtype=hsqldb`, `runtime=karaf`, ports 5432, 8181 and 8080. |
| `judo.sh.hbs` | Bash runner `judo.sh`, 1323 lines. Key functions: `print-help`, `parse_command_args`, `prune_application`, `start_karaf`, `build`, `setup_sdkman`. `prune` runs `git clean -dffx` on `$MODEL_DIR`, and `-y` skips its prompt. Option `-o` of `start` runs `eval` on user input at line 227. `setup_sdkman` pipes a `curl` download into `bash`. |
| `mvnw.cmd.hbs` | Vendored Apache Maven wrapper for Windows, batch file (`@REM` comments). |
| `mvnw.hbs` | Vendored Apache Maven wrapper script (POSIX `sh`, Apache licence header). |
| `pnpmw.cmd.hbs` | Windows twin of `pnpmw`. Pins Node and pnpm via `PNPMW_NODE_VERSION` and `PNPMW_PNPM_VERSION`, uses `.nodejs\node\node.exe`. Installs through `mvnw.cmd` when `.nodejs\` is missing or mismatched; exits 1 on failure. |
| `pnpmw.hbs` | Project-local pnpm wrapper. Pins Node and pnpm (`PNPMW_NODE_VERSION`, `PNPMW_PNPM_VERSION`) and installs them under `.nodejs` through `mvnw` when missing or mismatched. Never falls back to global node or pnpm. Sets `npm_config_manage_package_manager_versions=false`. |
| `pom.xml.hbs` | Root Maven POM template. Profiles: `build-application` (default), `force-clean-application` (activated by `forceClean`, wipes `application/`), `generate-application` (activated by `generateApplication`, runs `judo-esm-generator-maven-plugin`). Pins clean 3.2.0, compiler 3.11.0 and flatten 1.5.0. |
| `sdkmanrc.hbs` | SDKMAN versions template: `java` and `mvnd` from `toolchainSdkmanJava` and `toolchainSdkmanMvnd`. Two lines, read in full. |
