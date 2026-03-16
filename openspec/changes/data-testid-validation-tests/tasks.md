## 1. File Setup

- [ ] 1.1 Create `DataTestIdValidation.spec.ts` with imports (`ViewGalaxyForm`, `ViewGalaxyTable`, `ViewGalaxyView` from `VisualElementIds`, helpers from `utils.ts`, `ApiHelper`, `TableHelper`) and shared `prepareGalaxy` helper function

## 2. Galaxy Table Page Tests

- [ ] 2.1 Test: table container and toolbar testids are present — navigate to Galaxies, assert `ViewGalaxyTable._id`, `table._id`, `table.table._id`, and `toolbarActions.{filter, refresh, export, create, bulkDelete}.id` are visible
- [ ] 2.2 Test: filter dialog testids work — open filter via `toolbarActions.filter.id`, assert `filters.nameFilterFilter.dialogTitle`, `.actionApply`, `.actionClearAll` are locatable

## 3. Galaxy Form Page Tests

- [ ] 3.1 Test: form fields and actions have testids — open create form, assert `ViewGalaxyForm._id`, all 8 field testids (`form.{name, real, constellation, magnitude, nakedEye, originOfName, discovered, astronomer}.id`), and `actions.{back, create}.id`
- [ ] 3.2 Test: create Galaxy using testid selectors — fill fields via `getByTestId(form.name.id).locator('input')`, submit via `actions.create.id`, verify galaxy appears in table

## 4. Galaxy View Page Tests

- [ ] 4.1 Test: view page containers and groups have testids — create galaxy, navigate to view, assert `ViewGalaxyView._id`, `view._id`, `view.group._id`, `view.group.group._id` (Stars), `view.group.group_2._id` (About), `view.group.discoverer._id`, `view.group.group_3._id` (Matter)
- [ ] 4.2 Test: view page form fields have testids — assert About fields (`group_2.group.{name, real}.id`, `group_2.{constellation, magnitude, nakedEye, originOfName}.id`) and Discoverer fields (`discoverer.{discovered, astronomer}.id`)
- [ ] 4.3 Test: view page actions have testids — assert `actions.{back, refresh, delete, update}.id`
- [ ] 4.4 Test: embedded Stars table has testids — assert `view.group.group.stars._id` and `stars.toolbarActions.{filter, refresh, create, bulkDelete}.id`
- [ ] 4.5 Test: Matter group and action group have testids — assert `group_3.{matter, darkMatter, intergalacticDust, interstellarMedium}.id` and `group_3.actionGroup._id` with operations `{createDarkMatter, createIntergalacticDust, createInterstellarMedium}.id`
- [ ] 4.6 Test: edit Galaxy using testid selectors — change name via `getByTestId(group_2.group.name.id)`, save via `getByTestId(actions.update.id)`, verify value persisted

## 5. Verification

- [ ] 5.1 Run TypeScript compilation check (`npx tsc --noEmit`) to verify all VisualElementIds paths are valid
