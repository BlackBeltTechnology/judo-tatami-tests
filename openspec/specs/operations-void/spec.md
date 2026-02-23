# Feature: Void Operations (No Input / No Output)

## Overview

Void operations are the simplest operation type in JUDO — they take no user input and return no output. They execute a backend action and their effect is observed through changes in entity state (field values toggling, buttons enabling/disabling, entities appearing/disappearing).

## Behaviors

### Instance Operations (on a specific entity)

- **Button on view page**: The operation appears as a named button on the entity's view page.
- **Execution**: Clicking the button triggers the backend operation on the current entity instance.
- **Observable effect**: The operation's side effect is reflected in the UI — e.g., a boolean field changes, a button becomes enabled/disabled, an entity is created or destroyed.
- **No dialog**: No input form or output view is shown. The page refreshes with updated data.

### Static Operations (no entity context)

- **Menu button**: The operation appears as a button in the application sidebar or menu bar.
- **Execution**: Clicking the button triggers the backend operation without any entity context.
- **HTTP 204**: The backend responds with HTTP 204 No Content on success.
- **No navigation**: The user stays on the current page.

### Grouped Operations

- Operations can be grouped under a dropdown menu (e.g., "Play God" dropdown containing "Start War" and "End War").
- The dropdown button shows the group name with a dropdown icon.
- Clicking the dropdown reveals the contained operations.
- Individual operations within the group can be enabled/disabled independently based on entity state.

### State-Dependent Enable/Disable

- Operations can be conditionally enabled or disabled based on entity state.
- Example: "Start War" is disabled when war is already active; "End War" enables "Start War" when called.
- The button's `disabled` attribute reflects the current state.

### Destroy Operations with Confirmation

- Some void operations (e.g., `destroyLife`) trigger a Yes/No confirmation dialog before executing.
- Confirming ("Yes") executes the operation.
- The confirmation dialog is a standard pattern — see `confirmation-dialogs` spec for full details.

## Relation to Domain Model

- **ESM Operation**: Defined on a transfer object with no input parameter and no return type.
- **Instance vs. Static**: Instance operations are defined on mapped transfer objects (bound to an entity). Static operations are defined on the actor level or on unmapped transfer objects.
- **Action Group**: Operations can be grouped in the UI using action groups, rendering as dropdown menus.
- **Guard expression**: An optional boolean expression that controls whether the operation button is enabled.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| `PlanetOperations.spec.ts` | ActionGroupTest | 1 (partial) | `createLife`/`destroyLife` — void instance operations; `startWar`/`endWar` — void grouped operations under "Play God" dropdown; state-dependent enable/disable; `destroyLife` with Yes confirmation hides createCreature button and disables Play God dropdown |
| `MenuOperationsTest.spec.ts` | OperationParametersTest | 1 | `createRandomGardener` — static void operation from menu, HTTP 204 response verified (called twice) |

## Gaps & Notes

- **No dedicated test file**: Void operations are tested as part of broader operation test files, not in isolation.
- **Grouped operation UX**: The "Play God" dropdown pattern is tested only in ActionGroupTest. No other test models exercise grouped operations.
- **Static void idempotency**: The menu operation test calls `createRandomGardener` twice, verifying that repeated void calls are safe.
