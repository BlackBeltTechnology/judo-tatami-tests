## Tasks for judo-tatami-tests

Part of feature: **adopt-yaml-pipeline**

# Module tasks — judo-tatami-tests (feature adopt-yaml-pipeline, branch feature/JNG-6460_AdoptYamlPipeline)

Source: openspec/changes/adopt-yaml-pipeline/ (master) + test-plan.md (fold, 2026-12-03).
Role: downstream product of judo-esm-fullstack-project-template (rank 11). Verify-and-adapt only; no product code change expected.

## 1. judo-tatami-tests (rank 11)

- [x] 1.1 Version wiring (master D10):
  - add a `judo-tatami-pipeline-version` property to the root `pom.xml`;
  - add `judo-tatami-pipeline` to judo-tatami-tests' dependencies in the superproject `project-meta.yml`;
  - pass `<judoTatamiPipelineVersion>${judo-tatami-pipeline-version}</judoTatamiPipelineVersion>` in `generator-template/src/main/resources/models/model/pom.xml.hbs`, next to `judoTatamiClientVersion` (the `models/*/pom.xml` are generated from it by `regenerate-project.sh`; never hand-edit them);
  - then run `./project.py -bm feature/JNG-6460_AdoptYamlPipeline -fv -up`, which sets the template, `judo-tatami-client-version` and `judo-tatami-pipeline-version` to the feature CI versions.
- [x] 1.2 Regenerate every test project (`./regenerate-project.sh`). Expect each `models/*/application/model/pom.xml` to switch from `judo-tatami-workflow-maven-plugin` to `judo-pipeline-maven-plugin`, a new `application/model/pipeline.yaml`, module poms without `generate` executions, and the placeholder files. Commit the regenerated output as one commit.
- [x] 1.3 Check each test project's `.generator-ignore` for protected poms in the master Migration Plan list (8 + 2 per actor); any hit is a partial-protection hazard. Migrate it per the master design (fragments), never by keeping the workflow-mode pom.
- [x] 1.4 If a test project needs the workflow layout (a test that exercises the workflow plugins themselves), set `usePipeline=false` in that project's `generator-parameter.properties` and record why.

- [x] 1.5 Scope expansion 2 (JNG-6461): set `judo-esm-fullstack-project-template-version`, `judo-tatami-pipeline-version` and `judo-tatami-version` in the root `pom.xml` to the new feature CI versions (built on the fixed judo-meta-esm / judo-meta-expression-asm) and re-run TP-29.

## F. Folded test tasks (test-plan.md, automated rows)

- [x] Add product-itest test: REG downstream product — the existing CI build of this module is the test; copy harness glue from
      runtime/judo-tatami-tests/pom.xml (`-Dmodels=true -DmodelModules=true` model build) and its existing per-project tests under models/*; Triple: judo-tatami-tests on the feature build of the template / `./regenerate-project.sh` then `mvn clean install -Dmodels=true -DmodelModules=true` / every generated test project regenerates into the pipeline layout and the build and its tests are green with the same test count as on develop
      (test-plan #TP-29)


## Status notes (2026-12-04)

- 1.1: root `pom.xml` properties edited directly (no `project.py -fv -up`): template `1.0.0.20261204_090058_5ebba77e_feature_JNG_6460_AdoptYamlPipeline`, tatami-client `1.1.0.20261204_063140_33721664_feature_JNG_6460_AdoptYamlPipeline`, new `judo-tatami-pipeline-version` `1.1.0.20261204_064904_69fa7470_feature_JNG_6460_AdoptYamlPipeline`. `project-meta.yml` dependency added by the feature driver (superproject).
- 1.2: regeneration changes only `models/*/pom.xml` (+`judoTatamiPipelineVersion`, 8 projects). `models/*/application/**` is gitignored build output (except e2e playwright tests); the pipeline layout (`judo-pipeline-maven-plugin`, `application/model/pipeline.yaml`, frontend placeholders) is produced at generation time and verified in a clean worktree for all 8 projects.
- 1.3: tracked `.generator-ignore` files list only `playwright/helpers/ApiHelper.ts`, `playwright/playwright.config.ts` or nothing; no protected pom from the Migration Plan list. Zero hits, nothing to migrate.
- 1.4: no test exercises the workflow plugins themselves; all projects stay on the default `usePipeline=true`. No workflow-mode project.
- TP-29: CI-equivalent build (`-DskipApplicationBuild -DgenerateApplication compile`, then `-DskipKaraf -DskipDocker -DskipSchemaCli -DskipSchemaDocker install`, `-f models/<Name>`) green for all 8 projects on feature and on develop. Same reactor module count, 0 JUnit tests on both (the CI build runs none; Playwright is the separate E2E workflow), identical compiled class / frontend dist / schema output counts.
- 1.5 (JNG-6461): root `pom.xml` now pins template `1.0.0.20261204_192819_ed8cce81_feature_…`, judo-tatami-pipeline `1.1.0.20261204_183331_2a3025e1_feature_…`, judo-tatami `1.1.0.20261204_183012_81b02659_feature_…` (tatami-client unchanged). No regeneration: no generated/tracked file embeds these values. TP-29 re-run in clean worktrees: 8/8 green on feature and develop, identical module/class/frontend/schema counts, 0 JUnit tests on both; 0 `ArrayIndexOutOfBounds` / `ASM Transformations failed` hits in all generate+build logs.
