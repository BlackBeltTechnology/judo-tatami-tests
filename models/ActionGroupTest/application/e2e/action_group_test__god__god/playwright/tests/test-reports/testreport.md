# DataTestIdValidation.spec.ts — Test Report

**Model:** ActionGroupTest  
**Actor:** God  
**Test file:** `models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright/tests/DataTestIdValidation.spec.ts`  
**Date:** 2026-04-02

---

## Bug #1 — DateTimePicker does not render `data-testid`

**Element:** `discovered` field (DateTimePicker)  
**Error:** `expect(locator).toBeVisible()` — element not found  

**Root cause:** The MUI DateTimePicker component receives `data-testid` as a prop on the React component, but MUI does not forward `data-testid` to any DOM element. The value only appears as an `id` attribute on a hidden `<input aria-hidden="true">` (via `slotProps.textField.id`). No DOM element has `data-testid` set to this value.

**Affected component:** The `TimestampTypeDateTimeInput` template/component in the code generator.

**Occurrences:**
- `form fields and actions have testids` (line 154) — `God/(esm/_28AhMBn_Ee2lYv3NngvLeA)/TimestampTypeDateTimeInput`
- `view page form fields have testids` (line 254) — `God/(esm/_conRABMcEe2_DOUDKkB20Q)/TimestampTypeDateTimeInput`

**Scope:** All `TimestampTypeDateTimeInput` fields across all generated forms (likely affects every model, not just ActionGroupTest).

---

## Bug #2 — `TabularReferenceFieldRelationDefinedLink` has duplicate `data-testid`

**Element:** `astronomer` field (Autocomplete link)  
**Error:** Strict mode violation — `getByTestId()` resolved to **3 elements**:
1. Outer `<div>` (MuiGrid wrapper)
2. `<div>` (MuiAutocomplete root)
3. `<div>` (MuiTextField root)

**Root cause:** The generated code sets the same `data-testid` on the Grid container, the Autocomplete component, and the TextField component. MUI forwards `data-testid` from each of these to their respective DOM elements, resulting in 3 DOM nodes with identical `data-testid`.

**Affected component:** The `TabularReferenceFieldRelationDefinedLink` template/component in the code generator.

**Occurrences:**
- `form fields and actions have testids` (line 155) — `God/(esm/_28BIQBn_Ee2lYv3NngvLeA)/TabularReferenceFieldRelationDefinedLink`
- `view page form fields have testids` (line 255) — `God/(esm/_conRARMcEe2_DOUDKkB20Q)/TabularReferenceFieldRelationDefinedLink`

**Scope:** All `TabularReferenceFieldRelationDefinedLink` fields across all generated forms.

---

## Bug #3 — `ButtonGroupVisualElement` does not render `data-testid`

**Element:** Action group container in Matter group  
**Error:** `expect(locator).toBeVisible()` — element not found  

**Root cause:** The ESM ID `_zk8ooFyrEeylCdga_wJIBQ` and the `ButtonGroupVisualElement` suffix do not appear anywhere in the generated frontend code. The action group container is rendered without a `data-testid` attribute.

**Affected component:** The `ButtonGroupVisualElement` template/component in the code generator.

**Occurrences:**
- `Matter group and action group have testids` (line 376) — `God/(esm/_zk8ooFyrEeylCdga_wJIBQ)/ButtonGroupVisualElement`

**Scope:** All `ButtonGroupVisualElement` containers across all generated forms.

---

## Bug #4 — Export buttons do not render `data-testid`

**Element:** Export toolbar buttons on tables  
**Error:** `expect(locator).toBeVisible()` — element not found  

**Root cause:** The export button ID patterns (`TransferObjectTableExportButton`, `TabularReferenceTableExportButton`) do not appear anywhere in the generated frontend code. The VisualElementIds declares these IDs but the frontend never renders the buttons with `data-testid`.

**Affected component:** Export button templates in the code generator.

**Occurrences:**
- `table container and toolbar testids are present` (line 64) — `God/(esm/_YT0hQE7rEeycO-gUAWxcVg)/TransferObjectTableExportButton` (Galaxy access table)
- `embedded Stars table has testids` (line 290) — `God/(esm/_8AxbAE7tEeycO-gUAWxcVg)/TabularReferenceTableExportButton` (Stars embedded table)

**Scope:** All export buttons across all generated tables — both `TransferObjectTableExportButton` on access tables and `TabularReferenceTableExportButton` on embedded tables.

---

## Bug #5 — `TableColumn` IDs do not render `data-testid`

**Element:** Table column headers  
**Error:** `expect(locator).toBeVisible()` — element not found  

**Root cause:** The `TableColumn/` ID pattern does not appear anywhere in the generated frontend code. Column headers are rendered without `data-testid` attributes. The VisualElementIds declares these IDs but the generated React DataGrid columns never receive them.

**Affected component:** Table column header rendering in the code generator.

**Occurrences:**
- `Galaxy table columns have testids` (line 72) — `God/(esm/_8AiKcE7tEeycO-gUAWxcVg)/TableColumn/(discriminator/God/(esm/_YT0hQE7rEeycO-gUAWxcVg)/TransferObjectTableTable)` (Galaxy access table, Name column — all 9 columns affected)
- `embedded Stars table has testids` (line 286) — `God/(esm/_8AzQME7tEeycO-gUAWxcVg)/TableColumn/(discriminator/God/(esm/_8AxbAE7tEeycO-gUAWxcVg)/TabularReferenceFieldRelationDefinedTable)` (Stars embedded table, Name column)

**Scope:** All `TableColumn` IDs across all generated tables (access tables and embedded tables).

---

## Bug #6 — Row action buttons do not render `data-testid`

**Element:** Row-level action buttons on tables  
**Error:** `expect(locator).toBeVisible()` — element not found  

**Root cause:** Row action button ID patterns (`TransferObjectTableRowViewButton`, `TransferObjectTableRowDeleteButton`, `OperationFormTableRowCallOperationButton`, `TabularReferenceTableRowViewButton`, `TabularReferenceTableRowDeleteButton`) do not appear anywhere in the generated frontend code. Row action buttons are either rendered without `data-testid` attributes or not rendered at all.

**Affected component:** Row action button templates in the code generator.

**Occurrences:**
- `Galaxy table row actions have testids` (line 128) — `God/(esm/_YT0hQE7rEeycO-gUAWxcVg)/TransferObjectTableRowViewButton` (Galaxy access table — view, delete, createDarkMatter, createIntergalacticDust, createInterstellarMedium all affected)
- `Stars table row actions have testids` (line 359) — `God/(esm/_8AxbAE7tEeycO-gUAWxcVg)/TabularReferenceTableRowViewButton` (Stars embedded table — view, remove, rowDelete all affected)

**Scope:** All row action buttons across all generated tables (access tables and embedded tables).

---

## Bug #7 — `TabularReferenceTableRefreshButton` not rendered on embedded tables

**Element:** Refresh toolbar button on embedded tables  
**Error:** `expect(locator).toBeVisible()` — element not found  

**Root cause:** The refresh button is conditionally added to the toolbar in the ETL (`tabularReferenceFieldTable.etl`, line 102) only if `relation.isRefreshSupported()` returns true. However, VisualElementIds declares the refresh button ID unconditionally for all embedded tables. The Stars embedded table toolbar renders Filter, Export, and Create buttons but **no Refresh button** — the button is completely absent from the DOM.

**Affected component:** The `TabularReferenceTableRefreshButton` in the code generator — either the ETL condition is too restrictive or the VisualElementIds generation should respect the same `isRefreshSupported()` guard.

**Occurrences:**
- `embedded Stars table has testids` (line 314) — `God/(esm/_8AxbAE7tEeycO-gUAWxcVg)/TabularReferenceTableRefreshButton` (Stars embedded table)

**Scope:** All embedded tables where `isRefreshSupported()` returns false — the VisualElementIds declares the ID but the button is never rendered.
