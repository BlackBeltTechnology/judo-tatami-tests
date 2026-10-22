# Proposal

## Why

Specs fill date and datetime fields with `FormHelper.setValue`, which calls `fill()` on `field::<id>::input`. That only works while an engine renders a single plain input. MUI X v9 removed that structure, so the runtime renders a sectioned field. The React template drops it too, to stay identical (`judo-frontend-runtime` and `judo-ui-react-template` change `sectioned-date-fields`). On the sectioned field the `::input` element is a hidden value input. A probe on MUI X 8.23 and 9.11 (2026-10-19) showed that `fill()` on it leaves the value empty, while a click on `field::<id>`, select-all and typing the digits works the same on both versions.

## What Changes

- New `FormHelper.setTemporalValue(page, fieldId, display)` enters a date, datetime or time value from the keyboard through `field::<id>`, using only test ids. An empty `display` clears the field.
- The date and datetime call sites switch from `setValue` to `setTemporalValue`. The display strings and the `toHaveValue` assertions on `::input` stay unchanged.
- The Playwright configs (and their generator template) pin `locale: 'en-US'` and `timezoneId: 'UTC'`, so section order and calendar days cannot drift with the runner machine.
- Not in scope: the legacy specs that use `getByPlaceholder` or the undefined `fillPrimitiveField` (`SpaceProbesEntityInFrontend`, `SpaceShipReadonly`, `GardenerRowOperations`, `GodGalaxiesAccessViewPage`, the `Planet*`/`Matter*` set). They are not runnable today and are migrated when they are revived.

## Capabilities

### New Capabilities

- `temporal-input-entry`: how specs enter, clear and assert date, datetime and time values on both engines.

### Modified Capabilities

<!-- None. The in-flight changes react-template-e2e-parity (cross-engine-parity) and unified-testid-e2e-runtime (unified-testid-selectors) already require one spec tree and canonical selectors; this change applies them to temporal fields without changing their requirements. -->

## Impact

- `helpers/FormHelper.ts` (5 model copies) and `generator-template/.../helpers/FormHelper.ts.hbs`.
- `playwright.config.ts` (RelationTest, OperationParametersTest) and `generator-template/.../playwright.config.ts.hbs`.
- Call sites:
  - `ActionGroupTest`: `helpers/GalaxyFlows.ts:49`, `GalaxiesAccessCreateModal.spec.ts:69`, `GalaxyAttributesAndSingleRelation.spec.ts:93,210,344`, `SpaceShipConditionalBehaviour.spec.ts:55`, `AstronomerSingleAggregationViewPage.spec.ts:117,165,178`.
  - `OperationParametersTest`: `helpers/GardenerFlows.ts:233`.
- Counterparts: runtime and template `sectioned-date-fields`. All three land together, and specs that fill a date pass on an engine only once that engine's change is in.
- Test coverage: no spec is added or removed. The affected specs (GardenerOperations, GalaxiesAccessCreateModal, GalaxyAttributesAndSingleRelation, AstronomerSingleAggregationViewPage, SpaceShipConditionalBehaviour) keep their assertions and run on both engines. `verify-no-legacy-locators.sh` must stay green.
