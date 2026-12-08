# Test Plan — system-actor-no-frontend (JNG-6466)

Owning module of every automated row: `judo-esm-fullstack-project-template` (rank 10), except TP-20
(`judo-tatami-tests`, rank 11).

Levels:
- `unit` = surefire tests in the owning module:
  - `-common`: `StoredVariableHelperTest` (helper logic, EMF `ActorType`s built in memory);
  - `-test`: JUnit tests over the trees the module generates in `generate-sources` (`GeneratedTrees`, `Poms`
    helpers; exemplars `PipelineLayoutTest`, `WorkflowByteIdentityTest`).
- `product-itest` = the `judo-tatami-tests` build (generates and builds real projects from the template).
- `manual-only` = checked by hand at ship time, never folded.

Fixtures (design D4): `target/fixtures/northwind-system.model` (`ExternalUser` → `kind="SYSTEM"`) and
`northwind-systemonly.model` (all five actors SYSTEM), produced in `initialize`. Generation-only variants
(`validateModels=false`, `generateLauncherModule=true`, `generateE2eModule=true`): `northwind-launcher`
(Northwind reference), `northwind-launcher-workflow` (same, `usePipeline=false`), `systemactor`, `systemactor-optin`, `systemactor-workflow`, `systemactor-filtered`,
`systemonly`, `inert`, `upgrade`. `E` = `ExternalUser`, `<E>` its actor path.

| #id | Scenario (precondition / action / expected) | level | disposition | Owning module |
|---|---|---|---|---|
| TP-1 | [EP parsing] `systemActorFrontends` unset, `""`, `" , "`, `" a::S , ,b::T,a::S "` / parse / `{}`, `{}`, `{}`, `{a::S, b::T}` (trimmed, empties dropped, duplicates collapsed) | unit | automated | judo-esm-fullstack-project-template |
| TP-2 | [decision table] actor HUMAN unlisted / HUMAN listed-not-applicable / SYSTEM unlisted / SYSTEM listed / `isFrontendActor` / true / (see TP-6) / false / true | unit | automated | judo-esm-fullstack-project-template |
| TP-3 | [ordering] actors `[H1, S, H2]`, nothing listed / `frontendActorTypes` / `[H1, H2]` in input order; empty input → empty list | unit | automated | judo-esm-fullstack-project-template |
| TP-4 | [model level] ResourceSet with `H`+`S`, helper called with model / `hasFrontendActors` / true; all-SYSTEM → false; all-SYSTEM with one listed → true; model with no actor at all → true (today's output kept); result is the same when the template's `actorTypes` subset is `[S]` only | unit | automated | judo-esm-fullstack-project-template |
| TP-5 | [error] `systemActorFrontends=m::NoSuch`, model SYSTEM actors `m::S1, m::S2` / `systemActorFrontendsValid(model)` / throws `IllegalArgumentException` whose message contains `m::NoSuch`, `m::S1`, `m::S2`; the same text is logged at ERROR; the pure helpers `isFrontendActor`, `frontendActorTypes`, `hasFrontendActors` never throw for that list | unit | automated | judo-esm-fullstack-project-template |
| TP-6 | [error] `systemActorFrontends=<fQName of HUMAN H>` / evaluate / same exception as TP-5 naming `H` | unit | automated | judo-esm-fullstack-project-template |
| TP-7 | [actor filter] entry names SYSTEM actor `S` present in the ResourceSet but absent from the passed collection `[H]` / `frontendActorTypes([H])` / no exception, returns `[H]` | unit | automated | judo-esm-fullstack-project-template |
| TP-8 | [default, presence/absence] `systemactor` variant / read tree / no `frontend-react/<E>/`, no `e2e/<E>/`, no `Run And Open … ExternalUser Frontend.launch`; the four HUMAN actors have all three | unit | automated | judo-esm-fullstack-project-template |
| TP-9 | [default, aggregators] `systemactor` / read `frontend-react/pom.xml`, `e2e/pom.xml`, `frontend-react/README.adoc`, `karaf-features/pom.xml`, `feature.xml` / none references `<E>`; each references all four HUMAN actors | unit | automated | judo-esm-fullstack-project-template |
| TP-10 | [default, pipeline] `systemactor` / parse `model/pipeline.yaml` / no generator whose `applications` names `E`; `ui-react`, `ui-typescript-rest`, `ui-e2e` present for each HUMAN actor; no `frontend-react/<E>/generator-parameter.properties` | unit | automated | judo-esm-fullstack-project-template |
| TP-11 | [opt-in] `systemactor-optin` (`systemActorFrontends=<E fQName>`) vs `northwind-launcher` / compare every file under `frontend-react/`, `e2e/`, `launcher/`, `karaf-features/` and `model/pipeline.yaml` / byte-identical | unit | automated | judo-esm-fullstack-project-template |
| TP-12 | [backend unchanged] (a) `systemactor` vs `systemactor-optin`: every file outside `frontend-react/`, `e2e/`, `launcher/`, `karaf-features/`, `model/pipeline.yaml`, `.generated-files*` byte-identical; (b) `systemactor` vs `northwind-launcher`: every file outside `frontend-react/`, `e2e/`, `launcher/`, `.generated-files*` identical, and `model/pipeline.yaml` / `karaf-features/` files identical after removing exactly `E`'s UI generators and frontend dependency/bundle lines | unit | automated | judo-esm-fullstack-project-template |
| TP-13 | [workflow layout] `systemactor-workflow` (`usePipeline=false`) / read tree / same omissions as TP-8/TP-9 (no `<E>` actor poms with `generate` executions, no `E` launcher, no module/bundle entries); HUMAN actor files (incl. launchers) identical to `northwind-launcher-workflow` | unit | automated | judo-esm-fullstack-project-template |
| TP-14 | [no frontend actor] `systemonly` / read tree / no `frontend-react/`, no `e2e/` directory; no generated pom lists a `frontend-react` or `e2e` module; every `<module>` of every generated pom exists; no UI generator in `pipeline.yaml`; no frontend dependency/bundle in Karaf files | unit | automated | judo-esm-fullstack-project-template |
| TP-15 | [byte identity, pipeline] `esm/root` (+ `application`) and `northwind-launcher` vs `src/test/resources/baseline-pipeline/` captured from the pre-change template / compare template-generated files (root `<revision>` normalised; `verify.groovy`, `model/*.model`, `judo-version.properties` excluded) / identical | unit | automated | judo-esm-fullstack-project-template |
| TP-16 | [byte identity, workflow] existing `WorkflowByteIdentityTest` (`root-workflow` vs `baseline-workflow`) / run unchanged / passes without touching the baseline | unit | automated | judo-esm-fullstack-project-template |
| TP-17 | [state transition: upgrade] `upgrade`: Northwind generated into dir X, then `northwind-system.model` generated into the same X / read X / `frontend-react/<E>/pom.xml`, `generator-parameter.properties`, `e2e/<E>/pom.xml`, the `E` launcher are gone; `frontend-react/<E>/.generator-ignore` remains (self-protected); no pom references `<E>` frontend/e2e; a further regeneration with `actors=<a HUMAN actor>` leaves `<E>`'s remaining files untouched | unit | automated | judo-esm-fullstack-project-template |
| TP-18 | [actor filter] `systemactor-filtered` (`actors=<E fQName>`) / read tree / `frontend-react/pom.xml`, `e2e/pom.xml`, `frontend-react/model/`, `e2e/model/` exist (model-level decision); no `<E>` frontend files | unit | automated | judo-esm-fullstack-project-template |
| TP-19 | [inert parameter] `inert`: `generateFrontendModule=false`, `generateE2eModule=false`, `generateLauncherModule=false`, `systemActorFrontends=m::NoSuch` / generate / generation succeeds (build passes) although every frontend-side template is still rendered by the engine; no `frontend-react/`, `e2e/`, `launcher/` exists | unit | automated | judo-esm-fullstack-project-template |
| TP-20 | [regression, product] `judo-tatami-tests` on the new template version (models have no SYSTEM actor) / generate (`-DgenerateApplication`) and build the generated reactor as CI does / green (byte identity is covered by TP-15/TP-16) | product-itest | automated | judo-tatami-tests |
| TP-21 | [error, end to end] Maven plugin generation of `systemactor` with `systemActorFrontends=m::NoSuch` / run / build fails; console shows the ERROR line naming `m::NoSuch` and the model's SYSTEM actors | — | manual-only | |
| TP-22 | [no frontend actor, build] full root+application generation of `northwind-systemonly.model` / `mvn clean install` / reactor builds | — | manual-only | |
| TP-23 | [downstream] RackInspect on the new template: remove `.generator-ignore` workarounds, fragment overrides and `ai_service` frontend/e2e folders, regenerate / build / green, no `AiService` frontend generated | — | manual-only | |

New level/harness: none (fixtures and variants extend the existing `-test` executions; `upgrade` reuses the
generator's normal `.generated-files` cleanup).
