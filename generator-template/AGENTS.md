# `generator-template` — template bundle (descriptor, Handlebars sources, helpers)

Paths below are relative to `src/main/resources/`. Java helpers and tests have their own directory `AGENTS.md`.

| File | Purpose |
|---|---|
| `pom.xml` | OSGi bundle. Test scope: JUnit 5 and the ESM fullstack template `-common`/`-root` jars (all transitives excluded) for the toolchain checks. |
| `tatami-tests.yaml` | Template registry. Toolchain entries under `models/<Model>/`: `.sdkmanrc` (`sdkmanrc.hbs`), `.gitattributes`, `mvnw` (rwx), `mvnw.cmd`, `.mvn/wrapper/maven-wrapper.properties`, `pnpmw` (rwx), `pnpmw.cmd`. See change: project-local-toolchain. |
| `karaf-features/pom.xml.hbs` | Aggregated Karaf feature POM. `feature-verify` descriptors: platform `features`, `features-sdk`, `features-spring-legacy` (Spring 5.3, not in Karaf 4.5). Committed `karaf-features/pom.xml` must match. See change: karaf45-jakarta-runtime. |
| `karaf-features/src/main/feature/feature.xml.hbs` | `tatami-tests-prototype`, one feature per model, `tatami-tests-all`. No `pax-cdi-weld`: Karaf 4.5 has none. See change: karaf45-jakarta-runtime. |
| `models/model/gitattributes.hbs` | Reference root `.gitattributes`: `*.cmd` CRLF; `mvnw`, `pnpmw`, `*.sh` LF. No fragment hook. |
| `models/model/gitignore.hbs` | Reference root `.gitignore`. Ignores `.nodejs`; no toolchain file ignored. |
| `models/model/judo.sh.hbs` | Reference `judo.sh`. Derived from the ESM template `judo.sh.hbs` (the same toolchain changes as the sibling judo-tatami-jsl-tests) (`validate_judo_mvn` first, lazy once-only `resolve_maven`: `mvnd` default, `./mvnw` fallback with one stderr notice, `JUDO_MVN=mvnw` switch, explicit `JUDO_MVN=mvnd` missing exits naming `JUDO_MVN=mvnw`, daemon stop/purge whenever mvnd selected, helpers on `./mvnw`; `JUDO_SDKMAN=0`, `version`) with three tatami-specific lines kept (keycloak image / postgres tag parameters `dockerKeycloakImage`, `dockerKeycloakTag`, `dockerPostgresTag`, `calculate_modules` with `shouldGenerateInterceptorModule`) and `refresh_root_gitignore` removed (reference pom has no gitignore sync; its `.gitignore` is static). Every `goal@execution-id` it invokes must exist in the reference root pom (`ToolchainContractTest`). Resync on ESM `judo.sh` changes. See change: mvnd-default. |
| `models/model/mvn/wrapper/maven-wrapper.properties.hbs` | Script-only wrapper properties. Byte copy of ESM template; renders `toolchainMavenRepoUrl`, `toolchainMavenVersion`. |
| `models/model/mvnw.cmd.hbs` | Windows Maven wrapper. Byte copy of ESM template. CRLF; stored byte for byte (`*.cmd.hbs -text`). |
| `models/model/mvnw.hbs` | POSIX Maven wrapper. Byte copy of ESM template. LF. |
| `models/model/pom.xml.hbs` | Per-model root POM. `maven-compiler-plugin` management sets `<release>21</release>` (also on JDK 25) and `<proc>full</proc>`: annotation processors (Lombok) run explicitly. Committed `models/<Model>/pom.xml` must match. |
| `models/model/pnpmw.cmd.hbs` | Windows pnpm wrapper. Byte copy of ESM template. CRLF. |
| `models/model/pnpmw.hbs` | POSIX pnpm wrapper. Byte copy of ESM template; node/pnpm/frontend-plugin pins from `toolchain*` helpers. LF. |
| `models/model/sdkmanrc.hbs` | `.sdkmanrc`: `java=` and `mvnd=` only, never `maven=`. Replaces the former static `sdkmanrc` copy. |

Shared templates must stay byte-identical to the ESM template (`ToolchainContractTest`): change them there first, then copy.
