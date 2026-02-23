# Feature: Inline Editing

## Overview

Inline editing allows users to create and modify entity data directly within table rows, without opening a separate dialog or navigating to a view page. This feature applies to aggregation table components and supports all primitive field types with validation.

## Behaviors

### Inline Create

- **Trigger**: Clicking the Create button on an aggregation table adds a new editable row at the top of the table.
- **Editable fields**: All writable primitive fields become editable inputs within the row.
- **Default values**: Backend-defined default values are pre-populated in the new row's fields.
- **Save**: Clicking the Save button on the row persists the new entity. The row transitions from edit mode to display mode.

### Supported Field Types in Inline Rows

| Field Type | Edit Mode Widget | Display Value Format |
|---|---|---|
| Boolean | Checkbox icon (`mdi mdi-check-circle` / `mdi mdi-close-circle`) | Same icon |
| Date | Date input (`YYYY-MM-DD`) | `MM/DD/YYYY` |
| Double | Number input | Formatted decimal |
| Email | Text input | Email string |
| Integer | Number input | Formatted integer |
| String | Text input | Text string |
| Timestamp | DateTime input (`YYYY-MM-DDTHH:MM`) | `MM/DD/YYYY, HH:MM:SS` |

### Default Values Verified

The following defaults are tested (from model configuration):
- Boolean: `true`
- Date: `2024-11-04`
- Double: `1.1`
- Email: `judo@esm.com`
- Integer: `1`
- String: `Hello`
- Timestamp: `2024-11-03T14:31`

### Inline Edit (Existing Rows)

- **Trigger**: Clicking the Edit button on an existing row switches it to edit mode.
- **All fields editable**: Same field types as inline create.
- **Save**: Clicking Save persists the changes. The row returns to display mode with updated values.
- **After Update**: Clicking the parent form's Update button commits the inline changes to the backend.

### Multi-Line Edit

- Multiple rows can be in edit mode simultaneously.
- Each row is saved independently.
- After saving both rows and clicking Update, the backend may re-sort the rows based on the updated values.

### Contexts: Form Page vs. View Page

Inline editing works in two contexts:

| Context | Description | Relation Types |
|---|---|---|
| **Form Page** | The create dialog of the parent entity | Aggregation Association, Aggregation Composition |
| **View Page** | The edit/detail page of the parent entity | Aggregation Association, Aggregation Composition |

Both contexts support the same inline create and edit behaviors with identical default value population and validation.

### Validation in Inline Edit

- **Required fields**: Clearing a required field and saving shows "Missing required attribute." error.
- **Pattern validation**: Invalid format (e.g., invalid email) shows "Value does not match the pattern requirements." error.
- **Multiple errors**: Multiple validation errors can appear simultaneously on the same row.
- **Fix and retry**: After correcting invalid values and saving again, the row persists successfully.

### Aggregation Association Limitation

- The backend does not support updating association attributes through the parent's payload. Inline edit for Aggregation Association rows may save successfully but post-save assertions for updated values are not verified (known limitation).

## Relation to Domain Model

- **Aggregation Composition**: Inline rows create composed entities owned by the parent. Full create + edit + save lifecycle.
- **Aggregation Association**: Inline rows create associated entities. Create works; editing associated attributes through inline edit has backend limitations.
- **Default values**: Defined in the ESM model on the entity or transfer object attributes. The backend returns these as a template when the inline create is triggered.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| `InlineEditTest.spec.ts` | RelationTest | 12 | Default values on Form Page (Agg/Assoc + Agg/Comp), default values on View Page (Agg/Assoc + Agg/Comp), validation on View Page (Agg/Assoc + Agg/Comp — required + pattern), change values + save on View Page (Agg/Comp), single-line edit, multi-line edit |

## Gaps & Notes

- **Skipped tests**: Tests 3 and 4 ("Modify and save inline on Form") are skipped due to JNG-5981 — Form page inline edit + undo is not yet working.
- **Aggregation Association edit**: Test 10 confirms that edit mode works for Agg/Assoc, but post-save assertions are commented out as the backend doesn't support updating these attributes through the parent payload.
- **No inline delete test**: Inline row deletion is not tested in this spec — deletion is covered in the `collection-relations` spec.
