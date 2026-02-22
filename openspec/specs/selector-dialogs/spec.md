# Feature: Selector Dialogs

## Overview

Selector dialogs (range pickers) are modal dialogs that allow users to select entities from a list to set as relation targets. A key behavioral requirement is that **already-selected entities appear as disabled** in the selector, preventing double-selection. Additionally, **composition relations do not offer selector dialogs** at all, since composed entities cannot be arbitrarily reassigned.

## Behaviors

### Selector Dialog UX

- **Open**: Triggered by "Open selector dialog" menu item or "Add" button on a relation.
- **List display**: Shows all valid target entities in a table/grid format.
- **Filtering**: User can filter the list to find specific entities.
- **Checkboxes**: Each row has a checkbox for selection.
- **Confirm**: Selecting one or more entities and clicking confirm assigns them to the relation.
- **Cancel**: Closing the dialog without confirming leaves the relation unchanged.

### Already-Selected Items Disabled

When opening a selector dialog for a relation that already has assigned entities:

- **Assigned entities**: Their checkboxes are **disabled** — the user cannot select them again.
- **Unassigned entities**: Their checkboxes are **enabled** — available for selection.

This applies to both single relations (where the current target is disabled) and collection relations (where all current members are disabled).

### Single Relations

| Relation Type | Selector Behavior |
|---|---|
| Single Association Aggregation | Selector shows current target as disabled checkbox, other entities as enabled |
| Single Association Association (Inline, Optional) | Same — current selection disabled |
| Single Association Association (Inline, Required) | Same — current selection disabled |
| Single Aggregation Composition | **No "Open selector dialog" menu item** — not available |
| Single Composition Association | **No "Open selector dialog" menu item** — not available |

### Collection Relations

| Relation Type | Selector Behavior |
|---|---|
| Collection Association Association | All currently associated entities shown as disabled, unassociated as enabled |
| Collection Association Aggregation | All current members disabled, non-members enabled |
| Collection Association Association (Inline) | All current members disabled, non-members enabled |
| Collection Composition Association | **No "Add" button** — not available |
| Collection Composition Aggregation | **No "Add" button** — not available |

### Composition Restrictions

- **Single composition**: The dropdown menu does NOT contain the "Open selector dialog" text/icon.
- **Collection composition**: The table does NOT contain an "Add" button.
- This restriction applies to both Aggregation/Composition and Association/Composition relation types.
- Rationale: Composed entities are owned by their parent. They cannot be arbitrarily selected from a global range — they must be created within the parent's context.

## Relation to Domain Model

- **Range**: The selector shows entities from the relation's defined `range` — typically all instances of the target entity type, potentially filtered by a range expression.
- **Composition ownership**: ESM composition relations have `containment: true`, which means the target's lifecycle is bound to the owner. The UI enforces this by removing the selector option.
- **Association freedom**: ESM association relations have `containment: false`, allowing free selection from the range.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| `SelectedTargetTest.spec.ts` | RelationTest | 9 | Single Association Aggregation (current target disabled), Single Composition Aggregation (no selector menu item), Single Association Association Inline Optional (disabled), Single Association Association Inline Required (disabled), Single Composition Association (no selector menu item), Collection Association Association (all members disabled, non-members enabled), Collection Composition Association (no Add button), Collection Association Aggregation (members disabled), Collection Association Association Inline (members disabled), Collection Composition Aggregation (no Add button) |

## Gaps & Notes

- **Comprehensive single test file**: All 9 selector dialog scenarios are covered in one test file, providing a complete matrix of relation type vs. selector behavior.
- **Skipped derived tests**: Derived relation selector behavior is not tested (derived relations are read-only, so selectors are irrelevant).
- **No test for selector filter**: The SelectedTargetTest focuses on disabled state, not on filtering within the selector. Filtering is tested in other specs (operations-input, collection-relations).
- **Multi-select in collection selector**: The test checks disabled state for collection selectors but doesn't test selecting multiple new entities at once in the selector.
