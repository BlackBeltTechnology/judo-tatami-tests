# Feature: Operations with Input

## Overview

Operations with input accept user-provided data before executing. The input can be an **unmapped transfer object** (a transient form with fields), a **mapped transfer object** (selecting an existing entity from a range), a **mapped-to input** (selecting from a relation's range), or an **entity type input** (selecting a specific entity). Each input type produces a different UI pattern.

## Behaviors

### Unmapped Transfer Object Input (Transient Form)

- **UI pattern**: A modal dialog opens with form fields not backed by a persistent entity.
- **Default values**: Backend-supplied template defaults are pre-populated (e.g., Id and Name fields).
- **Field types**: All primitive types are supported (String, Numeric, Boolean, Enum, Date, DateTime).
- **Required validation**: Submitting with empty required fields shows "Missing required attribute." error.
- **Embedded relation tables**: The input form can contain embedded relation tables (e.g., "Signs" table within `createCreature` dialog).
  - Add from range: Select entities via a selector dialog.
  - Remove: Unlink individual items.
  - Remove selected (bulk): Select multiple and remove.
  - Select all + Remove: Remove all at once.
- **Submit**: Filling the form and clicking Submit executes the operation.

### Mapped Transfer Object Input (Entity Selector)

- **UI pattern**: A range selector dialog opens showing existing entities.
- **Required (1..1)**: The Submit button is disabled until an entity is selected.
- **Optional (0..1)**: The Submit button is enabled even without a selection — the operation can be called with no input.
- **Filter in selector**: The user can filter the range list to find specific entities.
- **Select and submit**: Clicking a row selects it, then Submit executes the operation with that entity as input.

### Mapped-To Input (Relation Range Selector)

- **UI pattern**: Same as mapped input — a range selector dialog — but the entities come from a specific relation's range rather than a general entity type.
- **Select and submit**: Same flow as mapped input.
- **Conditional confirmation**: Some mapped-to operations trigger a conditional confirmation dialog (see `confirmation-dialogs` spec) based on a boolean expression before executing.

### Entity Type Input

- **UI pattern**: A range selector dialog showing entities of a specific type.
- **Select and submit**: Choose an entity, submit. The operation uses that entity as its parameter.
- **Example**: `mownTheLawn` takes a Garden entity and navigates to a lawn view.

### Static Operations with Input

- **Menu-triggered**: Static operations called from the navigation menu can also accept input.
- **Unmapped input + mapped output**: Opens a transient form, fills fields, submits, navigates to the output entity view. The created entity appears in lists.
- **Mapped input + mapped output**: Opens an entity selector, selects an existing entity, navigates to a modified output view. The modified entity appears in lists with updated attributes.

## Relation to Domain Model

- **ESM Operation Parameter**: Defined as the operation's `input` parameter with a reference to a transfer object type.
- **Unmapped (transient)**: The input transfer object has no `entityType` mapping. It's a pure DTO for collecting user input.
- **Mapped**: The input transfer object maps to an entity type. The selector shows instances of that entity.
- **Cardinality**: `1..1` means required (must select/fill), `0..1` means optional (can submit empty).
- **Mapped-to**: The `mappedTo` attribute references a specific relation, narrowing the selector range.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| `PlanetOperationCreateInputModal.spec.ts` | ActionGroupTest | 4 | Unmapped input: default values from backend, required validation, embedded Signs table (add/remove/bulk), created entity appears after operation |
| `PlanetOperations.spec.ts` | ActionGroupTest | 2 (partial) | Mapped required input (1..1): `punishCreature`, `rewardCreature` — Submit disabled until selection, counter incremented after execution. Mapped optional input (0..1): `sendASign` — can submit without selection |
| `GardenerOperations.spec.ts` | OperationParametersTest | 4 | Unmapped input: `CreateGarden` — fill address/date/type, verify garden in list. Entity type input: `mownTheLawn` — select garden, view lawn. Mapped-to input: `GrowFlowers` — select garden, conditional confirmation (true/false paths), verify flower count |
| `GardenerRowOperations.spec.ts` | OperationParametersTest | 4 | Same 4 operations as GardenerOperations but accessed via row context menu |
| `MenuOperationsTest.spec.ts` | OperationParametersTest | 2 (partial) | Static unmapped input + mapped output: `Create static garden` — fill form, verify in list. Static mapped input + mapped output: `Create static gardener` — select entity, verify modified name in list |

## Gaps & Notes

- **No test for unmapped input with multiple embedded relations**: Only one embedded table (Signs) is tested in the transient input form.
- **Mapped-to vs. mapped input**: The distinction is subtle — mapped-to uses a relation's range, while mapped uses a type's full range. Both use the same selector UI.
- **Conditional confirmation on input**: The `GrowFlowers` operation tests both true and false paths for conditional confirmation. When the gardener name starts with 'J_', confirmation is shown; otherwise it's suppressed.
