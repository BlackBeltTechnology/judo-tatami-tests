# Feature: Access Pages

## Overview

Access pages are the primary navigation and entity management surfaces in a JUDO-generated application. They consist of three page types: **Access Table Pages** (list views), **Access View Pages** (detail/edit views), and **Create Modals** (entity creation dialogs). Together they form the CRUD lifecycle for top-level entities exposed through an actor's menu.

## Behaviors

### Access Table Page (List View)

- **Sidebar navigation**: Each actor access point appears as a button in the application sidebar. Clicking it navigates to the corresponding access table page.
- **Data loading**: On navigation, the table fetches and displays all entities of the access type. Each row represents one entity instance.
- **Column rendering**: Table columns correspond to the transfer object's exposed attributes. Supported column types:
  - **String**: Displayed as text in the cell.
  - **Numeric** (Integer, Double, Float, Long): Displayed as formatted numbers (locale-aware with thousand separators).
  - **Boolean**: Displayed as an icon — `mdi mdi-check-circle JUDO-mdi-icon true` for true, `mdi mdi-close-circle JUDO-mdi-icon false` for false.
  - **Enum**: Displayed as the enum member name string.
  - **Date**: Displayed in `MM/DD/YYYY` format.
  - **DateTime/Timestamp**: Displayed in `MM/DD/YYYY HH:MM:SS` or `MM/DD/YYYY, HH:MM:SS` format.
- **Row click navigation**: Clicking a row (gridcell) navigates to the entity's Access View Page.
- **Create button**: Opens the Create Modal for the entity type.
- **Delete selected**: After selecting rows via checkboxes, a "Delete selected" button becomes available. Clicking it prompts "Execute Operation(s)" confirmation, then deletes all selected entities.
- **Empty state**: When no entities match (or table is empty), the table shows 0 rows.

### Access View Page (Detail/Edit View)

- **Field display**: All primitive attributes from the transfer object are rendered as form fields:
  - String fields as text inputs.
  - Numeric fields as number inputs with formatted display.
  - Boolean fields as checkboxes (with `true`/`false` visual state).
  - Enum fields as autocomplete/combobox dropdowns.
  - Date fields as date pickers (`MM/DD/YYYY`).
  - DateTime fields as datetime pickers (`MM/DD/YYYY HH:MM:SS`).
- **Derived fields**: Attributes marked as derived are rendered as **disabled** inputs. They display computed values from the backend but cannot be edited.
- **Edit mode**: Fields are directly editable on the view page. Changes are staged locally until the user clicks "Update" to persist.
- **Update (save)**: Clicking the Update button submits all changed field values to the backend. After successful save, the page reflects the persisted values.
- **Relation sections**: Single and collection relations are displayed in their respective widgets (comboboxes, tables, tag components) — see relation-specific specs.
- **Back navigation**: A Back button returns to the previous page (typically the Access Table Page).

### Create Modal

- **Modal dialog**: Opens as an overlay dialog with form fields for the entity's writable attributes.
- **Field types**: Same field types as the View Page (String, Numeric, Boolean, Enum, Date, DateTime).
- **Default values**: Fields with backend-defined defaults are pre-populated when the modal opens.
- **Required field validation**: Submitting the form with empty required fields shows "Missing required attribute." error messages.
- **Uniqueness validation**: If an attribute has a uniqueness constraint, submitting a duplicate value shows "Identifier attribute is not unique." error. The user can fix the value and resubmit.
- **Successful creation**: After successful submit, the modal closes and the new entity appears in the Access Table Page.
- **Post-creation navigation**: The user can filter the table to find the new entity, then click to open its View Page and verify all attribute values were persisted correctly.

### Entity Deletion

- **From table**: Select one or more rows via checkboxes, click "Delete selected", confirm via "Execute Operation(s)". The rows disappear from the table.
- **From view page**: Some entities can be deleted from their view page via a Delete button with Yes/No confirmation.

## Relation to Domain Model

- **ESM Access**: Each actor has `access` declarations that define which transfer objects appear as menu items. An access with cardinality `0..*` renders as an Access Table Page. An access with `0..1` renders as a single View Page (dashboard style).
- **Transfer Object**: The transfer object mapped to the access determines which fields and relations appear on the page. Unmapped (transient) fields are writable; mapped fields reflect the underlying entity; derived fields are read-only.
- **Actor**: The actor defines the scope of accessible entities. Different actors see different accesses and may have different permissions.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| `GodGalaxiesAccessTablePage.spec.ts` | ActionGroupTest | 4 | Table data loading, all column types rendered, row values correct |
| `GodGalaxiesAccessViewPage.spec.ts` | ActionGroupTest | 7 | All primitive types on view page, edit+save, derived fields disabled, required validation on edit, nested validation isolation |
| `GalaxiesAccessCreateModal.spec.ts` | ActionGroupTest | 4 | Required validation, all field types in create form, uniqueness constraint, default values, create+verify+delete lifecycle |
| `ActionGroupMainFunctionality.spec.ts` | ActionGroupTest | 7 | Filter access table, check attributes on view, modify+update, relation management on view page |
| `SpaceProbesEntityInFrontend.spec.ts` | ActionGroupTest | 1 | Full CRUD on Space Probe access table (create, read, update, delete) |
| `StarSystemAccessViewPage.spec.ts` | ActionGroupTest | 1 | Composition table on access view page (create, delete individual, bulk delete) |

## Gaps & Notes

- **Skipped test**: `GodGalaxiesAccessViewPage.spec.ts` test 7 ("table actions not available in edit mode") is `test.skip` — intended to verify that composition table actions are disabled while the parent form has unsaved changes.
- **Default values test**: The default values test navigates to a pre-existing entity ('Adam') rather than creating one, verifying that seed data defaults (Rewarded=0, Punished=0, ID=1) are rendered correctly.
- **No explicit test** for the sidebar navigation UX itself (button rendering, active state, icon display). Navigation is implicitly tested as a precondition in all tests.
