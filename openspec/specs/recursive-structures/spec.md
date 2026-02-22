# Feature: Recursive Structures

## Overview

Recursive structures are entities that reference themselves, creating tree-like hierarchies of arbitrary depth. In the JUDO UI, this manifests as entity view pages that contain collections of the same entity type, allowing users to navigate up and down the tree, create children at any level, and perform operations at each node.

## Behaviors

### Tree Navigation

- **Parent to child**: From a parent entity's view page, the user sees a collection table of child entities. Clicking a child navigates to its view page.
- **Child has children**: The child's view page also contains a collection table for its own children, enabling arbitrarily deep navigation.
- **Back navigation**: Each level has a Back button that returns to the parent's view page.
- **Breadcrumb-style traversal**: Users can navigate down multiple levels (parent → child → grandchild → ...) and back up.

### Creating Child Entities

- **Operation-based creation**: Children are created via an operation (e.g., `createArgument`) rather than a simple Create button. This allows the creation to include business logic (e.g., setting argument type as PRO or CON).
- **Input form**: The create operation opens a form with fields for the child entity (e.g., Title, Description, Type enum).
- **Immediate visibility**: After creation, the new child appears in the parent's collection table.

### Operations at Each Tree Node

- **Vote operations**: `voteUp` and `voteDown` operations increment counters on the current entity.
- **Counter tracking**: Each node has `voteUpCount` and `voteDownCount` fields that accumulate votes.
- **Independent counts**: Votes on a child don't affect the parent's counts.

### Tested Tree Structure: Debate → Arguments

```
Debate (DebateTO)
├── Argument 0 (PRO) ← voteUp x3, voteDown x1 → upCount=3, downCount=1
│   ├── Argument 2 ← voteUp x1, voteDown x3, voteUp x1 → upCount=2, downCount=3
│   │   ├── Argument 3
│   │   │   └── Argument 4 ← voteUp x5, voteDown x1 → upCount=5, downCount=1
│   │   │       ├── Argument 6 ← upCount=0, downCount=0
│   │   │       └── Argument 7
│   │   └── Argument 5
│   ├── Argument 8
│   └── Argument 9
└── (depth verified to at least 4 levels)
```

### Tree Lifecycle

1. **Create top-level entity**: Navigate to access list, create a Debate.
2. **Create child arguments**: From the Debate view, call `createArgument` to add Arguments.
3. **Navigate into child**: Click argument to view its details and its own children.
4. **Create nested children**: From the child's view, create more arguments (recursive depth).
5. **Perform operations**: Vote up/down at any level.
6. **Navigate back**: Return up the tree, verifying all children are still listed.
7. **Delete top-level**: Delete the Debate from the access list — cascades and removes all nested children.

### Entity Fields at Each Node

| Field | Type | Behavior |
|---|---|---|
| Title | String (required) | Set during creation, displayed as identifier |
| Description | String (required) | Set during creation |
| Type | Enum (PRO/CON) | Set during creation |
| voteUpCount | Integer | Incremented by `voteUp` operation |
| voteDownCount | Integer | Incremented by `voteDown` operation |

### Cascade Delete

- Deleting the top-level Debate entity removes it and ALL nested arguments at all depths.
- After deletion, the Debate no longer appears in the access list.
- This confirms that the composition relationship properly cascades deletions through the entire tree.

## Relation to Domain Model

- **ESM Self-Reference**: The entity (e.g., `Argument`) has a composition relation to itself (`arguments: Argument[0..*]`), creating the recursive structure.
- **Derived Aggregation**: The relation is typically a derived aggregation — the collection is computed from the entity's own child-relationship expression.
- **Transfer Object**: The transfer object maps the recursive entity, exposing the self-referencing collection and vote operations.
- **Operations**: `createArgument` is an instance operation on the parent that creates a new child. `voteUp`/`voteDown` are void instance operations that modify counter attributes.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| `DebateTest.spec.ts` | DebateTest | 1 | Full recursive lifecycle: create Debate, create Arguments at multiple levels (depth 4+), voteUp/voteDown with counter verification at 3 different nodes, navigate up and down the tree, verify child lists at each level, delete top-level entity with cascade |

## Gaps & Notes

- **Single test, comprehensive**: One test covers the entire recursive capability in a single long scenario traversing 4+ levels.
- **No update test**: Arguments are created and voted on but their Title/Description are never edited after creation.
- **No individual child delete**: The test only deletes the top-level entity (cascade delete). Deleting an individual mid-tree node is not tested.
- **No max depth test**: The test goes 4 levels deep but doesn't test platform limits on recursion depth.
- **PRO/CON type**: The argument type (PRO vs. CON) is set during creation but its behavioral impact (if any) is not tested beyond creation.
