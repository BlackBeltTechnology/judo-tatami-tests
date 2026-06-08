<!--
Per-task Definition of Done (applies to every 2.x / 3.x / 4.x / 5.x / 6.x task):

1. Pass 1 — replace every non-testid locator with `getByTestId(<id>)` whose
   `<id>` is sourced from `helpers/visualElementIds/VisualElementIds.ts`
   in the same actor, using the rules in design.md §D2.
2. Pass 2 — classify every remaining non-testid locator as either
   (a) one of the 4 permanent exempt categories (keycloak-login,
   mui-menu-option, content-assertion, mui-icon-caret), or
   (b) `missing-catalog-entry` finding, or
   (c) `ambiguous` (label maps to ≥2 catalogue entries).
3. Pass 3 — run only this spec:
       cd models/<M>/application/e2e/<actor>/playwright
       pnpm playwright test tests/<X>.spec.ts --retries=0
   Classify every failure of a converted `getByTestId(...)` call as
   `missing-dom-testid` or `duplicate-dom-testid`. Triage non-testid
   failures as either my mapping error (revert the specific
   replacement, re-run) or pre-existing flake (note in chat).
4. Update `/home/balazs/Asztal/prompts/reports/canonize-e2e-locators-to-testid.md`:
     - Increment per-model + total counters.
     - Add per-spec entry under "Per-model spec status" with end-state
       only (no intermediate failure noise).
     - Add any new findings to the Findings section (dedup against
       existing entries by catalogue-path + error class).
5. A spec is "done" when every test in it either passes OR fails for
   a `confirmed-bug` finding (operator-triaged). `open` findings
   block the spec only if the operator says so.
6. Do NOT commit. The operator commits when they're satisfied.
-->

## 1. Setup

- [x] 1.1 Create the initial progress report at `/home/balazs/Asztal/prompts/reports/canonize-e2e-locators-to-testid.md` with: empty Summary table listing all 5 in-scope models, Per-model spec status section listing all 31 specs as `pending`, and an empty Findings section.
- [x] 1.2 Snapshot the baseline non-testid locator counts per spec into the report's Summary (so progress deltas are meaningful). Use the counts already established in `design.md` Context section as the model-level baseline.

## 2. DebateTest (1 spec)

- [x] 2.1 Convert `models/DebateTest/application/e2e/debate_test__actor/playwright/tests/DebateTest.spec.ts` and verify per Definition of Done.

## 3. OperationParametersTest (6 specs)

- [x] 3.1 Convert `models/OperationParametersTest/application/e2e/operation_parameters_test__actor/playwright/tests/FloristsOperations.spec.ts`.
- [x] 3.2 Convert `.../FloristsRowOperations.spec.ts`.
- [x] 3.3 Convert `.../FlowersRowOperations.spec.ts`.
- [x] 3.4 Convert `.../GardenerOperations.spec.ts`.
- [x] 3.5 Convert `.../GardenerRowOperations.spec.ts`.
- [x] 3.6 Convert `.../MenuOperationsTest.spec.ts`.

## 4. CRUDActionsTest (2 specs)

- [x] 4.1 Convert `models/CRUDActionsTest/application/e2e/crudactions_test__actors__actor/playwright/tests/CrudActionsOnSingleRelationsTest.spec.ts`.
- [x] 4.2 Convert `.../CrudActionsOnManyRelationsTest.spec.ts`.

## 5. RelationTest (5 specs)

- [x] 5.1 Convert `models/RelationTest/application/e2e/relation_test__actor/playwright/tests/CrudActionsOnSingleAndManyRelationsTest.spec.ts`.
- [ ] 5.2 Convert `.../InlineAssociationTableTest.spec.ts`.
- [ ] 5.3 Convert `.../InlineEditTest.spec.ts`.
- [ ] 5.4 Convert `.../SelectedTargetTest.spec.ts`.
- [ ] 5.5 Convert `.../TagRepresantedRelationsTest.spec.ts`.

## 6. ActionGroupTest (17 specs)

- [ ] 6.1 Convert `models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright/tests/ActionGroupFloatingButton.spec.ts`.
- [ ] 6.2 Convert `.../ActionGroupMainFunctionality.spec.ts`.
- [ ] 6.3 Convert `.../AstronomerSingleAggregationViewPage.spec.ts`.
- [ ] 6.4 Convert `.../GalaxiesAccessCreateModal.spec.ts`.
- [ ] 6.5 Convert `.../GodGalaxiesAccessTablePage.spec.ts`.
- [ ] 6.6 Convert `.../GodGalaxiesAccessViewPage.spec.ts`.
- [ ] 6.7 Convert `.../MatterAssociationRelationTablePage.spec.ts`.
- [ ] 6.8 Convert `.../OperationFaultTest.spec.ts`.
- [ ] 6.9 Convert `.../PlanetOperationCreateInputModal.spec.ts`.
- [ ] 6.10 Convert `.../PlanetOperations.spec.ts`.
- [ ] 6.11 Convert `.../PlanetRowOperations.spec.ts`.
- [ ] 6.12 Convert `.../PlanetSingleAssociationViewPage.spec.ts`.
- [ ] 6.13 Convert `.../SpaceProbesEntityInFrontend.spec.ts`.
- [ ] 6.14 Convert `.../SpaceShipReadonly.spec.ts`.
- [ ] 6.15 Convert `.../StarBULKOperations.spec.ts`.
- [ ] 6.16 Convert `.../StarSystemAccessViewPage.spec.ts`.
- [ ] 6.17 Convert `.../StarsAggregationTable.spec.ts`.

## 7. Wrap-up

- [ ] 7.1 Final pass over the report: confirm every spec is `done`, every finding is triaged (no `open`), Summary totals reconcile with per-spec sums, and the Findings dedup is correct (single entry per catalogue-path + error class with all originating spec+line references listed).
- [ ] 7.2 Hand off the report to the operator for archival decision. Suggest follow-up change(s) for any `confirmed-bug` clusters that warrant their own platform fix (e.g. "add catalogue entries for confirm dialogs", "deduplicate row-action testids in DataGrid"). Do NOT open those changes here — separate scope.
