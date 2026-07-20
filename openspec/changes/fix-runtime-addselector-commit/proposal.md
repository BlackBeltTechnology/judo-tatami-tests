## Why

`unified-testid-e2e-runtime` task 4.5 (migrate `CrudActionsOnSingleAndManyRelationsTest.spec.ts`)
is blocked by a **runtime behavior defect**, not a selector-contract gap. The canonical
migration was proven correct step-by-step against the deployed RelationTest runtime actor:
navigation, create, debounced field flush, relation `Add`-selector open, the new canonical
filter panel (`table::<id>::filter-panel::value`), API-resolved transfer identity, and
`TableHelper.selectRow` all resolve and behave correctly.

The flow halts at the **collection-relation AddSelector commit step**. In the deployed
frontend-runtime build, opening a many-relation `Add` selector, filtering, selecting a row
(canonical `__check__` checkbox — `aria-selected="true"` confirmed), and clicking the
selector's **Add** button does **not** commit: no API request fires and the selector dialog stays
open. The same failure reproduces with reference-style native-checkbox selection, so it is
independent of the `data-testid` migration.

Root cause (reproduced live): selection does reach `useAddActionHandler` as a non-empty
`selectedEntities` array. The owner is an unsaved eager create-form draft, however, so it has no
persisted transfer identifier. `useAddActionHandler` rejects it with
`"Missing owner transfer identifier for add"` before any mutation. `OpenAddSelector` and
`OpenSetSelector` also drop `isEager`, `parentTransferId`, and `relationName`, preventing the
handlers from updating the draft owner in `DataStore`. The pre-existing selection-store wiring is
correct and requires no change.

The JNG-6391 reference `prepareOwner` uses the identical Add→(no Back)→continue sequence and is
**not** skipped for the non-`Test Many Association/Association` cases, which means the reference
runtime build committed the selection on `Add`. The current build does not. This is a runtime
regression/behavior difference that must be fixed in `judo-frontend-runtime` before the
prepareOwner-dependent RelationTest scenarios can pass.

## What Changes

- **MODIFIED** `runtime-e2e-execution` capability: add a requirement that the deployed
  frontend-runtime actor commits a collection-relation AddSelector selection when the selector's
  `Add` action is invoked — the selected transfers reach the add handler, `addToRelation` is
  called, and the selector dialog closes and returns to the owning form with the relation updated.
- **Runtime fix (`judo-frontend-runtime`)**: preserve eager relation metadata through
  `OpenAddSelector`/`OpenSetSelector`; for an unsaved eager owner, update its relation in
  `DataStore` and close the selector. Keep existing REST mutations for persisted owners. Add unit
  coverage for Add/Set eager commit and close paths.
- **Acceptance (`judo-tatami-tests`)**: unblock `unified-testid-e2e-runtime` task 4.5 — with the
  runtime fix deployed, the migrated `prepareOwner` collection-relation Add/Set steps commit and
  the prepareOwner-dependent RelationTest scenarios run against the runtime with retries disabled.

## Capabilities

### Modified Capabilities
- `runtime-e2e-execution`: adds the collection-relation AddSelector/SetSelector commit guarantee
  that the runtime acceptance run depends on.

## Impact

- **Runtime code (primary fix):**
  - `judo-frontend-runtime/packages/actions/src/handlers/selector/selector-handlers.ts` — forward
    eager owner metadata into Add/Set selector dialogs.
  - `judo-frontend-runtime/packages/actions/src/handlers/relation/relation-handlers.ts` — update
    eager draft relations locally before persisted-owner identifier validation.
  - Co-located unit/component tests for the selection→`addToRelation`→`closeDialog` path.
- **Homogeneous local pin:** the fix ships in the local `@judo/*@0.33.0` pack set already used
  for the runtime acceptance run; re-pack + redeploy the RelationTest runtime actor.
- **Tatami acceptance:** `unified-testid-e2e-runtime` task 4.5 (and the prepareOwner-dependent
  4.6/4.7 scenarios) proceed once the fixed runtime actor is deployed. No Tatami selector-contract
  changes are required by this fix — the migration is already canonical.
- **Revises a prior assumption:** `unified-testid-e2e-runtime` stated "No `judo-frontend-runtime`
  code changes — it is the finished base." This change scopes the one runtime defect that
  assumption missed; it does not reopen the runtime contract, only the AddSelector commit path.
- **Out of scope:** the JNG-5777 skip, the React template, the AddSelector-**Create**
  (create-from-selector) flow deferred by the runtime Wave 1+2 note, and any `data-testid`
  grammar changes.
