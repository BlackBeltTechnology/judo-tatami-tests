# `generator-template/src/test/java/hu/blackbelt/judo/tatami/itests/template` — static toolchain checks

JUnit 5. Read the committed `models/<Model>/` roots and the generator-template sources; no generation run. ESM template jars (`-common`, `-root`, `${judo-esm-fullstack-project-template-version}`) are test-scope: constants and wrapper template bytes come from them.

| File | Purpose |
|---|---|
| `TemplateLineEndingsTest.java` | TP-16. `git ls-files --eol`: `*.cmd.hbs` `i/crlf`, script templates `i/lf`; repo `.gitattributes` rules and `check-attr`. Needs tracked files (index state). See change: project-local-toolchain. |
| `ToolchainContractTest.java` | TP-69. Defaults equal ESM template `DEFAULT_*`; wrapper templates byte-identical to the ESM root jar; reference root has wrappers, CRLF `.cmd`/LF scripts, `.sdkmanrc` java+mvnd only, `judo.sh` `JUDO_MVN`/`mvnw` selection and call order, no `refresh_root_gitignore`, every `goal@execution-id` `judo.sh` invokes exists in the root pom (invocations aimed at `-f ${APP_DIR}`: in `application/pom.xml`, only when that generated pom is present), no bare `mvn`/`mvnd` command (line start or chained after `&&`, `||`, `;`, `$(`) in committed root and reference `*.sh` (but the generated `judo.sh`) and in `README.md`/`AGENTS.md`/`CONTRIBUTING.md`, `.gitignore` has `.nodejs` and ignores no toolchain file. Fails if the committed reference root is stale: regenerate first. See change: project-local-toolchain. |
| `ToolchainTestSupport.java` | Shared glue: `repoRoot()` (surefire `basedir` parent), `referenceProjects()` (git-listed `models/*/judo.sh`, local-only `Sandbox` excluded), `git(...)`, `esmDefault(...)` reflection, `esmRootResource(...)`, `allCrlf(...)`. |
