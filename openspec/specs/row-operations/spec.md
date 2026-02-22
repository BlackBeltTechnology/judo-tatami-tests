# Feature: Row Operations

## Overview

Row operations are operations that can be triggered from individual rows in a data grid table, via a row-level context menu (kebab/more icon). They bring the same operation capabilities (input, output, faults) to the table row context, allowing users to act on specific entities without first navigating to their view page.

## Behaviors

### Row Action Menu

- Each row in a table can have a context menu button (kebab icon / three dots / more icon).
- Clicking the menu button reveals the available row operations for that entity.
- Operations are listed as menu items with icons and labels.

### Row Operation with Mapped Output

- Selecting a row operation that returns output navigates the user to the output view page.
- The output page displays the result entity/DTO attributes.
- Back navigation returns to the table page.
- **Example**: `hateGod` row operation on a Creature row → displays "I hate you, God!" text.

### Row Operation with Mapped Input

- Selecting a row operation that requires input opens a selector dialog or input form.
- The user selects/fills input, then submits.
- The operation executes on the specific row's entity.
- **Example**: `talkToGod` row operation → opens message selector → select 'Message1' → submit.
- **Verification**: API call URL includes the correct operation path and returns non-400 status.

### Row Operation without Input/Output

- Selecting a void row operation executes it immediately on the row's entity.
- The row's data updates to reflect the operation's side effect.
- **Example**: `startWar`/`endWar` on planet rows toggle the `peaceful` boolean field.

### Same Operation on Two Different Tables

A single operation definition can be referenced as a row operation in two different relation tables on the same view page. This is a key reuse pattern:

- **Example**: A `Change Color` operation appears as a row operation in both the `RedFlowers` table and the `Flowers` table on a GardenInfo view.
- Executing the operation from either table correctly targets the clicked row's entity.
- After `Change Color` on a Tulip (changing colour from 'red' to 'green'), the Tulip is no longer in the `RedFlowers` table (which filters by colour=red) but remains in the `Flowers` table.
- A `Change Type` operation (mapped input) opens a selector to pick a different flower type, replacing the original. The row moves between tables based on the new type's colour attribute.

### Contexts: View Page vs. Table Page

Row operations work in two contexts:

| Context | Description | Behavior |
|---|---|---|
| **View Page** | Row operations on an inline table within a parent entity's view | Same input/output behavior as standalone operations |
| **Table Page** | Row operations on an access table or standalone relation table | Same input/output behavior |

Both contexts produce identical operation results — the row context menu functions identically regardless of whether the table is embedded or standalone.

## Relation to Domain Model

- **ESM Row Operation**: Operations defined on a transfer object can be marked as row operations, making them available in the row context menu rather than (or in addition to) the page-level action bar.
- **Operation reuse**: A single operation definition (e.g., `ChangeColor`) can be referenced by multiple table widgets on the same view, each targeting different relation collections.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| `PlanetRowOperations.spec.ts` | ActionGroupTest | 4 | Row op with mapped output in View Page (`hateGod`/`loveGod`), row op with mapped input in View Page (`talkToGod`), same two ops on standalone Table Page — identical assertions in both contexts |
| `FloristsRowOperations.spec.ts` | OperationParametersTest | 3 | Unmapped output, entity output, mapped output — all as row operations (mirror of FloristsOperations) |
| `GardenerRowOperations.spec.ts` | OperationParametersTest | 5 | Unmapped input, entity type input, mapped-to input (2 conditional dialog paths), mapped-to + entity output — all as row operations (mirror of GardenerOperations) |
| `FlowersRowOperations.spec.ts` | OperationParametersTest | 1 | Same operation (`Change Color`, `Change Type`) used as row operation on two different relation tables on the same view page. Verifies cross-table data movement after type/colour change |

## Gaps & Notes

- **Parity with page operations**: Row operations consistently mirror the behavior of their page-level counterparts. The FloristsRowOperations and GardenerRowOperations tests have identical assertions to their non-row counterparts.
- **Operation reuse across tables**: The FlowersRowOperations test is the only test that exercises the same operation on two different tables, verifying correct entity targeting.
- **No row operation grouping**: Row operations don't appear to support grouped menus (unlike page-level action groups like "Play God"). Each row operation is a flat menu item.
