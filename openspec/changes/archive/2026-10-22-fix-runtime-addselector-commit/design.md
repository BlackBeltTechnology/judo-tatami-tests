## Context

`unified-testid-e2e-runtime` task 4.5 migrates `CrudActionsOnSingleAndManyRelationsTest.spec.ts`
to the unified `data-testid` grammar and runs it against the deployed frontend-runtime actor. The
selector migration itself is proven: against the live RelationTest runtime actor
(`http://localhost:8181/RelationTest_runtime/Actor/`, built from the homogeneous local
`@judo/*@0.33.0` pack set) the migrated `prepareOwner` drives navigation, create, the debounced
field flush, the relation `Add`-selector open, the newly-added canonical filter panel
(`table::<id>::filter-panel::value`, added by this same effort in `TableRenderer`), the
API-resolved transfer identity, and `TableHelper.selectRow` — each verified step-by-step.

The flow halts at the **collection-relation AddSelector commit**. Verified live via successive
Playwright probes against the deployed actor:

- After opening the many-relation `Add` selector, filtering to the created candidate, and checking
  its canonical selection cell (`table::<id>::row::<transfer>::cell::__check__`), the row reports
  `aria-selected="true"` — selection registers in the grid.
- Clicking the selector's canonical `Add` button
  (`button::…/TransferObjectTableAddSelectorAddButton::add`, `AddActionDefinition`) fires **no**
  `/api/` request and leaves the selector dialog (`…AddSelectorPageDefinition`) open.
- The same failure reproduces with reference-style native-checkbox selection
  (`getByRole('row', {name}).locator('input[type="checkbox"]').check()`), so it is **independent
  of the `data-testid` migration**.

State of the world, verified against `judo-frontend-runtime` source:

- `packages/app-shell/src/layout/PageDialogHost.tsx` already reads the ref-based
  `SelectorSelectionProvider` store at click time and injects non-empty `selectedEntities`.
- `packages/actions/src/handlers/relation/relation-handlers.ts` then rejects the unsaved eager
  create-form owner with `"Missing owner transfer identifier for add"` before any API mutation.
- `packages/actions/src/handlers/selector/selector-handlers.ts` opens Add/Set selectors without
  forwarding `isEager`, `parentTransferId`, or `relationName`; handlers therefore cannot update the
  draft owner in `DataStore`.
- The JNG-6391 reference `prepareOwner` uses the identical `Add`→(no Back)→continue sequence and is
  **not** skipped for the non-`Test Many Association/Association` cases, so the reference runtime
  build committed the selection on `Add`. The current build does not — a runtime regression/behavior
  difference, not a spec problem.

## Goals / Non-Goals

**Goals:**
- Make the deployed runtime commit a collection-relation `Add` (and single-relation `Set`) selector
  selection deterministically: the selected transfers reach the handler, `addToRelation`/set runs,
  and the dialog closes back to the owning form.
- Keep the canonical selection path (`__check__` checkbox) sufficient — no glyph/label/DOM-shape
  fallback required to commit.
- Unblock `unified-testid-e2e-runtime` task 4.5 (and the prepareOwner-dependent 4.6/4.7 scenarios)
  with the fixed actor deployed, without changing the already-canonical Tatami migration.

**Non-Goals:**
- No `data-testid` grammar changes; the contract is unchanged.
- No change to the JNG-5777 skip, the React template, or the AddSelector-**Create**
  (create-from-selector) flow the runtime Wave 1+2 note defers.
- No new selector abstraction in Tatami; the migration already resolves correctly.

## Decisions

### D1 — Fix in `judo-frontend-runtime`, not with a Tatami workaround
The defect is eager selector metadata loss and missing local draft mutation, not a selector
contract gap. Tatami must not paper over it with timing or DOM-shape hacks, because the runtime
must preserve draft relation state before the owner exists on the backend.
_Rejected:_ Tatami-side retry/force-click or native-checkbox fallback — reproduced failing; masks
the defect.

### D2 — Preserve eager context and commit locally
Forward `isEager`, `parentTransferId`, and `relationName` through `OpenAddSelector` and
`OpenSetSelector`. When this context is present, `useAddActionHandler` appends selected transfers
to the parent draft relation and `useSetActionHandler` sets its single relation in `DataStore`, then
closes the dialog. Persisted owners retain the existing REST API path.

### D3 — Empty selection must be observably distinct from a failed commit
When `Add`/`Set` is invoked with no selection, the runtime must not silently no-op in a way
indistinguishable from a failed commit of a real selection (the current failure mode). The
empty-selection branch must leave the action inert/surfaced, so acceptance can tell "nothing
selected" from "selected but did not commit".

### D4 — Ship in the homogeneous local `0.33.0` pack set; accept on Tatami
The fix ships through the same local `@judo/*@0.33.0` pack set and redeployed RelationTest runtime
actor already used for the acceptance run (registry/local mixing stays forbidden). Tatami
acceptance is the proof: the migrated `prepareOwner` Add/Set steps commit and the dependent
scenarios reach their behavior assertions.

## Risks / Trade-offs

- **Draft mutation semantics.** Eager Add appends the selected transfers and eager Set replaces the
  single relation. These local changes must preserve the dirty state used by the eventual form
  create request.
- **Symmetric Set path.** The single-relation `Set` selector shares the pattern; the fix and its
  tests must cover both `Add` and `Set` to avoid fixing one and leaving the other broken.
- **Revises a prior assumption.** `unified-testid-e2e-runtime` asserted "No `judo-frontend-runtime`
  code changes — it is the finished base." This change scopes the single runtime defect that
  assumption missed; it does not reopen the runtime contract, only the selector commit path.
- **Shared local pack set.** Re-packing must keep all 16 `@judo/*@0.33.0` packs homogeneous; a
  partial re-pack would reintroduce registry/local mixing.
- **Behavior vs. selector classification.** This is deliberately filed as a runtime behavior defect
  (per `unified-testid-e2e-runtime` task 4.7's "separate selector-contract failures from runtime
  behavior defects"), not a migration defect.

## Migration Plan

1. Add failing unit tests for eager Add and Set: selected values update the draft owner, avoid REST,
   and close the selector.
2. Confirm the live break point: selected transfers reach Add, but the unsaved eager owner lacks a
   persisted identifier.
3. Preserve eager selector metadata and commit Add/Set through `DataStore`, then close the dialog.
4. Make the failing test pass; add symmetric `Set` and empty-selection coverage; keep 90% per-file
   coverage; type check clean.
5. Re-pack the homogeneous local `@judo/*@0.33.0` set with the fix; rebuild and redeploy the
   RelationTest runtime actor.
6. Run the migrated `prepareOwner` Add/Set steps against the runtime; confirm commit + close.
7. Unblock `unified-testid-e2e-runtime` task 4.5: run the prepareOwner-dependent RelationTest
   scenarios with retries disabled; keep the JNG-5777 skip unchanged; record before/after evidence
   in `RuntimeE2ETests.md`.

**Rollback:** revert the runtime handler/context change and re-pack the prior `0.33.0` set; the
Tatami migration is unaffected (it stays canonical and simply re-blocks at the selector commit step).

## Open Questions

- Does the eager Add path need duplicate-selection handling? Current selector rows are backend
  filtered with `__selected`; add deduplication only if a model permits duplicate candidate rows.
