# Eager relation views must re-read persisted data

## Why

In the deployed frontend-runtime actor, opening a relation view (for example a Star from a Galaxy's
`stars` table) issues **no request at all** and renders whatever the parent aggregate happens to
hold. That local copy is only complete immediately after a create/update round-trip. The parent's
own refresh mask is built from what the *parent page* renders — for the Galaxy view that is
`{...,stars{name},...}` — so after any refresh the store holds a star with only its `name`, and the
star's **persisted planets render as an empty table**. Real, saved data is displayed as absent, with
no refresh control on the dialog to recover from it.

The cause is an explicit decision in `useRefreshActionHandler` (`crud-handlers.ts:428`):

> *"Eager mode: seed the data store from the parent transfer's relation array. No REST call — the
> authoritative data lives locally in the parent and was placed there by CreateActionHandler /
> UpdateActionHandler."*

That assumption is correct for a **staged, unsaved** child, and wrong for a **persisted** one, whose
authoritative state lives on the server and can change behind the client's back. The React template —
the reference implementation — re-reads on mount, keyed by identity:

```js
useEffect(() => {
  (async () => { await actions.refreshAction!(getPageQueryCustomizer()); })();
}, [signedIdentifier]);
```

This was found while migrating `StarBULKOperations` to canonical test ids: after fixing a separate
defect so bulk operations actually dispatch (`unified-testid-e2e-runtime`, task 5.3a.13), `startWar`
now reaches the backend and answers `204`, yet the flag it sets can never become visible. The e2e
migration of that spec is blocked on this, and it is a user-visible data-correctness bug in its own
right — the e2e spec is the symptom, not the reason.

## What Changes

- A relation view opened for a **persisted** transfer re-reads that transfer from the server on
  mount, using its own view mask, instead of seeding from the parent's relation array.
- A relation view opened for an **unsaved / staged** transfer keeps today's behaviour exactly: no
  REST call, seed from the parent, so in-progress composition work is never destroyed by a fetch.
- The result of a modeled **bulk operation** on a relation collection becomes observable without
  closing and re-opening anything.
- No change to masks, to the parent page's query, or to how eager creates stage locally. This
  change does **not** widen the parent's mask to cover child views: the parent asking only for what
  it renders is correct, and deepening it would grow every list payload.

## Capabilities

### New Capabilities

*None.*

### Modified Capabilities

- `collection-relations`: a relation view rendered for a persisted row must show the collection's
  persisted server state, not a possibly shallow copy inherited from the parent page's mask.
- `bulk-operations`: the effect of a bulk operation invoked on a relation table must become visible
  in that table.

## Impact

#### Code

- `judo-frontend-runtime`: `packages/actions/src/handlers/crud/crud-handlers.ts` — the eager branch
  of `useRefreshActionHandler` gains a persisted-vs-staged distinction.
- Possibly `packages/components/src/containers/ViewContainerRenderer.tsx` — it already dispatches the
  modeled `onInit` refresh with the view mask; both containers involved do declare `onInit`, so no
  model or generator change is expected.

#### Not affected

- No UI-model, generator-template or `test-models.yaml` change. Both page containers already declare
  `onInit` → `TransferObjectViewRefreshActionDefinition`; the model is not at fault.
- The React template is not touched — it already implements the target behaviour.

#### Test coverage

- New unit tests in `crud-handlers` covering both branches: a persisted eager row re-reads over
  REST; a staged eager row still seeds locally and issues no request. The staged case is the
  regression guard for eager creates (`5.3a.10`) and must be written so it fails if the fetch is
  applied unconditionally.
- `PlanetBulkOperations.spec.ts` (already written, currently blocked) becomes the end-to-end proof:
  `startWar`/`endWar` over a selection, asserted through the shared `boolean-null|true|false` cell
  markers on both frontends.
- Regression risk concentrates on flows that deliberately rely on local staging — nested
  composition creates (`StarPlanetComposition`), relation selector creates and the
  `AddSelector`/`SetSelector` commit behaviour of `fix-runtime-addselector-commit`. The migrated
  runtime suite (**19 passed, 4 skipped**) is the guard.
