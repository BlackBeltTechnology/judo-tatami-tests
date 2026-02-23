# Feature: Single Relations

## Overview

Single relations represent a link from one entity to at most one other entity (cardinality 0..1 or 1..1). In the JUDO UI, they render as combobox/autocomplete widgets or labeled fields on view pages. The behavior varies significantly based on the **ownership model** (aggregation vs. association) and the **target ownership** (composition vs. association vs. aggregation).

## Behaviors

### Relation Type Matrix

The following combinations are tested and supported:

| Relation Type | Owner Side | Target Side | UI Widget | Available Actions |
|---|---|---|---|---|
| Single Aggregation Association | Aggregation | Association | Combobox | Navigate, Unset, Create, Open Selector, Delete Element |
| Single Aggregation Composition | Aggregation | Composition | Combobox/Input | Navigate, Delete Element, Create New |
| Single Association Association | Association | Association | Combobox | Navigate, Unset, Create, Open Selector, Delete |
| Single Association Composition | Association | Composition | Label/Input | Create, Navigate, Delete Element |
| Derived Aggregation Association | Derived | Association | Disabled Combobox | Read values, Navigate (implicit) |
| Derived Aggregation Composition | Derived | Composition | Label | Read values, Navigate |
| Derived Association Association | Derived | Association | Label | Read values |
| Derived Association Aggregation | Derived | Aggregation | Label | Navigate, Update child |
| Derived Composition Aggregation | Derived | Aggregation | Label | Navigate, Update child |

### Common Actions

#### Navigate
- Opens the related entity's view page.
- A navigate button (icon) is enabled when the relation has a value.
- Clicking it transitions to the target entity's detail view.
- A Back button on the target view returns to the parent.

#### Unset
- Disconnects the relation (sets to null).
- Available on association relations (not compositions).
- The combobox/field becomes empty after unset.
- The target entity is NOT deleted — it remains in the system.

#### Create New
- Opens a create dialog or inline form to create a new entity and set it as the relation target.
- For aggregation/association: the new entity is created independently and then linked.
- For aggregation/composition: the new entity is owned by the parent (composed).
- If a value already existed, the create action may overwrite it (replace the previous relation target).

#### Open Selector Dialog
- Opens a range picker dialog showing all valid target entities.
- User can filter the list to find the desired entity.
- Selecting an entity and confirming sets it as the relation target.
- Already-selected entities appear with disabled checkboxes (see `selector-dialogs` spec).
- **Not available on compositions** — composition ownership prevents arbitrary selection.

#### Delete Element
- Deletes the target entity from the backend.
- The relation becomes empty (null).
- Requires Yes/No confirmation dialog.

### Inline Single Association Table

Single association relations can also render as a single-row table component rather than a combobox. This variant supports:
- **Optional association**: Navigate, Unset, Create, Delete, Open Selector.
- **Required association**: Navigate, Create (overwrites existing), Open Selector. Submitting without a value returns HTTP 400.
- **Derived association**: Navigate only (read-only).

### Edit Through Navigation

- After navigating into a single relation's target entity, the user can edit its attributes and save.
- Changes are persisted on the target entity.
- On Back navigation, the parent view reflects the updated target (e.g., updated name in combobox).

### Composition Restrictions

- Single Aggregation Composition: No "Open selector dialog" menu item exists. The dropdown menu has fewer actions than association types.
- The composition owner controls the lifecycle — the target entity cannot be reassigned to another owner.

## Relation to Domain Model

- **ESM Relation**: Defined as a relation on the entity or transfer object with `upper: 1` cardinality.
- **Aggregation**: The parent entity holds a reference. The target entity's lifecycle is tied to the parent.
- **Association**: A loose reference. The target entity has an independent lifecycle.
- **Composition**: The parent fully owns the target. Deleting the parent cascades to the target.
- **Derived**: A computed relation (expression-based). Read-only in the UI.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| `ActionGroupMainFunctionality.spec.ts` | ActionGroupTest | 2 | Astronomer single aggregation/association: unset, create, attach, navigate, update, delete, overwrite create via selector |
| `AstronomerSingleAggregationViewPage.spec.ts` | ActionGroupTest | 2 | Edit primitive values on single aggregation view page, validation on empty required |
| `PlanetSingleAssociationViewPage.spec.ts` | ActionGroupTest | 2 | Single association/association table actions: create creature, set/unset planet via selector, navigate between views |
| `CrudActionsOnSingleRelationsTest.spec.ts` | CRUDActionsTest | 5 | Check values, derived aggregation/association (RedLid, RedLining), derived composition/aggregation (Lining), association/aggregation (Lid) with set/unset/delete/create/selector/update |
| `CrudActionsOnSingleAndManyRelationsTest.spec.ts` | RelationTest | 3 | SingleAggregationAssociation (unset, create, selector, update, delete), SingleAggregationComposition (navigate, edit, delete, create new), check values of all single relation widgets |
| `InlineAssociationTableTest.spec.ts` | RelationTest | 7 | Optional/required/derived single association table component: navigate, unset, create, delete, selector, create-overwrite, required validation (HTTP 400) |

## Gaps & Notes

- **Skipped tests**: `InlineAssociationTableTest.spec.ts` tests 4 and 6 (derived association/composition table components) are skipped due to JNG-5740.
- **Single required relation validation**: When a required single relation is not set and the parent form is submitted, the backend returns HTTP 400 — the form stays open (Create button remains visible).
- **Create-overwrite**: When creating a new entity via the selector dialog for a single relation that already has a value, the new entity replaces the old one.
