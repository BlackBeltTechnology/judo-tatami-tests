# Feature: Operation Faults

## Overview

Operation faults are structured error responses returned by operations when they fail. Instead of a generic error page, the JUDO UI displays a fault dialog showing the specific error type and its associated data fields. This provides meaningful error feedback to users.

## Behaviors

### Fault Dialog

- When an operation throws a fault, an error dialog appears with the title "An error occurred while processing your request."
- The dialog body contains a list of fault fields showing the error data as `fieldName: value` pairs.
- The dialog is dismissible — the user can close it and continue working.

### Fault Types

Multiple fault types can be defined per operation, each with different field structures:

| Fault Type | Fields | Example Values |
|---|---|---|
| `Bang` | `kickBack` | `'Hit it hard'` |
| `StackOverflowInBingBang` | `gameOfLifeMessage`, `godExists` | `'Test'`, `false` |
| `DivisionByZeroByThorHammer` | `kickBack` | `'Test'` |

### Instance Operations with Faults

- **`Bang`**: A void operation on an entity (e.g., Planet) that always throws a fault. No input required. Clicking the button immediately triggers the fault dialog.
- **`CreateChaosForInstance`**: An operation with a transient input (enum `Perform`). The selected enum value determines which fault type is thrown:
  - `StackOverflowInBingBang` → fault with `gameOfLifeMessage` and `godExists` fields.
  - `DivisionByZeroByThorHammer` → fault with `kickBack` field.
- **Required validation before fault**: If the input has a required field and it's not set, "Missing required attribute." is shown instead of executing the operation. The fault is only thrown after valid input is submitted.

### Static Operations with Faults

- **`CreateStaticChaos`**: A static operation (no entity context) with the same transient enum input as the instance variant.
- Same fault types and same behavior: required validation first, then fault dialog on valid input.
- Confirms that fault handling works identically for static and instance operations.

### Fault Dialog Content Format

```
┌─────────────────────────────────────────────────────┐
│ An error occurred while processing your request.     │
│                                                      │
│ • kickBack: Hit it hard                              │
│                                                      │
│ OR                                                   │
│                                                      │
│ • gameOfLifeMessage: Test                            │
│ • godExists: false                                   │
│                                                      │
│                                        [Close]       │
└─────────────────────────────────────────────────────┘
```

- Fault fields are rendered as list items (`<li>` elements) within the dialog.
- Field names and values are concatenated with `: ` separator.

## Relation to Domain Model

- **ESM Fault**: Defined as an `exception` type on the operation. Each fault type is a separate transfer object with its own fields.
- **Multiple faults per operation**: An operation can declare multiple fault types. The backend determines which fault to throw based on business logic.
- **Fault fields**: Each fault transfer object can have arbitrary attributes (String, Boolean, Numeric) that carry error context data.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| `OperationFaultTest.spec.ts` | ActionGroupTest | 1 | `Bang` fault dialog (kickBack='Hit it hard'). `CreateChaosForInstance` with missing required input (validation error). `CreateChaosForInstance` with StackOverflowInBingBang (gameOfLifeMessage + godExists). `CreateChaosForInstance` with DivisionByZeroByThorHammer (kickBack). `CreateStaticChaos` with same three scenarios (required validation, both fault types) |

## Gaps & Notes

- **Single test file**: All fault scenarios are covered in one comprehensive test with multiple fault paths.
- **No fault recovery testing**: Tests verify the fault dialog appears but don't test recovery actions (e.g., retry after fault, navigate elsewhere after fault).
- **No fault on row operations**: Faults are only tested on page-level and static operations, not on row operations.
- **Boolean fault field**: `godExists: false` demonstrates that fault fields support Boolean types rendered as strings.
