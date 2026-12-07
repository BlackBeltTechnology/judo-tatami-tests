# Tasks

## 1. Helper and config (spec: temporal-input-entry)

- [x] 1.1 Add `setTemporalValue(page, fieldId, display)` to `generator-template/src/main/resources/models/model/application/e2e/actor/playwright/helpers/FormHelper.ts.hbs` and to the 5 model copies. The method: click `field::<id>`, `ControlOrMeta+A`, type the digits of `display` or press `Backspace` when there are none, press `Tab`, wait `DEBOUNCED_INPUT_COMMIT_MS`. Verify that the copies are byte-identical (`md5`) and that `./verify-no-legacy-locators.sh` passes.
- [x] 1.2 Add `locale: 'en-US', timezoneId: 'UTC'` to `use` in both `playwright.config.ts` files and in `playwright.config.ts.hbs`. Verify with `npx playwright test --list` in one model.

## 2. Call sites (spec: temporal-input-entry)

- [x] 2.1 ActionGroupTest: switch `setValue` to `setTemporalValue` for the date and datetime fields in `helpers/GalaxyFlows.ts`, `GalaxiesAccessCreateModal.spec.ts`, `GalaxyAttributesAndSingleRelation.spec.ts`, `SpaceShipConditionalBehaviour.spec.ts` and `AstronomerSingleAggregationViewPage.spec.ts`, including the clear at :178. Verify that `npx tsc --noEmit` passes in that playwright dir and that a grep finds no `setValue` call on a date or datetime field id.
- [x] 2.2 OperationParametersTest: switch `helpers/GardenerFlows.ts:233` (`lastMowingDate`). Verify the same way.

## 3. Dual-engine verification

- [ ] 3.1 With runtime `sectioned-date-fields` (branch B packs, via `JUDO_RUNTIME_PACK_DIR`) and template `sectioned-date-fields` (`feature/react-followups`) built, run `./run-dual-engine-e2e.sh OperationParametersTest` with `--retries=0`. Verify that `GardenerOperations.spec.ts` passes on both `react` and `runtime`. Port 8181 must be free first. — superseded by dual-engine-suite-migration (4.1)
- [ ] 3.2 Run the ActionGroupTest specs listed in 2.1 the same way. Verify that each passes on both engines. Record any one-sided failure as contract drift in `react-template-e2e-parity` and fix it in the engine that owns it. — superseded by dual-engine-suite-migration (4.2)

## Workflow follow-up

- Open the Tatami PR, linking runtime PR B and the template `feature/react-followups` PR, and state that the three merge together.
- Archive after all three changes are merged.
