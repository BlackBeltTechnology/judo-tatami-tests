# Feature: Operations with Output

## Overview

Operations with output return data after execution, navigating the user to a result view. The output can be an **unmapped transfer object** (transient DTO with computed data), a **mapped transfer object** (a DTO mapped to a persistent entity), or an **entity type** (a direct persistent entity). Each type determines what the user sees and whether the data persists.

## Behaviors

### Unmapped Transfer Object Output (0..1)

- **Navigation**: After the operation executes, the user is navigated to a transient view page.
- **View content**: The page displays computed fields and embedded relation grids from the output DTO.
- **Read-only**: The output is for display only — it's not a persistent entity.
- **Example**: `CreateBouquetPlan` returns a plan with grids of flowers (Rose, Dandelion, Calendula, Tulip) and a WrapperColour field ('silver').
- **Back navigation**: Clicking Back returns to the previous page.

### Entity Type Output (0..1)

- **Navigation**: After the operation executes, the user is navigated to the output entity's view page.
- **Persistent data**: The output is a real entity that can be further edited.
- **View content**: All entity fields and relations are displayed (checkboxes, text fields, relation tables, navigation buttons).
- **Back navigation**: Clicking Back returns to the previous page. The entity count in the list may have changed (e.g., 5 rows after creating a new entity).
- **Example**: `CreateBouquet` returns a Bouquet entity with Pretty=checked, Decoration='ribbon', RedFlowers table (1 row with 'red'), and an enabled Origin navigation button.

### Mapped Transfer Object Output (0..1)

- **Navigation**: After the operation executes, the user is navigated to a mapped DTO view.
- **Hybrid content**: Combines entity data with computed DTO fields. May include address fields, relation grids, and derived values.
- **Example**: `DecorateGarden` returns a view with Address='52 Silk Road, Rainbow City', Pretty=checked, Gnome='red', Type='japanese', Lawn='11 Silver Square, Orchid Town', and three grids with 3, 2, and 9 rows respectively.

### Output with Various Input Combinations

| Input Type | Output Type | Behavior |
|---|---|---|
| No input | Unmapped output | Execute → navigate to transient view |
| No input | Entity output | Execute → navigate to persistent entity view |
| No input | Mapped output | Execute → navigate to mapped DTO view |
| Mapped input | Mapped output | Select entity → navigate to output view with modified attributes |
| Unmapped input | Mapped output | Fill form → navigate to output entity view, entity visible in list |
| Mapped-to input | Entity output | Select entity → navigate to output entity view with relations |

### Static Operations with Output

- **Menu-triggered**: Static operations from the navigation menu can return output.
- **No input + mapped output**: Executes and navigates to a pre-populated entity view (e.g., flower with Type='Rose', Colour='white static op').
- **Unmapped input + mapped output**: Fills a form, submits, navigates to output view. The created entity appears in access table lists.
- **Mapped input + mapped output**: Selects an entity, executes, navigates to output with modified attributes (e.g., name with " Static Op" suffix).

### Instance Operation Output

- Operations on specific entity instances (e.g., creature operations on a Planet view):
  - `HateGod` returns a message: "I hate you, God!" displayed as visible text.
  - `LoveGod` returns a message: "I love you, God!" displayed as visible text.
  - `chooseTheMessiah` returns a Creature entity view with Name, ID, Rewarded=0, Punished=0.

## Relation to Domain Model

- **ESM Operation Return Type**: The operation's `output` parameter references a transfer object type.
- **Unmapped output**: The output transfer object has no `entityType` mapping. It's a computed DTO.
- **Mapped output**: The output transfer object maps to an entity type. The view shows entity data through the DTO lens.
- **Entity type output**: The output directly references an entity type, showing its full view.
- **Cardinality**: `0..1` means the operation may or may not return a result. The UI navigates only when a result is returned.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| `FloristsOperations.spec.ts` | OperationParametersTest | 3 | Unmapped output (BouquetPlan): grids with flower names, WrapperColour field. Entity output (Bouquet): checkbox, text fields, relation table, back navigation with row count. Mapped output (DecorateGarden): address, checkbox, multiple fields, three grids with specific row counts |
| `FloristsRowOperations.spec.ts` | OperationParametersTest | 3 | Same 3 operations as FloristsOperations but accessed via row context menu — identical assertions |
| `PlanetOperations.spec.ts` | ActionGroupTest | 2 (partial) | Mapped output: `chooseTheMessiah` returns creature view with Name, ID, Rewarded, Punished. Instance operations: `HateGod`/`LoveGod` return visible text messages |
| `GardenerOperations.spec.ts` | OperationParametersTest | 2 (partial) | Entity type output: `mownTheLawn` navigates to lawn view with "Freshly Mowed" checked. Mapped-to + entity output: `Pick Some Flowers` returns bouquet with 8 flowers and origin grid |
| `GardenerRowOperations.spec.ts` | OperationParametersTest | 2 (partial) | Same as GardenerOperations via row menu |
| `MenuOperationsTest.spec.ts` | OperationParametersTest | 3 (partial) | Static no-input + mapped output: flower view. Static unmapped input + mapped output: garden in list. Static mapped input + mapped output: gardener with modified name |

## Gaps & Notes

- **No test for null output (0..1 returning nothing)**: All tested operations always return a result. The `0..1` cardinality optionality (no result) is not explicitly tested.
- **Output page actions**: After navigating to an output view, further operations on that page (e.g., clicking relation tabs) are tested in some cases but not systematically.
- **Row operations mirror**: FloristsRowOperations and GardenerRowOperations duplicate the same assertions as their non-row counterparts, confirming that row context doesn't affect output behavior.
