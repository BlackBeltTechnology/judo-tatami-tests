## Tasks for judo-tatami-tests

Part of feature: **project-local-toolchain**

## 5. judo-tatami-tests (rank 11)

No test sources exist outside the reference models. The static check (5.1.1) is new infra. Product-itest exemplar: the existing `models/*` generate-and-build reactor run by `.github/workflows/build.yml` (`./mvnw … -f models/<M>`).

### 5.1 Tests first
- [x] 5.1.1 Add unit test: reference roots satisfy the toolchain contract — no in-module exemplar (new static check, e.g. a JUnit test in `generator-template` or a verify script run in the build; model it on the ESM template's `PipelineLayoutTest.java`); Triple: every regenerated `models/<M>/` root / static check / `mvnw`, `mvnw.cmd`, `.mvn/wrapper/maven-wrapper.properties`, `pnpmw`, `pnpmw.cmd`, `.gitattributes` with CRLF `.cmd` and LF scripts; `judo.sh` with `JUDO_MVN` selection; `.sdkmanrc` without `maven`; `gitignore` has `.nodejs` and no toolchain file; duplicated defaults equal the ESM template defaults (3.9.10, 24.13.1, 10.15.0, 21.0.7-zulu, 1.0.2) (test-plan #TP-69). Verify it fails on the current generator-template.
- [x] 5.1.2 Add unit test: generator-template line endings — copy harness glue from 5.1.1; Triple: repo sources / `git ls-files --eol` + repo `.gitattributes` / `.cmd.hbs` `i/crlf`, script templates `i/lf` (test-plan #TP-16)
- [x] 5.1.3 Add product-itest check: reference models still build — copy harness glue from the `models/*` reactor build in `.github/workflows/build.yml`; Triple: all reference models regenerated with the feature template versions / build as CI does / green (test-plan #TP-71)

### 5.2 Implementation (D10)
- [x] 5.2.1 Bump `judo-esm-fullstack-project-template-version` (and the ui template versions) to the feature builds.
- [x] 5.2.2 `generator-template/src/main/resources/models/model/`: add `mvnw*`, wrapper properties (3.9.10), `pnpmw*`, `gitattributes` templates; `judo.sh.hbs` gets the ESM `judo.sh` changes; `sdkmanrc` → `java=21.0.7-zulu`, `mvnd=1.0.2`, no `maven`; `gitignore.hbs` gains `.nodejs`. Register them in the generator-template registry (registry change, separate task in the same commit series). Verify TP-69.
- [x] 5.2.3 Repo `.gitattributes` + renormalisation. Verify TP-16.
- [x] 5.2.4 Regenerate and commit all reference models. Verify TP-69 and TP-71.
- [x] 5.2.5 Module OpenSpec change: `generator-template` delta (reference root contract). Update directory `AGENTS.md` rows. Verify `openspec validate --strict` in the module.


### 5.3 mvnd default (change `mvnd-default`, section 3)
- [x] 5.3.1 `ToolchainContractTest` first: mvnd default selection in the generator-template `judo.sh.hbs` and every reference `judo.sh` (validate first, lazy `resolve_maven`, mvnw fallback and `JUDO_MVN=mvnw`, usage), build scripts and module docs; confirmed failing on the previous generator-template.
- [x] 5.3.2 `judo.sh.hbs` mirrors the ESM selection; `toolchain-env.sh` (mvnd default, `./mvnw` fallback with one notice, `JUDO_MVN=mvnw`, `sdk env` guarded under `set -e`, `JUDO_SDKMAN=0`) shared by `regenerate-project.sh` and the `full-build-*.sh` scripts; module docs and this change's specs aligned.
- [x] 5.3.3 Regenerate and commit all reference models (only `judo.sh` changes). Verify generator-template tests and one model generation.

Verification notes: 5.1.3 (TP-71) = existing `models/*` CI reactor, run locally as CI does (`./mvnw -f models/<M>`; generation for all 8, full `install` for ActionGroupTest and CRUDActionsTest; Karaf/Docker/schema-docker skipped as in CI). 5.1.1/5.1.2 were red on the pre-change generator-template (12 of 13 failed) and are green now (13/13).
