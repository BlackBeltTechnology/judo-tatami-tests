## Tasks for judo-tatami-tests

Part of feature: **system-actor-no-frontend**

## 2. judo-tatami-tests (rank 11)
- [x] 2.1 Bump `judo-esm-fullstack-project-template-version` to the feature build of the template
- [x] 2.2 Add product-itest check: regression on the new template — copy harness glue from the existing `models/*` generate-and-build reactor (e.g. `models/CRUDActionsTest/pom.xml`); Triple: all test models (no SYSTEM actor) on the new template / generate with `-DgenerateApplication`, then build the generated reactor as CI does / green (test-plan #TP-20)
  - Covered by the existing `Build project` workflow (`-DgenerateApplication` + reactor build): run 48105939648 green on PR #292 head.
- [ ] 2.3 Merge only after judo-esm-fullstack-project-template#177; then replace the feature pin with the template's develop version (superproject develop-version step).
