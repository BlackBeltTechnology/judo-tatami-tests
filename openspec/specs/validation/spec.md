# Feature: Validation

## Overview

Validation in JUDO-generated applications ensures data integrity through multiple mechanisms: **required fields**, **RequiredBy** (conditional required), **EnabledBy** (conditional enabled), **uniqueness constraints**, **min/max numeric ranges**, **pattern matching**, and **default values**. Validation errors are displayed inline on forms and prevent submission until corrected.

## Behaviors

### Required Fields

- Attributes marked as required in the ESM model must have a value before the form can be submitted.
- Submitting a form with empty required fields shows "Missing required attribute." error message.
- Multiple missing required fields show multiple error messages (one per field).
- **Create modal**: Required validation on initial entity creation.
- **View page edit**: Clearing a required field and clicking Update triggers validation.
- **Inline create**: Required validation on inline table row creation.

### RequiredBy (Conditional Required)

- A field or relation becomes required only when a specific boolean attribute is checked.
- **Example**: The `Crew` relation on a SpaceShip becomes required when `Required Crew` checkbox is checked.
- When the controlling boolean is unchecked, the field/relation is optional.
- Submitting with RequiredBy active and the target field empty shows "Missing required attribute."
- Multiple RequiredBy constraints can trigger simultaneously (e.g., both Name and Crew required).

### EnabledBy (Conditional Enabled)

- A field or relation is disabled by default and becomes enabled only when a specific boolean attribute is checked.
- **Example**: The `Crew` field is disabled until `Allow Update Crew` is checked. The `Engine` relation is disabled until `Allow Update Engine` is checked.
- **Disabled state**: The field/input is rendered as disabled (cannot be interacted with). Navigation buttons on relations are also disabled.
- **Enabled state**: After checking the controlling boolean, the field becomes editable and relation action buttons become available.
- **Action button states**: When disabled, the relation dropdown menu has fewer items (only navigate). When enabled, it has more items (navigate, unset, etc.).
- **Save persistence**: The enabled/disabled state persists after saving. After Update with both checkboxes unchecked, navigation buttons are enabled (read) but action buttons remain disabled (no mutations).

### Uniqueness Constraints

- Attributes with uniqueness constraints reject duplicate values.
- Submitting a create form with a value that already exists shows "Identifier attribute is not unique." error.
- **Recovery**: The user can change the value to a unique one and resubmit successfully.
- Both the original and the corrected entities coexist after successful creation.

### Min/Max Numeric Range Validation

- Numeric fields can have minimum and/or maximum value constraints.
- **Below minimum**: Entering a value below the minimum shows "The value must be at least ({min})." inline.
- **Above maximum**: Entering a value above the maximum shows "The value cannot exceed ({max})." inline.
- **Inline display**: The error appears immediately on the field, not only on submit.
- **Submit blocked**: Attempting to submit with out-of-range values keeps the error visible and prevents the operation.
- **Both contexts**: Validation works on both create modals and view page edit mode.

#### Tested Range Constraints

| Field | Min | Max | Test Values |
|---|---|---|---|
| Diameter | 5 | 125.5 | Below: 1, Above: 1000 |
| Lenght | 5 | 125.5 | Below: 4.99, Above: 125.51 |
| Mass | 5 | 125.5 | Below: -2, Above: 25000 |

### Pattern Validation

- String fields can have regex pattern constraints (e.g., email format).
- Entering a value that doesn't match the pattern shows "Value does not match the pattern requirements." error.
- Tested in inline editing context (email field cleared triggers pattern validation on re-save).

### Default Values

- Attributes with default values defined in the ESM model are pre-populated when entities are created.
- **Create modal**: Default values appear in the form fields before the user types.
- **Inline create**: Default values appear in the new editable row.
- **Operation input**: Default values from the backend template appear in operation input forms.
- Tested defaults include String ('Creature'), Integer (auto-incremented ID), Boolean (true/false), Date, Double, Timestamp, Email.

### Nested Validation Isolation

- Validation errors in a nested create dialog (e.g., creating a Star while editing a Galaxy) do NOT propagate to the parent form.
- The parent form shows its own validation errors independently.
- **Example**: Creating a Star with missing required Name shows "Missing required attribute." on the Star dialog. After fixing and saving the Star, updating the Galaxy (with its own missing required fields) shows exactly 2 validation errors — not contaminated by the Star's previous error.

## Relation to Domain Model

- **Required**: The `required` attribute on an ESM field (`lower: 1`).
- **RequiredBy**: A conditional expression referencing a boolean attribute. When the boolean is true, the target becomes required.
- **EnabledBy**: A conditional expression referencing a boolean attribute. When the boolean is true, the target becomes editable.
- **Unique**: The `identifier` flag on an attribute, enforced by the database as a unique constraint.
- **Min/Max**: The `minValue` and `maxValue` attributes on numeric fields.
- **Pattern**: A regex pattern constraint on string fields.
- **Default**: The `default` expression on an attribute.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| `SpaceShipReadonly.spec.ts` | ActionGroupTest | 5 | RequiredBy on Form + View page, EnabledBy on Form + View page (field enable/disable, relation action buttons), read-only relations, min/max numeric validation on create + view page (3 fields, below-min + above-max for each) |
| `GalaxiesAccessCreateModal.spec.ts` | ActionGroupTest | 4 | Required field validation on create form, uniqueness constraint, default values on existing entity |
| `GodGalaxiesAccessViewPage.spec.ts` | ActionGroupTest | 3 (partial) | Required validation on view page edit, nested validation isolation |
| `InlineEditTest.spec.ts` | RelationTest | 4 (partial) | Required + pattern validation on inline create (both Agg/Comp and Agg/Assoc) |
| `StarsAggregationTable.spec.ts` | ActionGroupTest | 1 (partial) | Required validation on aggregation table create (Star missing Name) |
| `PlanetOperationCreateInputModal.spec.ts` | ActionGroupTest | 1 (partial) | Required validation on operation input form (Id field cleared) |
| `InlineAssociationTableTest.spec.ts` | RelationTest | 1 (partial) | Required single association validation (HTTP 400 on create without required relation) |

## Gaps & Notes

- **Skipped test**: `SpaceShipReadonly.spec.ts` test 4 ("table actions not available in edit mode") is skipped — would have tested that table actions are disabled while the form is dirty.
- **Date/Timestamp validation**: No explicit min/max tests for date or timestamp fields.
- **String length validation**: No tests for minimum/maximum string length constraints.
- **Boolean validation**: No explicit required validation for boolean fields (they always have a value — true or false).
- **Enum validation**: No tests for invalid enum values (the autocomplete widget prevents invalid selection).
