## 1. Investigate Navigation Paths

- [x] 1.1 Verify how to navigate to the Astronomer create form (`ViewAstronomerTransferObject_Form`) — confirmed reachable via Galaxy create form → `openSingleRelationElementCreate(page, page, 'Astronomer')`
- [x] 1.2 Verify how to navigate to the SpaceShip create form (`ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Form`) — reachable via `󰑣 Spaceships` sidebar access table → Create
- [x] 1.3 Verify how to navigate to the MagicWand operation input form — substituted with `ViewMatterForm` (EnumerationTypeCombo) via `/Matters/` regex access table; MagicWand is selector-only and harder to reach
- [x] 1.4 Verify how to navigate to the Message view (`ViewMessageView`) — reachable via `/Messages/` regex access table → click first row
- [x] 1.5 Verify how to open the GalaxyDocumentTransfer create form — reachable via `/Documents/` regex access table → Create
- [x] 1.6 Verify how to open the Creature create form (`ViewCreatureForm`) — reachable via `󱗃 Creatures` access table → Create; talkToGod row action opens Message table in selector mode

## 2. Primitive Field Types (`testid-primitive-field-types`)

- [x] 2.1 Add `test.describe('Primitive field type testids are present')` block to `DataTestIdValidation.spec.ts`
- [x] 2.2 Add test: navigate to Astronomer form and assert `born` (`DateTypeInput`) is locatable via its testid
- [x] 2.3 Add test: navigate to Astronomer form and assert `gender` (`EnumerationTypeToggleButtonbar`) is locatable via its testid (combined with 2.2 in one test)
- [x] 2.4 Add test: navigate to SpaceShip form and assert `launches` (`TimeTypeTypeTimeInput`) is locatable via its testid
- [x] 2.5 Add test: navigate to Matter form and assert `type` (`EnumerationTypeCombo`) is locatable via its testid (substituted for MagicWand — uses `ViewMatterForm.form.type`)
- [x] 2.6 Add test: navigate to Message view and assert `message` (`StringTypeFormatted`) is locatable via its testid

## 3. Binary Input Fields (`testid-binary-input`)

- [x] 3.1 Add `test.describe('BinaryTypeInput testids are present')` block to `DataTestIdValidation.spec.ts`
- [x] 3.2 Add test: navigate to GalaxyDocumentTransfer form and assert `jpgAndWord` container testid is visible
- [x] 3.3 Extend test to assert `jpgAndWord.upload` sub-action testid is visible (upload button renders unconditionally)
- [x] 3.4 Extend test to assert `jpgAndWord.download`, `jpgAndWord.view`, and `jpgAndWord.remove` testids are present in DOM (used `page.locator` with `toBeAttached()` as buttons are hidden before file upload)

## 4. Action Buttons (`testid-action-buttons`)

- [x] 4.1 Add `test.describe('Action button testids are present')` block to `DataTestIdValidation.spec.ts`
- [x] 4.2 Add test: navigate to Creature create form and assert both `actionButton` and `actionButton_2` (`ActionButtonVisualElement`) are locatable via their testids
- [x] 4.3 Add test: create a creature, trigger `talkToGod` from its table row dropdown → Message selector opens → assert `ViewMessageTable.actions.viewCreatureTableTalkToGodCallOperation.id` (`OperationFormMappedInputCallOperationSelectorCallOperationButton`) testid is visible

## 5. Association Table Actions (`testid-association-table-actions`)

- [x] 5.1 Add `test.describe('Association table action testids are present')` block to `DataTestIdValidation.spec.ts`
- [x] 5.2 Add test: navigate to GalaxyDocumentTransfer form and assert `storages.toolbarActions.add` (`TabularReferenceTableAddSelectorOpenButton`) is visible
- [ ] 5.3 Add test: in the same form, select a row in `storages` table and assert `storages.toolbarActions.bulkRemove` (`TabularReferenceTableBulkRemoveButton`) appears — DEFERRED: requires existing rows in storages table (needs pre-seeded PictureInfo records or a create+add flow)
- [ ] 5.4 Add test: assert `storages.rowActions.remove` (`TabularReferenceTableRowRemoveButton`) is visible on a `storages` row — DEFERRED: same reason as 5.3
- [x] 5.5 Add test: open the Message table in selector mode (via creature talkToGod) and assert `ViewMessageTable.actions.set` (`TransferObjectTableSetSelectorSetButton`) is visible
- [x] 5.6 Add test: assert `ViewMessageTable.actions.add` (`TransferObjectTableAddSelectorAddButton`) is visible in selector mode (combined with 5.5 in one test)
