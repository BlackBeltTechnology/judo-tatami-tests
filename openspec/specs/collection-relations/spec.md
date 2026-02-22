# Feature: Collection Relations

## Overview

Collection relations represent links from one entity to multiple other entities (cardinality 0..* or 1..*). In the JUDO UI, they render as **data grid tables** embedded within view pages or as standalone table pages. The available CRUD actions depend on the ownership model (aggregation/association/composition).

## Behaviors

### Relation Type Matrix

| Relation Type | Owner Side | Target Side | Available Actions |
|---|---|---|---|
| Many Aggregation Composition | Aggregation | Composition | Create (inline), Delete row, Delete selected (bulk), Navigate + Update |
| Many Aggregation Association | Aggregation | Association | Add from range, Create, Delete selected, Remove, Re-add, Navigate + Update |
| Many Association Composition | Association | Composition | Create, Bulk delete, Navigate + Update |
| Many Association Association | Association | Association | Add from range, Create, Remove, Delete, Clear all, Navigate + Update |
| Many Association Association (Inline) | Association | Association (inline table) | Add, Create, Remove selected (bulk), Delete selected, Clear, Filter within, Remove filtered |
| Derived Association Aggregation | Derived | Aggregation | Read only (no mutation actions) |

### Common Actions

#### Create (Inline / Dialog)
- **Inline create**: A new empty row appears in the table. Fill values and save.
- **Dialog create**: A modal dialog opens with form fields. Fill and submit.
- After creation, the new entity appears as a row in the table.

#### Add from Range
- Opens a selector dialog showing all valid target entities not already in the collection.
- User can filter the selector list.
- Selecting one or more entities and confirming adds them to the collection.
- Already-associated entities appear as disabled in the selector.

#### Remove
- Disconnects the entity from the collection without deleting it.
- The entity remains in the system but is no longer linked.
- Available on association relations (not compositions — see Composition Restrictions).
- Can be performed on individual rows or in bulk ("Remove selected" + "Execute Operation(s)").

#### Delete
- Deletes the entity from the backend permanently.
- Can be performed on individual rows (via row context menu or row Delete button with Yes/No confirmation).
- Can be performed in bulk ("Delete selected" + "Execute Operation(s)").

#### Clear All
- Removes all entities from the collection at once.
- For associations: entities are unlinked but not deleted.
- Available as a "Clear" button on the table header.

#### Navigate + Update
- Click a row's navigate action to open the entity's view page.
- Edit attributes on the view page and save (Update).
- On Back navigation, the table reflects the updated values.

### Bulk Operations on Collections

- **Select individual**: Check the checkbox on specific rows.
- **Select all**: Check the header checkbox to select all visible rows.
- **Remove selected**: Unlinks all selected entities from the collection.
- **Delete selected**: Permanently deletes all selected entities. Requires "Execute Operation(s)" confirmation.

### Composition Restrictions

- **No Add button**: Composition relations do not offer an "Add" button because the parent owns the composed entities. Entities cannot be arbitrarily assigned from a range.
- **No Remove**: Composed entities cannot be removed (unlinked) — they can only be deleted (lifecycle tied to parent).
- **Delete cascades**: Deleting the parent may cascade to composed children.

### Re-add After Remove

- After removing an entity from an association collection, it can be re-added via the selector dialog.
- The selector shows the previously removed entity as available (enabled checkbox).

## Relation to Domain Model

- **ESM Relation**: Defined with `upper: -1` (unbounded) or a specific upper bound > 1.
- **Aggregation**: Parent entity holds a collection reference. Target lifecycle is coupled.
- **Association**: Loose reference collection. Target entities have independent lifecycles.
- **Composition**: Parent fully owns the collection. Targets cannot exist without the parent.
- **Derived**: A computed collection (expression-based). Read-only in the UI — no create, add, remove, or delete actions.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| `CrudActionsOnSingleAndManyRelationsTest.spec.ts` | RelationTest | 5 | Many Association/Association (full CRUD + clear + bulk delete + navigate + update), Many Aggregation/Composition (inline create, delete, bulk delete, navigate + update), Many Association/Composition (create, bulk delete, navigate + update), Many Association/Association Inline (add, create, bulk remove, bulk delete, filter-based remove, select-all remove, navigate + update) |
| `CrudActionsOnManyRelationsTest.spec.ts` | CRUDActionsTest | 9 | BoxManyRelations creation, derived BigThings (read + update), Composition/Association Things (CRUD), Composition/Aggregation Items (CRUD), Association/Aggregation RecycledItems (add, create, remove, delete, re-add, update), Association/Association RecycledThings (create, add, remove, delete, clear, update), Association/Association CreateSmallItems (add, create, delete, remove, clear, update) |
| `MatterAssociationRelationTablePage.spec.ts` | ActionGroupTest | 6 | Association/Association table: add, remove, re-add, clear, bulk delete, pagination, sorting, filtering |
| `ActionGroupMainFunctionality.spec.ts` | ActionGroupTest | 2 | Collection Aggregation Composition (Stars): create star + nested planet, Matter collection: bulk remove, bulk delete, filter |

## Gaps & Notes

- **Skipped test**: `CrudActionsOnSingleAndManyRelationsTest.spec.ts` test 2 (Many Aggregation/Association TransferC) is skipped due to JNG-5777.
- **Skipped test**: `CrudActionsOnManyRelationsTest.spec.ts` test 3 (derived SmallItems) is skipped due to JNG-5777.
- **Derived collection**: Derived Association Aggregation is tested as read-only (BigThings) with navigate + update capability, but no mutation actions.
- **Inline table variant**: The Many Association/Association Inline type supports richer operations including filter-based removal and select-all removal within the embedded table.
