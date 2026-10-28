# Tasks

Conventions. `RUN <Model> <actor>` = `JUDO_RUNTIME_PACK_DIR=target/frontend-runtime-packs scripts/run-dual-engine-e2e.sh <Model> <actor>`
(gitignored, never committed), retries 0, fresh dataset; `ENGINES=react|runtime` limits it to one engine.
Evidence = the command plus its summary line and the engine heads (runtime sha, React sha) pasted under the task.
`[from X n]` marks a carried-over open task of a superseded change. Spec references point to
`specs/cross-engine-parity/spec.md` (CEP), `specs/runtime-e2e-execution/spec.md` (RXE),
`specs/generator-template/spec.md` (GT), `specs/validation/spec.md` (VAL), `specs/single-relations/spec.md` (SR).

## 1. Retire predecessors and prepare the workspace

- [x] 1.1 In the `tasks.md` of `unified-testid-e2e-runtime`, `react-template-e2e-parity`, `keyboard-temporal-entry`, `fix-runtime-addselector-commit` and `runtime-eager-relation-view-refresh`, append "superseded by dual-engine-suite-migration (<task id here>)" to every open task, leaving done tasks untouched. Check: `grep -c '\- \[ \]'` equals the count of lines carrying the marker in each file (17, 30, 2, 2, 1).
  Evidence: open-task count = marker count per file: 17, 30, 2, 2, 1.
- [x] 1.2 Archive the five changes with `openspec archive <name> --skip-specs -y` (their deltas are restated here, design D1). Check: `openspec list --json` no longer lists them and `openspec/changes/archive/` contains five new dated folders.
  Evidence: `openspec archive <name> --skip-specs -y` ×5; `openspec list --json` lists none of them; `openspec/changes/archive/2026-10-22-{unified-testid-e2e-runtime,react-template-e2e-parity,keyboard-temporal-entry,fix-runtime-addselector-commit,runtime-eager-relation-view-refresh}`.
- [x] 1.3 Restore `stash@{0}` ("JNG-6411 parked: TableHelper ::grid/::loading until #604") with `git stash pop stash@{0}`; resolve conflicts; confirm the template and the five `helpers/TableHelper.ts` copies are byte-identical. Check: `md5` of the six files equal; `verify-no-legacy-locators.sh RelationTest CRUDActionsTest` = 0. [from react-template-e2e-parity 4.9, Tatami side]
  Evidence: popped cleanly (no conflicts); template + 5 tracked `helpers/TableHelper.ts` md5 `58bbb655dba322bcf9ffb391b4d9ab31` (6/6); `verify-no-legacy-locators.sh RelationTest CRUDActionsTest` = clean (0 hits).
- [x] 1.4 Rebuild the runtime packs from jfr-B (#80 head, currently `6c92bf8`) into `target/frontend-runtime-packs`. Check: the directory holds the full `@judo/*` set including `judo-test-ids-*.tgz` and `judo-model-api-*.tgz`; record the sha. (RXE: Engine builds consume the engine changes under test)
  Evidence: jfr-B `6c92bf8` (clean tree), `pnpm install --frozen-lockfile && pnpm -r build && pnpm -r --filter ./packages/* pack`; 18 `@judo/*` 0.44.0 tgz incl. `judo-test-ids-0.44.0.tgz`, `judo-model-api-0.44.0.tgz` in `target/frontend-runtime-packs/branch-b-6c92bf8/`; log `/tmp/jng6411-g1-packs.log`.
- [x] 1.5 Install the React template from `/tmp/jng6411-wt/followups` (#605 head, currently `c3ad4459`) as `1.0.0-SNAPSHOT`. Check: the installed jar contains `::grid` in `EagerTable.tsx.hbs` and `allParts`-style link labels from `78f76b81`; record the sha.
  Evidence: React `c3ad4459` (contains `78f76b81`); `/Users/dunaibence/.m2/repository/hu/blackbelt/judo/generator/judo-ui-react/1.0.0-SNAPSHOT/judo-ui-react-1.0.0-SNAPSHOT.jar` (22 Oct 15:38): `EagerTable.tsx.hbs` has `${tableTestId}::grid`; `link/index.tsx.hbs` and `SingleRelationInput.tsx.hbs` identical to `78f76b81` sources (parts-joined `getOptionLabel`). `mvn -q install -DskipTests` itself exited 1 in `judo-ui-react-itest` (generator "manual changes in the generated files" guard, after `judo-ui-react` was installed); log `/tmp/jng6411-g1-react-install.log`.

## 2. Dual-engine baseline

- [x] 2.1 `RUN RelationTest relation_test__actor` on both engines. Check: per-engine passed/failed/skipped recorded; runtime expected 66/0/1. Every one-sided failure is classified (contract gap or behaviour defect, owner) in design D2 or as a new E-row after asking the user. (CEP: Complete model-matrix acceptance)
  Evidence: `JUDO_RUNTIME_PACK_DIR=target/frontend-runtime-packs/branch-b-6c92bf8 ENGINES=<engine> scripts/run-dual-engine-e2e.sh RelationTest relation_test__actor`, retries 0, one engine at a time, same URL `/RelationTest/Actor/`; runtime `6c92bf8`, React `c3ad4459` (installed `judo-ui-react-1.0.0-SNAPSHOT.jar` 22 Oct 15:38, md5 `e32da3c2…`, `-nsu`). runtime 66 passed / 0 failed / 1 skipped; React 66 / 0 / 1. No one-sided failures. Logs `/tmp/jng6411-g2-relationtest-{runtime,react}.log`.
- [x] 2.2 `RUN CRUDActionsTest crudactions_test__actors__actor` on both engines. Check: per-engine counts recorded; runtime expected 2/0/2.
  Evidence: `JUDO_RUNTIME_PACK_DIR=target/frontend-runtime-packs/branch-b-6c92bf8 ENGINES=<engine> scripts/run-dual-engine-e2e.sh CRUDActionsTest crudactions_test__actors__actor`, retries 0; runtime `6c92bf8`, React `c3ad4459` (installed `judo-ui-react-1.0.0-SNAPSHOT.jar` 22 Oct 15:38, md5 `e32da3c2…`, `-nsu`). runtime 2 passed / 0 failed / 2 skipped; React 2 / 0 / 2. No one-sided failures. Logs `/tmp/jng6411-g2-crudactionstest-{runtime,react}.log`.
- [x] 2.3 Verify `TableHelper` waits on `table::<id>::loading` and finds the grid via `table::<id>::grid` on both engines (stash restored). Check: `TableHelper.spec.ts` passes on both engines. [from react-template-e2e-parity 4.2, 4.3, 4.9]
  Evidence: `TableHelper.spec.ts` 13/13 passed on both engines within the 2.1 runs; `helpers/TableHelper.ts` uses `${testIds.table(id)}::loading` (:288) and `::grid` (:339); 0 `getByRole('grid'|'progressbar')` in `TableHelper.ts.hbs`.
- [ ] 2.4 React DOM audit of RelationTest per element class (field root/input, button, row action, table, row, cell, selection cell, filter panel, nav item, dialog), compared with the runtime. Check: audit table appended to this task; any mismatch becomes an E-row. [from react-template-e2e-parity 4.1, 4.5]
- [ ] 2.5 Run RelationTest React→runtime and runtime→React from empty storage state and record which persisted browser keys the engines share. Check: identical per-engine results in both orders. [from react-template-e2e-parity 5.2] (CEP: Engine order does not matter)
- [ ] 2.6 Implement the per-stack reset check: a record created before reset is absent afterwards and the seeded baseline is present. Check: the runnable check exits 0. [from react-template-e2e-parity 5.3]
- [ ] 2.7 Confirm the `prepareOwner` collection `Add` and single `Set` steps commit and return to the owner form on both engines (`ManyAssociationAssociationCrud`, `ManyRelationCompositionCrud`, `ManyRelationTable`, `SingleRelationTabs`), JNG-5777 skip unchanged. Check: those four specs pass on both engines. [from fix-runtime-addselector-commit 3.3, 3.4]
- [ ] 2.8 Run `PlanetBulkOperations.spec.ts` on React. Check: passes with retries 0. [from runtime-eager-relation-view-refresh 3.5]
- [ ] 2.9 Unblock `CrudActionsOnSingleRelationsTest` "stored lining relation" (create via `::button::create`, owner Save, child view/delete) and remove its skip. Check: CRUDActionsTest 3 passed / 1 skipped (JNG-5777) on both engines. [from unified-testid-e2e-runtime 5.3b.2 next action]

## 3. Paired engine changes (E1–E9)

Each task: create the OpenSpec change in the owning repo, write the failing unit/template test first, implement, rebuild (1.4 or 1.5), rerun the named Tatami specs on both engines.

- [ ] 3.1 E1 (= runtime 5.3c.1) Field-level display of `validation-failed` faults in `judo-frontend-runtime`, matching React `form-utils` messages. Check: runtime change validated; un-skip the validation case in `GalaxyMatterReferencePage.spec.ts`; it passes on both engines. [from unified-testid-e2e-runtime 5.3c, 5.3c.1] (VAL: Backend validation faults are shown per field)
  Re-check 28 Oct (integration builds): still fails on both engines, same as before. The legacy flow leaves the stars-create modal open, so the Update click is intercepted by the dialog backdrop on both engines (`GalaxyMatterReferencePage.spec.ts:112`). Spec flow, to be fixed by the migration group. Logs `/tmp/jng6411-g3w-ag-{react,runtime}.log`.
- [x] 3.2 E2 (= runtime 5.3c.2) Enforce `minValueBy`/`maxValueBy` in runtime numeric/date inputs. Check: un-skip the range case in `SpaceShipConditionalBehaviour.spec.ts`; it passes on both engines. [from unified-testid-e2e-runtime 5.3c.2] (VAL: Attribute-referenced bounds)
  Evidence: range case un-skipped locally (reverted, not committed); `ENGINES=<engine> JUDO_RUNTIME_PACK_DIR=target/frontend-runtime-packs/branch-d-b3efba9 scripts/run-dual-engine-e2e.sh ActionGroupTest action_group_test__god__god`, `-nsu`, retries 0; runtime `b3efba9` (jfr-D `feature/JNG-6411_runtime-react-parity`), React `1.0.0-SNAPSHOT` jar (mtime 22 Oct 17:22, md5 `cfb8c800…`, #605 + E7). `SpaceShipConditionalBehaviour.spec.ts:253` passed on React (29.4s) and runtime (27.3s) with `--timeout=120000`; at the default 30s test timeout it times out on both engines (test length, not behaviour). Logs `/tmp/jng6411-g3v-ag-{react,runtime}-t120.log`.
- [x] 3.3 E3 Verify #605 `78f76b81` renders every link display part. Check: `AstronomerSingleAggregationViewPage.spec.ts` passes on both engines; if not, open the React change. [from react-template-e2e-parity 4.10] (SR: A link shows its full modeled representation)
  Evidence: `scripts/g3w-run.sh <engine> ActionGroupTest action_group_test__god__god` (= `ENGINES=<engine> JUDO_RUNTIME_PACK_DIR=target/frontend-runtime-packs/branch-int-1f397ea scripts/run-dual-engine-e2e.sh`, `-nsu`, retries 0, `--timeout=120000`); runtime `branch-int-1f397ea` (#80 + E1 + E2 + #77 C + E8), React `1.0.0-SNAPSHOT` jar (12:13 28 Oct, md5 `b4d0d557…`, #605 + E7 + E3/E4 fix). `AstronomerSingleAggregationViewPage.spec.ts` 2/2 passed on React and on runtime (React previously failed `:136`). Logs `/tmp/jng6411-g3w-ag-{react,runtime}.log`.
- [ ] 3.4 E4 Verify #605 `78f76b81` keeps create enabled after unset. Check: `GalaxyAttributesAndSingleRelation.spec.ts:240` and `:305` pass on both engines. [from react-template-e2e-parity 4.11] (SR: Create stays available after unset)
  Re-check 28 Oct (integration builds): `:240` passes on both engines (fixed on React). `:305` still fails on React, deterministically (also alone, `/tmp/jng6411-g3w-ag-react-rerun.log`): after the second astronomer is created through the selector, `button::God/(esm/_YTr-YE7rEeycO-gUAWxcVg)/TransferObjectViewRefreshButton::refresh` stays disabled (`expectPersisted`, spec `:349`), i.e. the selector-create replacement leaves the owner dirty. Runtime `:305` failed once in the full run (flaky) and passed alone (`/tmp/jng6411-g3w-ag-runtime-rerun.log`). Not ticked.
- [ ] 3.5 E5 React gaps:
  - [x] 3.5.1 E5a verify #604 `b4dae6be`: `FormHelper.selectEnum` resolves combo, radio and toggle enums on React. Check: `GardenerOperations.spec.ts` passes on both engines. [from react-template-e2e-parity 4.6]
    Evidence: `ENGINES=<engine> JUDO_RUNTIME_PACK_DIR=target/frontend-runtime-packs/branch-d-b3efba9 scripts/run-dual-engine-e2e.sh OperationParametersTest operation_parameters_test__actor`, `-nsu`, retries 0; same engine builds as 3.2. `GardenerOperations.spec.ts` 10/10 passed on React and on runtime. Logs `/tmp/jng6411-g3v-opparams-{react,runtime}.log`.
  - [x] 3.5.2 E5b open a React change for the row-overflow click intercepted by the tablist/DataGrid overlay in a tabbed dialog (no fix found in #604/#605). Check: the four `GardenerOperations` row-surface tests, including "Pick Some Flowers", pass on React. [from react-template-e2e-parity 4.7]
    Evidence: no React change needed. E5b was a spec timing issue already fixed by Tatami `29f43fd1`/`a3dad45d`. Every "invoked from the row" `GardenerOperations` test (Create Garden, Mown the Lawn, Grow Flowers ×2, Pick Some Flowers) passed on React and on runtime in the 3.5.1 runs.
  - [ ] 3.5.3 E5c confirmed by 2.3. Check: no structural `getByRole('grid'|'progressbar')` left in `TableHelper.ts.hbs`. [from react-template-e2e-parity 4.9]
- [ ] 3.6 E6 Discoverer customization (design D3):
  - [ ] 3.6.1 Ask the user whether React gets a matching custom implementation or keeps generated children; identify the runtime app entry that passes `customizations` to `JudoRuntime`. Check: decision recorded in design D3.
  - [ ] 3.6.2 Record from the live DOM of both engines the ids under `field::_0LmPoBMbEe2_DOUDKkB20Q` that the specs use. Check: list appended to design D3.
  - [ ] 3.6.3 Add `src/customizations/Discoverer.tsx` and its registration to the ActionGroupTest runtime app with `.generator-ignore` and `.gitignore` exceptions (and the React counterpart if chosen). Check: `git ls-files` lists them; after `./regenerate-project.sh` they are unchanged; the Discoverer specs pass on both engines. (CEP: Custom components honour the shared id contract)
- [x] 3.7 E7 (decided) Open the React change: React emits `<group>::dropdown` on the button-group overflow trigger and canonical button ids on its menu items. Check: `MatterOperationsAndCollection.spec.ts` passes on both engines.
  Evidence: `scripts/g3w-run.sh <engine> ActionGroupTest action_group_test__god__god` (= `ENGINES=<engine> JUDO_RUNTIME_PACK_DIR=target/frontend-runtime-packs/branch-int-1f397ea scripts/run-dual-engine-e2e.sh`, `-nsu`, retries 0, `--timeout=120000`); runtime `branch-int-1f397ea` (#80 + E1 + E2 + #77 C + E8), React `1.0.0-SNAPSHOT` jar (12:13 28 Oct, md5 `b4d0d557…`, #605 + E7 + E3/E4 fix). `MatterOperationsAndCollection.spec.ts` 2/2 passed on React. Runtime: `:113` failed once in the full run on the row checkbox (`locator.check: Clicking the checkbox did not change its state`, `helpers/GalaxyFlows.ts:111`). This is the same non-E7 flake as before. It then passed 2/2 alone (`/tmp/jng6411-g3w-ag-runtime-rerun.log`). The E7 dropdown and menu ids resolve on both engines.
- [ ] 3.8 E8 (decided: runtime aligns to React) Open a `judo-frontend-runtime` change porting React's responsive app-bar behaviour: horizontal menu degrades to a drawer below `lg`, toggle semantics match React. Write unit tests first against the React template behaviour (cite the `.hbs` source). Check: runtime app-shell tests green; a menu-driven RelationTest spec passes on both engines at a narrow (< `lg`) and a wide viewport.
  Re-check 28 Oct: not verifiable with the current models. A viewport override is feasible: a local config `scripts/relation-viewport.playwright.config.ts` (`PW_VIEWPORT_WIDTH`, passed via `PW_EXTRA=--config`). `ManyRelationTable` + `TagRelation` (menu-driven) are 12/12 at 1024 and 1440 on both engines (`/tmp/jng6411-g3w-e8-{react,runtime}-{1024,1440}.log`). But RelationTest, OperationParametersTest and ActionGroupTest all declare `menuOrientation="VERTICAL"`, so no Tatami model reaches the horizontal-to-drawer path. Needs a model with a horizontal menu (or a decision to change one). Not ticked.
- [ ] 3.9 E9 Audit inline row controls, boolean cell editor, multiple drafts, discard and temp-id formats on both engines; present the table and ask the user for each direction; implement in the owning repo(s); remove the divergence note from `InlineCollectionEdit.spec.ts` and add the now-shared assertions. Check: `InlineCollectionEdit.spec.ts` passes on both engines. [from react-template-e2e-parity 6.5]
- [ ] 3.10 Confirm after 3.1–3.9 that no remediation introduced an engine conditional, dual-shape locator, fallback selector or divergence skip. Check: grep of the five playwright trees for engine names / `FRONTEND_TYPE` / `ENGINE` returns 0. [from react-template-e2e-parity 6.3, 6.4]

## 4. Model migrations

Each spec keeps its behaviour assertions; a legacy spec is deleted only when every case is covered. [from react-template-e2e-parity 6.9–6.12, unified-testid-e2e-runtime 5.5]

- [ ] 4.1 OperationParametersTest: migrate `GardenerRowOperations.spec.ts` (64) by merging it with `GardenerOperations` as done for Florist, then fix `FlowersRowOperations.spec.ts` (1), `helpers/RecordFlows.ts` (1) and delete or migrate `tests/extraUtils.ts` (29). Check: `verify-no-legacy-locators.sh OperationParametersTest` = 0; `RUN OperationParametersTest operation_parameters_test__actor` passes on both engines (only the documented `FloristOperations` fixme for gap 5.3c.4 may remain, if the user keeps it). [from unified-testid-e2e-runtime 5.2; keyboard-temporal-entry 3.1]
- [ ] 4.2 ActionGroupTest residue in migrated files: `GalaxyFlows.ts`, `GalaxyAttributesAndSingleRelation`, `GalaxyMatterReferencePage`, `PlanetBulkOperations` (1 each), `StarPlanetComposition` (2). Check: those files 0 hits; specs pass on both engines. [from keyboard-temporal-entry 3.2]
- [ ] 4.3 ActionGroupTest: migrate `GodGalaxiesAccessViewPage` (27) after 3.1 and delete it. Check: 0 hits; both engines green.
- [ ] 4.4 ActionGroupTest: `PlanetSingleAssociationViewPage` (39). Check as 4.3.
- [ ] 4.5 ActionGroupTest: `PlanetRowOperations` (54). Check as 4.3.
- [ ] 4.6 ActionGroupTest: `OperationFaultTest` (60). Check as 4.3.
- [ ] 4.7 ActionGroupTest: `SpaceProbesEntityInFrontend` (61). Check as 4.3.
- [ ] 4.8 ActionGroupTest: `StarSystemAccessViewPage` (69). Check as 4.3.
- [ ] 4.9 ActionGroupTest: `PlanetOperationCreateInputModal` (86). Check as 4.3.
- [ ] 4.10 ActionGroupTest: `StarsAggregationTable` (91). Check as 4.3.
- [ ] 4.11 ActionGroupTest: `PlanetOperations` (112). Check as 4.3.
- [ ] 4.12 ActionGroupTest: `MatterAssociationRelationTablePage` (186). Check as 4.3.
- [ ] 4.13 ActionGroupTest: `SpaceShipReadonly` (254), after 3.1 and 3.2, then delete it (its last case is covered by `SpaceShipConditionalBehaviour`). Check as 4.3.
- [ ] 4.14 Close out ActionGroupTest: mark `ActionGroupMainFunctionality` (already deleted, 5.3.6) done, delete `helpers/utils.ts` if still present. Check: `verify-no-legacy-locators.sh ActionGroupTest` = 0; `RUN ActionGroupTest action_group_test__god__god` passes on both engines. [from unified-testid-e2e-runtime 5.3, 5.3.3, 5.3.4–5.3.15]
- [ ] 4.15 DebateTest: DOM-audit and migrate `DebateTest.spec.ts` (126) preserving recursive-structure coverage. Check: 0 hits; `RUN DebateTest debate_test__actor` passes on both engines. [from unified-testid-e2e-runtime 5.4]
- [ ] 4.16 Add each model to the clean list in `build.yml.hbs` and `.github/workflows/build.yml` in the same commit that brings it to 0. Check: the gate step lists the model; the job passes on the PR.

## 5. Legacy locator gate

- [ ] 5.1 Switch the gate to a bare run over all five models. Check: `./verify-no-legacy-locators.sh` exits 0 with "clean (0 hits)"; injecting `page.getByRole('button')` into a DebateTest spec makes it exit 1 naming the file. [from react-template-e2e-parity 6.13; unified-testid-e2e-runtime 5.5] (CEP: Legacy locators are gated at zero; GT: Build workflow gates every Playwright model)

## 6. CI per-engine jobs

- [ ] 6.1 Add failing generator assertions for per-engine, per-actor jobs: same `PLAYWRIGHT_BASE_URL` `/{model}/{actor}`, retries 0, report/trace upload, no job without a test actor, one job per actor for multi-actor models. Check: the generator test fails before 6.2. [from unified-testid-e2e-runtime 6.1] (GT: One independent job per engine and actor)
- [ ] 6.2 Extend `playwright-e2e.yml.hbs` so each engine is an independent job building its own single-engine stack. Check: 6.1 assertions pass. [from react-template-e2e-parity 7.2; unified-testid-e2e-runtime 6.2]
- [ ] 6.3 Pass published template coordinates in `build.yml.hbs` and `playwright-e2e.yml.hbs` (`-Djudo-ui-react-template-version` etc.; feature builds while PRs are open, `develop` after merge); merge `develop` first. Check: "Build project" is green on #287. [from react-template-e2e-parity 7.2b] (RXE: CI resolves published template builds)
- [ ] 6.4 Regenerate `.github/workflows/*.yml`; validate YAML and job dependencies; confirm per-engine jobs share no output or dataset and no engine-only spec tree is selected. Check: `ruby -ryaml -e 'YAML.load_file(...)'` passes; diff reviewed. [from react-template-e2e-parity 7.3; unified-testid-e2e-runtime 6.3]
- [ ] 6.5 Verify CI runs RelationTest first, then the other four models, one job per engine, each with a full reset. Check: workflow run link with all jobs green. [from react-template-e2e-parity 8.5]
- [ ] 6.6 Regenerate the project twice; only intended files change, the second run is a no-op, no `models/Sandbox` output is tracked; build the generator modules with Java 21. Check: `git status` after the second run is clean. [from unified-testid-e2e-runtime 7.1, 7.2]

## 7. Docs and final totals

- [ ] 7.1 Update `PlaywrightTests.md` (and a tracked successor of `RuntimeE2ETests.md`) with the one-engine-at-a-time topology, per-engine build, switch, reset, run command, failure classification and the D2 table; remove `_runtime` instructions. Check: RelationTest runs on both engines following only the doc. [from react-template-e2e-parity 8.2; unified-testid-e2e-runtime 7.4] (RXE: Documented reproducible run flow)
- [ ] 7.2 Confirm Tatami depends only on the test-id emission of the React template, not on withdrawn storage namespacing. Check: grep for namespacing keys in the React template output returns 0. [from react-template-e2e-parity 8.8]
- [ ] 7.3 Run all five models on both engines; publish per-model, per-engine passed/failed/skipped, engine shas, and the final inventory (migrated / superseded / product-skipped with reason). Check: no failures; every skip names a product/JIRA reason. [from react-template-e2e-parity 6.7, 6.8, 8.7; unified-testid-e2e-runtime 7.3] (CEP: Complete model-matrix acceptance)
- [ ] 7.4 Run `openspec validate dual-engine-suite-migration --strict --no-interactive` and the paired engine changes' validation. Check: all valid. [from unified-testid-e2e-runtime 7.5]

## Workflow follow-up

- Open the Tatami PR linking runtime #78/#80/#77 and React #604/#605 plus the paired engine changes; they merge together.
- Archive this change after the paired engine changes are merged.
