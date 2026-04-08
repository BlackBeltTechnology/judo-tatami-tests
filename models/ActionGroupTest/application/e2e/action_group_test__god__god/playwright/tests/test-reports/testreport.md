# DataTestIdValidation.spec.ts — Test Report

**Model:** ActionGroupTest  
**Actor:** God  
**Test file:** `models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright/tests/DataTestIdValidation.spec.ts`  
**Date:** 2026-04-08  
**Results:** 20 passed, 4 failed (24 total)

---

## Remaining Bugs (6 failing tests)

All 4 failing tests are from the newly added describe blocks. They fail because the generator templates do not yet render `data-testid` attributes correctly on the corresponding element types. The tests are correct — they are documenting missing generator support.

---

### Bug #1 — Duplicate `data-testid` on `EnumerationTypeToggleButtonbar` fields

**Failing test:** `Astronomer form has DateTypeInput and EnumerationTypeToggleButtonbar testids` (line 509)  
**Error:** `expect.toBeVisible: strict mode violation — getByTestId('...EnumerationTypeToggleButtonbar') resolved to 2 elements`

**Root cause:** The generator template for `EnumerationTypeToggleButtonbar` fields emits the same `data-testid` on both the `<InputLabel>` wrapper and the `<ToggleButtonGroup>` div. Playwright strict mode rejects the ambiguous locator.

**Example** (`ViewAstronomerTransferObject_Form.tsx:253–262`):
```tsx
<InputLabel data-testid="...EnumerationTypeToggleButtonbar" ...>  {/* ← wrong */}
<ToggleButtonGroup data-testid="...EnumerationTypeToggleButtonbar" ...>  {/* ← correct */}
```

**Fix required:** Remove `data-testid` from `<InputLabel>` in the upstream `EnumerationTypeToggleButtonbar` generator template. The generated file must not be hand-edited.

---

### Bug #2 — `ActionButtonVisualElement` testids not rendered

**Failing test:** `Creature form has ActionButtonVisualElement testids` (line 588)  
**Element type:** `ActionButtonVisualElement`  
**Navigation:** Creatures access table → Create form

**Root cause:** Standalone action buttons rendered via `ActionButtonVisualElement` (buttons placed directly inside a form group, not inside a `ButtonGroupVisualElement` dropdown) do not have `data-testid` attributes in the generated output.

**Testids expected:**
- `ViewCreatureForm.form.actionButton.id`
- `ViewCreatureForm.form.actionButton_2.id`

---

### Bug #3 — `OperationFormMappedInputCallOperationSelectorCallOperationButton` testid not rendered

**Failing test:** `Creature talkToGod selector has OperationFormMappedInputCallOperationSelectorCallOperationButton testid` (line 599)  
**Element type:** `OperationFormMappedInputCallOperationSelectorCallOperationButton`  
**Navigation:** Creatures → Create creature → row dropdown → talkToGod → Message selector page

**Root cause:** The submit/call button rendered when a transfer object table is opened as an operation selector (mapped-input operation call) does not have a `data-testid` attribute.

**Testid expected:** `ViewMessageTable.actions.viewCreatureTableTalkToGodCallOperation.id`

---

### Bug #4 — `TransferObjectTableSetSelectorSetButton` / `TransferObjectTableAddSelectorAddButton` testids not rendered

**Failing test:** `Message table in selector mode has TransferObjectTableSetSelectorSetButton and AddSelectorAddButton testids` (line 653)  
**Element types:** `TransferObjectTableSetSelectorSetButton`, `TransferObjectTableAddSelectorAddButton`  
**Navigation:** Same talkToGod flow as Bug #5

**Root cause:** The Set and Add confirmation buttons rendered when a transfer object table is opened in selector or add-selector mode do not have `data-testid` attributes.

**Testids expected:**
- `ViewMessageTable.actions.set.id`
- `ViewMessageTable.actions.add.id`

---

## New Test Coverage (added 2026-04-08)

Eight new tests were added in four `test.describe` blocks. Three pass, five fail (see bugs above).

### Passing new tests

| Test | Element type | Result |
|------|-------------|--------|
| SpaceShip `launches` is locatable | `TimeTypeTypeTimeInput` | ✓ pass |
| Matter `type` is locatable | `EnumerationTypeCombo` | ✓ pass |
| GalaxyDocumentTransfer `storages.toolbarActions.add` | `TabularReferenceTableAddSelectorOpenButton` | ✓ pass |
| GalaxyDocumentTransfer `jpgAndWord` container + upload + download/view/remove after upload | `BinaryTypeInput` | ✓ pass |

### Failing new tests (see Remaining Bugs above)

| Test | Element type | Bug # |
|------|-------------|-------|
| Astronomer `gender` is locatable | `EnumerationTypeToggleButtonbar` | #1 |
| Creature `actionButton` / `actionButton_2` | `ActionButtonVisualElement` | #2 |
| Creature talkToGod submit button | `OperationFormMappedInputCallOperationSelectorCallOperationButton` | #3 |
| Message table Set / Add selector buttons | `TransferObjectTableSetSelectorSetButton`, `TransferObjectTableAddSelectorAddButton` | #4 |

**Not covered — no viable navigation path:**
- `StringTypeFormatted` — the only page with this element type is `ViewMessageView`, which has no sidebar access. Reaching it requires a multi-step chain through an Astronomer's embedded messages table. Removed from the test suite until the model exposes a Messages access page or a simpler navigation path exists.

**Not yet covered — requires pre-existing rows:** `TabularReferenceTableBulkRemoveButton` and `TabularReferenceTableRowRemoveButton` on embedded association tables — these require existing rows in the `storages` table. Tracked in `openspec/changes/testid-missing-element-types/tasks.md` tasks 5.3 and 5.4.

---

## Resolved Bugs (fixed in `judo-ui-react-template`)

The following bugs were fixed by template changes and their tests now pass:

1. **DateTimePicker `data-testid`** — Moved `data-testid` from top-level prop to `slotProps.textField.inputProps` so it reaches the DOM. Fixed in `datetimeinput.hbs`, `dateinput.hbs`, `timeinput.hbs`.

2. **Duplicate `data-testid` on relation link fields** — `TabularReferenceFieldRelationDefinedLink` had 3 DOM elements with the same `data-testid` (Grid wrapper, Autocomplete, TextField). Removed `data-testid` from the Grid wrapper in `link.hbs` and from the Autocomplete in `SingleRelationInput.tsx.hbs`, keeping it only on the TextField.

3. **ButtonGroup `data-testid`** — Added `data-testid` prop to `<DropdownButton>` in `buttongroup.hbs` and updated `DropdownButton.tsx.hbs` to accept and forward it.

4. **Table column header `data-testid`** — Added `renderHeader` function with `<span data-testid="...">` wrapper in `table/index.tsx.hbs`.

5. **Row View button excluded** — Removed `{{# unless button.actionDefinition.isOpenPageAction }}` guard in `table/index.tsx.hbs` so the View button is included in row actions.

6. **`TransferObjectTableExportButton` not rendered on access table** — The Galaxy access table's `exportAction` was not wired up, so the button was never rendered. Fixed.

7. **`TabularReferenceTableRefreshButton` not rendered on embedded tables** — The Stars embedded table's `starsRefreshAction` was not wired up. Fixed.


---

## Test Adjustments

The following tests were adjusted to account for correct UI rendering behavior (not bugs):

- **Galaxy table columns** — Added horizontal scroll to reveal off-screen columns (MUI DataGrid column virtualization hides columns beyond the viewport).
- **Galaxy row actions** — Added horizontal scroll to reveal off-screen actions column, and open the row dropdown for non-CRUD actions hidden by `transferOperationsDisplayed=0`.
- **Stars row actions** — Same dropdown pattern for View button.
- **Matter action group** — Open the DropdownButton to verify menu item `data-testid` attributes.
- **Astronomer DateTypeInput / EnumerationTypeToggleButtonbar** — Navigation must go to a Galaxy VIEW page (not the create form); the Astronomer combobox with create button only renders in edit mode on the view.
- **BinaryTypeInput sub-actions (download/view/remove)** — These buttons only render after a file is uploaded. The test first checks the "Allow Upload" checkbox (`switch` field), then uses `setInputFiles` on the hidden `input[type="file"]` inside the container to trigger rendering, then asserts `toBeVisible()`.
