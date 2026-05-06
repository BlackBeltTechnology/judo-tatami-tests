## Why

Data-testid validation tests exist for ActionGroupTest, CRUDActionsTest, RelationTest, and DebateTest. **OperationParametersTest is the only remaining model that has Playwright coverage but no dedicated `DataTestIdValidation.spec.ts`** — its 6 existing spec files use `getByTestId` only 2 times total. This model is specifically designed to exercise every operation-parameter combination (unmapped/mapped/entity I/O at page level and row level, conditional dialogs, entity-output flows), so closing the testid gap here validates generator behavior for the operation-dialog element shapes not fully covered elsewhere.

## What Changes

- Add `DataTestIdValidation.spec.ts` to `models/OperationParametersTest/application/e2e/operation_parameters_test__actor/playwright/tests/`
- Tests import generated `VisualElementIds` constants (51 exported page-type objects across ~17 transfer objects) and assert that every referenced `data-testid` is renderable via `getByTestId`
- Coverage targets the operation-parameter surface that gives this model its name:
  - **Florists operations / row operations** — Bouquet Plan (unmapped output `0..1`), Bouquet (entity output `0..1`), Decorate Garden (mapped output `0..1`)
  - **Gardeners operations / row operations** — Create Garden (unmapped input), Mown the Lawn (entity input), Grow Flowers (mapped input, conditional dialog true/false), Pick Some Flowers (mapped input + entity output)
  - **Operation input dialogs** — FlowerInput and any other unmapped/transient transfer inputs (form container, group, primitive fields, ok/cancel buttons)
  - **Entity CRUD surfaces consumed by operations** — Bouquet, Garden, Lawn, Flower, Gnome, Decoration, Equipment, and their *Info companions (tables, forms, views with testid-only selectors)
- Follow the directive: use `getByTestId` wherever possible; when a VisualElementIds constant has no rendered DOM element, remove that assertion and log it in `test-reports/testreport.md` under a **"Not Rendered"** section with the constant name and probable cause (matches the pattern already used in CRUDActionsTest and DebateTest reports)
- Maintain `test-reports/testreport.md` alongside tests (initial run results + 20-run stability table + discovered issues + not-rendered list + summary)
- Reuse existing helpers (`ApiHelper`, `TableHelper`, `utils.ts`, `faker`) without modification

## Capabilities

### New Capabilities
- `operationparameterstest-testid-validation`: Playwright E2E tests validating `data-testid` attribute rendering across OperationParametersTest entities and operation-input forms, with particular emphasis on operation action buttons (page-level and row-level), mapped/unmapped/entity I/O operation dialogs, and conditional operation dialogs

### Modified Capabilities

_(none)_

## Impact

- **New files:**
  - `models/OperationParametersTest/application/e2e/operation_parameters_test__actor/playwright/tests/DataTestIdValidation.spec.ts`
  - `models/OperationParametersTest/application/e2e/operation_parameters_test__actor/playwright/tests/test-reports/testreport.md`
- **Existing test helpers:** Read-only consumption of `ApiHelper`, `TableHelper`, `utils.ts`
- **VisualElementIds:** Read-only consumption of 51 generated exports across ~17 transfer object types (Bouquet, BouquetPlan, Decoration, Equipment, Florist*, Flower*, FlowerGarden, FlowerInput, Garden*, Gardener*, Gnome*, Lawn* + ActorDashboard)
- **CI:** Picked up automatically by existing Playwright config — no workflow changes
- **No generator changes required** — any "not rendered" gaps are documented, not fixed in this change (same scoping rule used by the four prior testid-validation changes)
- **No changes** to existing test files, generated code, or model definitions
