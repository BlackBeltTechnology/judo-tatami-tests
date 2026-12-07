## Context

See `proposal.md` — Why, for the motivation and the evidence.

The mechanism to fetch already exists and is wired correctly; only one branch opts out of using it:

- `ViewContainerRenderer` dispatches the container's modeled `onInit` action on mount and again when
  `refreshVersion` changes, injecting the view's own mask into every `RefreshActionDefinition`
  dispatch (`enrichedDispatch`).
- Both containers involved (`View::Galaxy::View`, `View::Star::View`) declare
  `onInit="…/TransferObjectViewRefreshActionDefinition"` in the UI model, so the action is found.
- `useRefreshActionHandler` then takes its eager branch and returns after seeding from the parent's
  relation array, without any REST call.

So the relation view *is* asking to refresh; the handler declines. A capture of a full run shows the
consequence exactly: three `View/Galaxy/~get`, zero `View/Star/~get`, and zero console errors while
the star view opens twice.

The eager/lazy split itself is deliberate and load-bearing:

- **Eager** components hold their data inside the parent transfer. Creates stage into the parent's
  relation array and are committed by the parent's save (`5.3a.10`), which is why a create into a
  composition produces a `temp::` row and makes the owner dirty.
- **Lazy** components own their data and talk to REST directly.

The defect is that "eager" is currently read as "never fetch", when what the staging design actually
requires is "never fetch **what is not on the server yet**".

## Goals / Non-Goals

**Goals:**

- A relation view opened for a persisted transfer reflects server state.
- A relation view opened for a staged transfer keeps behaving exactly as it does today.
- The distinction is made on data the client already holds, with no model or generator change.

**Non-Goals:**

- Widening the parent page's mask to cover child views. The parent asking only for what it renders
  is correct; deepening it would inflate every list payload and would not fix stale values.
- Adding a refresh control to relation dialogs. That may be desirable, but it is a UI addition, not
  the correctness fix, and it would leave the default view stale.
- Changing how eager creates stage, how owners commit, or any lazy-table behaviour.
- Re-fetching on every render or on a timer. The trigger stays the existing modeled `onInit`.

## Decisions

### Decision 1: Branch on whether the transfer is persisted, inside the eager branch

The eager branch of `useRefreshActionHandler` keeps its local-seeding path for a transfer that has no
server identity, and performs the normal refresh read for one that does. A transfer is persisted iff
it carries a `__signedIdentifier` — the same fact the API layer already relies on to address an
instance (`invokeOperation` sends it as `X-Judo-SignedIdentifier`), and the same key
`getDialogTransferId` uses to identify a dialog's transfer.

*Alternatives considered:*

- **Fetch whenever eager, unconditionally.** Rejected: it would issue a read for a `temp::` row that
  does not exist server-side, and would overwrite staged edits — breaking nested composition creates
  (`StarPlanetComposition`) and the selector-create behaviour fixed in `5.3a.10`/`fix-runtime-addselector-commit`.
- **Decide in `ViewContainerRenderer` (don't dispatch `onInit` when staged).** Rejected: it splits one
  rule across two layers and leaves the handler still lying to any other caller. The handler owns the
  eager/lazy contract, so the refinement belongs there.
- **Decide from `pageContext.params.isEager` at the dialog host.** Rejected: same layering problem,
  and the host cannot know whether the row is staged without reaching into the parent's store anyway.

### Decision 2: Persisted-vs-staged is judged on the row, not on the parent

An eager collection can hold both persisted rows and freshly staged ones at the same time (create two
planets, save, create a third). The test is therefore per opened transfer, not per relation or per
owner state.

### Decision 3: Keep the existing mask path

The refresh read uses the mask `ViewContainerRenderer` already injects for the view being opened, so
the child fetches exactly the fields it renders. Nothing needs to compute a deeper parent mask, and
the fix generalises to any relation view rather than to the Star/Planet case that exposed it.

### Decision 4: Prove both branches with unit tests before touching e2e

The staged branch is the regression-critical one and is invisible in a green e2e run, so it gets an
explicit unit test asserting that **no** REST call is made and staged values survive — written so it
fails if the fetch is applied unconditionally. This is the guard against "fixed the bug, broke
staging".

## Findings

### Finding (task 1.1): the failing baseline, re-confirmed on a freshly built deployment

`EagerRelationRefreshBaseline.spec.ts` (temporary, in the `action_group_test__god__god` Playwright set)
builds a Galaxy → Star → two Planets, saves, refreshes the Galaxy and re-opens the Star while recording
every `~get` on the wire. Run with `FORCE_BUILD=true` against the local `judo-frontend-runtime` packs:

```
BASELINE planets rendered=0 galaxy~get=1 star~get=0
BASELINE gets: [ "/View/Galaxy/~get" ]
1 passed (30.8s)
```

The two Planets are persisted — they render correctly when the Star is opened straight after the save —
yet after the Galaxy refresh the same Star's `planets` table renders **0 rows**, and the Star view issues
no read of its own.

### Finding (task 1.2): a staged eager row *can* carry a `__signedIdentifier`

Inspection of the adopt paths in `judo-frontend-runtime` shows a concrete case, so the condition from
Decision 1 is not sufficient on its own.

- `useSetActionHandler` / `useAddActionHandler`
  (`packages/actions/src/handlers/relation/relation-handlers.ts`) short-circuit in eager mode and write
  the **selected** transfer straight into the parent's relation field via
  `context.data.updateTransferFields(parentTransferId, { [relationName]: selectedEntity })` — no REST
  call, no commit.
- `LinkRenderer.handleSelectorConfirm` and `LinkRenderer.handleChange`
  (`packages/components/src/renderers/LinkRenderer.tsx`) do the same for the inline autocomplete/selector
  dialog: `dataStore.updateTransferField(pageContext.transferId, element.relationName, selected)`.
- The selected row comes from a selector **range** query, so it is a persisted server row and always
  carries `__signedIdentifier`.

So an adopted row is *staged* (the link is only committed when the owner is saved) while still being
*persisted* (the row itself exists server-side). Re-reading such a row is harmless in itself — it returns
the same server state under a richer mask — but it is destructive once the user has edited that row
locally without saving.

The eager **create** path is unaffected: a staged create produces a `temp::`/`__tempId` row with no
`__signedIdentifier` (`LinkRenderer.stagesCreateLocally`, the eager branch of `useCreateActionHandler`).

**Consequence for Decision 1:** the eager refresh reads from the server only when the transfer carries a
`__signedIdentifier` **and** its store entry is not dirty (`state.transfers.get(id).isDirty`, the same
fact `useEditMode` derives edit mode from). A dirty transfer keeps today's local-seeding behaviour, so
local edits are never overwritten by the new read.

## Risks / Trade-offs

- **A staged row that happens to carry a `__signedIdentifier`** (for example a row adopted from a
  selector, already persisted, then edited locally) would now be re-read and could lose local edits.
  → Verify against the selector-create path fixed in `5.3a.10` before landing; if such a state
  exists, the condition must also require that the transfer has no pending local changes. Cover it
  with a unit test in either case.
- **An extra request per opened relation view.** → Accepted, and it is what the React reference
  already does; it replaces a read that silently returned wrong data.
- **Refresh could clear a dirty view** if a user opens a staged-then-edited row. → Covered by the
  same condition as the first risk; the dirty/edit-mode state is derived from the transfer and must
  be respected.
- **Regression surface is the whole eager family** (nested composition, selector add/set, eager
  creates). → Guarded by the migrated runtime suite (19 passed, 4 skipped) plus the `LinkRenderer`
  (102) and `TableToolbar` (57) unit suites, all of which must stay green.

## Migration Plan

No data migration, no API change, no model change. The change ships inside `judo-frontend-runtime`
and reaches this repo through the normal pinned-version bump. Rollback is reverting the handler
branch; nothing persists differently as a result of this change.

## Deferred Follow-up

A relation dialog refresh control is not worth adding now. The existing modeled `onInit` refresh
now makes the default open/re-open path correct for persisted, clean transfers, while staged and
dirty transfers must retain local values. Add an explicit control only if a user-visible stale-data
case remains after an already-open, clean persisted relation changes remotely; that is a separate UI
requirement with its own dirty-state semantics.
