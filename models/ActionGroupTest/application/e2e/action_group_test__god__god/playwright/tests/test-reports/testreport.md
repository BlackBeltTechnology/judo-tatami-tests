# DataTestIdValidation.spec.ts — Test Report

**Model:** ActionGroupTest  
**Actor:** God  
**Test file:** `models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright/tests/DataTestIdValidation.spec.ts`  
**Date:** 2026-04-07  
**Results:** 12 passed, 4 failed (16 total)

---

## Remaining Bugs (4 failing tests)

### Bug #1 — `TransferObjectTableExportButton` not rendered on access table

**Failing test:** `table container and toolbar testids are present` (line 52)  
**Error:** `expect(locator).toBeVisible()` — element not found  

**Root cause:** The Galaxy access table page does not provide an `exportAction` function. The toolbar button is defined in the `toolBarActions` array with `name: 'exportAction'`, but `LazyTable` only renders toolbar buttons when `actions[toolBarAction.name]` is truthy. Since the page doesn't wire up `exportAction`, the button is never rendered.

**Occurrences:**
- `God/(esm/_YT0hQE7rEeycO-gUAWxcVg)/TransferObjectTableExportButton` (Galaxy access table)

**Scope:** Access tables where `exportAction` is not provided by the page.

---

### Bug #2 — `TabularReferenceFieldRelationDefinedLink` has duplicate `data-testid`

**Failing test:** `form fields and actions have testids` (line 161), `view page form fields have testids` (line 273)  
**Error:** Strict mode violation — `getByTestId()` resolved to **3 elements**:
1. Outer `<div>` (MuiGrid wrapper)
2. `<div>` (MuiAutocomplete root)
3. `<div>` (MuiTextField root)

**Root cause:** The generated code sets the same `data-testid` on the Grid container, the Autocomplete component, and the TextField component. MUI forwards `data-testid` from each of these to their respective DOM elements, resulting in 3 DOM nodes with identical `data-testid`. This is a critical bug — `data-testid` must be unique per element.

**Occurrences:**
- `God/(esm/_28BIQBn_Ee2lYv3NngvLeA)/TabularReferenceFieldRelationDefinedLink` (Galaxy form — astronomer field)
- `God/(esm/_conRARMcEe2_DOUDKkB20Q)/TabularReferenceFieldRelationDefinedLink` (Galaxy view — astronomer field)

**Scope:** All `TabularReferenceFieldRelationDefinedLink` fields across all generated forms.

---

### Bug #3 — `TabularReferenceTableRefreshButton` not rendered on embedded tables

**Failing test:** `embedded Stars table has testids` (line 316)  
**Error:** `expect(locator).toBeVisible()` — element not found  

**Root cause:** The Stars embedded table page does not provide `starsRefreshAction`. The toolbar button is defined with `name: 'starsRefreshAction'`, but `LazyTable` only renders toolbar buttons when `actions[toolBarAction.name]` is truthy. Since the page doesn't wire up the action, the button is never rendered.

**Occurrences:**
- `God/(esm/_8AxbAE7tEeycO-gUAWxcVg)/TabularReferenceTableRefreshButton` (Stars embedded table)

**Scope:** Embedded relation tables where the refresh action is not provided by the parent page.

---

## Resolved Bugs (fixed in `judo-ui-react-template`)

The following bugs were fixed by template changes and their tests now pass:

1. **DateTimePicker `data-testid`** — Moved `data-testid` from top-level prop to `slotProps.textField.inputProps` so it reaches the DOM. Fixed in `datetimeinput.hbs`, `dateinput.hbs`, `timeinput.hbs`.

2. **ButtonGroup `data-testid`** — Added `data-testid` prop to `<DropdownButton>` in `buttongroup.hbs` and updated `DropdownButton.tsx.hbs` to accept and forward it.

3. **Table column header `data-testid`** — Added `renderHeader` function with `<span data-testid="...">` wrapper in `table/index.tsx.hbs`.

4. **Row View button excluded** — Removed `{{# unless button.actionDefinition.isOpenPageAction }}` guard in `table/index.tsx.hbs` so the View button is included in row actions.

## Test Adjustments

The following tests were adjusted to account for correct UI rendering behavior (not bugs):

- **Galaxy table columns** — Added horizontal scroll to reveal off-screen columns (MUI DataGrid column virtualization hides columns beyond the viewport).
- **Galaxy row actions** — Added horizontal scroll to reveal off-screen actions column, and open the row dropdown for non-CRUD actions hidden by `transferOperationsDisplayed=0`.
- **Stars row actions** — Same dropdown pattern for View button.
- **Matter action group** — Open the DropdownButton to verify menu item `data-testid` attributes.
