## Tasks for judo-tatami-tests

Part of feature: **adopt-yaml-pipeline**

# Module tasks — judo-tatami-tests (feature adopt-yaml-pipeline, branch feature/JNG-6460_AdoptYamlPipeline)

Source: openspec/changes/adopt-yaml-pipeline/ (master) + test-plan.md (fold, 2026-12-03).
Role: downstream product of judo-esm-fullstack-project-template (rank 11). Verify-and-adapt only; no product code change expected.

## 1. judo-tatami-tests (rank 11)

- [ ] 1.1 Version wiring (master D10):
  - add a `judo-tatami-pipeline-version` property to the root `pom.xml`;
  - add `judo-tatami-pipeline` to judo-tatami-tests' dependencies in the superproject `project-meta.yml`;
  - pass `<judoTatamiPipelineVersion>${judo-tatami-pipeline-version}</judoTatamiPipelineVersion>` in `generator-template/src/main/resources/models/model/pom.xml.hbs`, next to `judoTatamiClientVersion` (the `models/*/pom.xml` are generated from it by `regenerate-project.sh`; never hand-edit them);
  - then run `./project.py -bm feature/JNG-6460_AdoptYamlPipeline -fv -up`, which sets the template, `judo-tatami-client-version` and `judo-tatami-pipeline-version` to the feature CI versions.
- [ ] 1.2 Regenerate every test project (`./regenerate-project.sh`). Expect each `models/*/application/model/pom.xml` to switch from `judo-tatami-workflow-maven-plugin` to `judo-pipeline-maven-plugin`, a new `application/model/pipeline.yaml`, module poms without `generate` executions, and the placeholder files. Commit the regenerated output as one commit.
- [ ] 1.3 Check each test project's `.generator-ignore` for protected poms in the master Migration Plan list (8 + 2 per actor); any hit is a partial-protection hazard. Migrate it per the master design (fragments), never by keeping the workflow-mode pom.
- [ ] 1.4 If a test project needs the workflow layout (a test that exercises the workflow plugins themselves), set `usePipeline=false` in that project's `generator-parameter.properties` and record why.

## F. Folded test tasks (test-plan.md, automated rows)

- [ ] Add product-itest test: REG downstream product — the existing CI build of this module is the test; copy harness glue from
      runtime/judo-tatami-tests/pom.xml (`-Dmodels=true -DmodelModules=true` model build) and its existing per-project tests under models/*; Triple: judo-tatami-tests on the feature build of the template / `./regenerate-project.sh` then `mvn clean install -Dmodels=true -DmodelModules=true` / every generated test project regenerates into the pipeline layout and the build and its tests are green with the same test count as on develop
      (test-plan #TP-29)

