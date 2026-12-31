## Tasks for judo-tatami-tests

Part of feature: **karaf45-jakarta-runtime**

# judo-tatami-tests (rank 11)

Change `karaf45-jakarta-runtime`. Build and test on JDK 21.

The user approved on 2026-12-31 that the agents of this module may read, but not change, all files below the superproject checkout; reading with the shell is covered. Nothing outside the checkout. If you need a decision, write it down here and leave the task unticked instead of waiting for an answer.

- [x] Run `python openspec/changes/karaf45-jakarta-runtime/convert-jakarta.py <module>` from the superproject, in a commit of its own (design D2, D3)
  - It changed only `karaf-version` in `pom.xml` and the Karaf version in `AGENTS.md` and `README.md`. Not committed: the orchestrator commits. This repository has no code with `javax.ws.rs`, `javax.servlet` or `javax.xml.bind`.
- [x] Fix what is not mechanical: `Import-Package` ranges, SCR descriptors, library versions, changed APIs
  - Same fixes as in `judo-tatami-jsl-tests`, in `karaf-features` and `karaf-offline`: no `pax-cdi-weld`; Spring 5.3 from `features-spring-legacy` of the platform; `javax.xml.bind` removed from `etc/jre.properties`; log pattern renamed to `log4j2.outpattern`. New static test `KarafRuntimeTest`, because these modules are built with `-Ddist=true` only. No `Import-Package` ranges or SCR descriptors here.
- [x] ESM reference project is generated, builds and passes; REST code uses `jakarta.ws.rs` (test-plan #TP-4)
  - Two points were open after the first run; both are settled (below).
  - Done, with the local versions of the upstream modules: all 8 models generated and built with their frontends; no `javax.ws.rs`, `javax.servlet` or `javax.xml.bind` in the generated Java and XML files. The offline distribution was started on Karaf 4.5.1 with Keycloak 23: all 8 applications start, `/system/health` is OK, no error in the log at start. Not run: the Docker image, PostgreSQL.
  - Playwright against that distribution: 46 passed, 5 passed after a retry, 77 failed, 9 skipped (`DebateTest` 1/0/0/0, `CRUDActionsTest` 8/1/4/1, `RelationTest` 17/2/19/6, `OperationParametersTest` 7/2/12/0, `ActionGroupTest` 13/0/42/2).
  - **Stale Playwright tests, not caused by this change.** The Playwright run of `develop` on Karaf 4.4 (GitHub run 52952364531, 2026-12-31) has the same number of failures per suite: 12, 42, 4, 19 and 0, 77 in total. The 77 tests fail in the browser code of the tests: they read ids that are now one level deeper in `VisualElementIds.ts`, or use selectors that do not fit MUI 7 and its date picker 8. Not caused by this change: the E2E helpers generated from `origin/develop` are byte-identical, and the React sources (compared for 4 models) differ only in the order of some lines. Until they are repaired, those scenarios are not tested on Karaf 4.5. Proposal: a change of its own.
  - **HTTP 500 for frontend files, fixed in `judo-platform`:** the feature `judo-platform-cxf-jaxrs` switches the file cache of Jetty off (jetty.project#16234). 47184 parallel requests to the frontends of this distribution: no error, no wrong content; before 429 errors and 5 wrong contents in 23592. When several requests ask at the same time for a file that is not cached yet, Jetty 12.1.14 sometimes answers 500: `IllegalStateException: already released` in `CachingHttpContentFactory$CachedHttpContent.writeTo`. 75 of 5216 requests, with 32 parallel clients; none once the files are cached. A page can fail to load for the first users after a start. The web server comes with Karaf 4.5 (Pax Web 11.1.4), so the fix belongs to `judo-platform` or a newer Jetty, not to this module.
- [x] Set `<revision>` in `pom.xml` from 1.0.0 to 2.0.0, keep a `-SNAPSHOT` suffix if there is one (design D5)
  - The marker comments of the generated files contain the version, so they changed too.
- [x] The module build passes, with the command from the agent prompt
  - This command builds only the parent, because all modules are in profiles. `project.py` got its Python packages from a temporary uv environment, and a placeholder in `JUDO_GITHUB_TOKEN`, which `-bs` does not use.
  - Also built by hand with the same version properties: the generator modules (24 tests), all model and application modules, `karaf-features` and `karaf-offline`.
  - Found, not changed: `full-build-parallel.sh` does not work any more, on `develop` too. It builds the models with `-DskipReact` and the frontends in a later step with `-DskipModel`, but the React generator now runs in `application/model`, so no `package.json` is generated.

