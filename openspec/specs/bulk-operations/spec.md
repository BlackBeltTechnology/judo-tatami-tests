# Feature: Bulk Operations

## Overview

Bulk operations allow users to select multiple rows in a table and execute an operation on all selected rows simultaneously. This is distinct from "Delete selected" (which is a table-level CRUD action) — bulk operations execute custom business logic across multiple entities at once.

## Behaviors

### Row Selection for Bulk Operations

- **Individual selection**: Each table row has a checkbox. Clicking it selects/deselects that row.
- **Select All**: A checkbox in the table header selects all visible rows on the current page.
- **Visual feedback**: Selected rows are visually highlighted.

### Executing a Bulk Operation

- **Operation button**: After selecting one or more rows, a bulk operation button becomes available in the table toolbar.
- **Execution**: Clicking the operation button executes the operation on ALL selected rows.
- **Per-row effect**: Each selected row is individually affected by the operation. The effect is visible in the row's cell values after execution.

### Tested Bulk Operations

#### `startWar` / `endWar` on Planets (Composition Aggregation Table)

- **Context**: A Stars Aggregation Composition table on a Galaxy view page, containing Planet rows.
- **Initial state**: All planets have `peaceful = undefined` (null).
- **`startWar` on single planet**: Select one planet → execute `startWar` → that planet's `peaceful` becomes `false`; other planets unchanged.
- **`startWar` on multiple planets**: Select additional planets → execute → all selected planets have `peaceful = false`.
- **`endWar` on all planets**: Select all → execute `endWar` → all planets have `peaceful = true`.

### State Tracking via Boolean Cells

The `peaceful` field transitions demonstrate three states:
1. `undefined` (null) — war has never been started
2. `false` — war is active (started but not ended)
3. `true` — war has ended (peace restored)

The bulk operation correctly updates only the selected rows, leaving unselected rows unchanged.

## Relation to Domain Model

- **ESM Bulk Operation**: An operation marked as a bulk operation in the ESM model. It appears in the table toolbar rather than on individual rows or the page action bar.
- **Target**: Each selected entity receives the operation call individually. The operation is executed per entity, not as a single batch call.
- **No input/output**: The tested bulk operations have no user input and no navigable output. The effect is visible through field changes.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| `StarBULKOperations.spec.ts` | ActionGroupTest | 1 | `startWar` on single planet (selective update), `startWar` on additional planet (cumulative), `endWar` on all (select-all + execute). Verifies boolean cell values per row after each operation: `peaceful` transitions through undefined → false → true |

## Gaps & Notes

- **Single test file**: Only one test covers bulk operations, and only with void (no I/O) operations.
- **No bulk operation with input**: There are no tests for bulk operations that require user input (e.g., a bulk "assign to category" with a category selector).
- **No bulk operation with output**: No tests for bulk operations that return results.
- **Page size interaction**: The test uses the default page size. No verification of bulk operations across multiple pages (e.g., what happens when "Select All" only selects the current page).
- **Partial selection**: The test verifies that unselected rows are not affected — this is a key correctness assertion.
