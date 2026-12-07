## Context

A generated project selects one frontend implementation per deployment. This change selects
the **frontend-runtime** (model-driven runtime) and targets its single deployed actor through one
`PLAYWRIGHT_BASE_URL`. The PDF `dataid-template-runtime (1).pdf` supplies the canonical identity
and `data-testid` grammar; multi-frontend execution is not part of this change.

State of the world, verified against source:

- **Runtime — canonical grammar base, but not complete.** `judo-frontend-runtime/packages/test-ids`
  exports the canonical grammar and re-exports `resolveTransferId`. The RelationTest pilot proved
  the base needed source additions to be executable and canonical (see "Runtime contract additions"
  below and tasks 3b.1–3b.6); these ship as an exact homogeneous `@judo/*` bump consumed here.
  `packages/model-api/src/data/transfer-identity.ts` defines
  `resolveTransferId(transfer, index)` returning
  `__signedIdentifier ?? __identifier ?? __tempId ?? id ?? (index !== undefined ? idx-<index> : undefined)`.
  `packages/test-ids/src/table.ts` `getRowTestId` calls `resolveTransferId(transfer, index) ?? "unknown"`
  and joins `table::<tableId>::row::<transferId>`; `getCellTestId` appends `::cell::<columnName>`.
  `packages/test-ids/src/element.ts`: `getFieldTestId` → `field::<id>` (id = `sourceId || xmi:id || name`),
  `getFieldRoleTestId(el, ...roles)` → `field::<id>::<role>[::<subrole>]`, `getFieldButtonTestId`
  maps action definitions to stable roles (`opensetselector`→`set`, `opencreateform`→`create`,
  `openpage`/`rowopenpage`→`view`, `rowdelete`→`delete`), `getButtonTestId` → `button::<id>::<action>`.
  `navigation.ts` → `nav::item::<path>`; `dialog.ts`, `options.ts`, `tabs.ts` export dialog/options/tab helpers.
- **Tatami specs — React-template-only.** 30 committed specs across 5 e2e models use glyph
  `getByRole`, generated `VisualElementIds` POs, and raw colliding model-path testids
  (`Actor/(esm/_ZVp…)/ClassType`). `TableHelper` locates rows/cells by DOM structure.
  `ApiHelper.ts`/`TableHelper.ts` are committed; `VisualElementIds` is build-generated (not on disk).
- **Wire-in branch** `feature/wire-in-frontend-runtime`: **13 commits behind, 3 ahead** of
  `develop` (verified via `git rev-list --left-right --count`). It adds `build-frontend-runtime.sh`
  + one pom pin. Useful integration to port; too stale to base on.
- **PR #163** on `judo-esm-fullstack-project-template` generates the `frontend-runtime` module
  family (per-actor `frontend-runtime/<actor>` app wrapping `<JudoRuntime>` + `frontend-runtime/model`).
- **Prior art** `feature/JNG-6391_Test_Data-TestId` (unmerged): canonized 31 specs to `getByTestId`
  but on the **old** grammar; reference-only.

## Goals / Non-Goals

**Goals:**
- Rewrite the tatami E2E specs to the unified `@judo/test-ids` grammar and run them against
  the selected runtime frontend.
- Make the suite executable against the deployed frontend-runtime actor per model; prove it
  end-to-end on the RelationTest pilot (it owns the §2.5 collision case).
- Delegate all selector string construction to the pinned `@judo/test-ids` package; treat model
  IDs as opaque identity inputs.
- Preserve all existing scenario coverage and visible skips; eliminate the §2.5 collision.

**Non-Goals:**
- No `judo-frontend-runtime` changes beyond the contract additions and behavior fixes recorded
  in D10 (canonical selection-cell/filter-panel IDs, filter dialog, selector-dialog table + range
  `_mask`, confirm-dialog IDs, eager-owner relation staging). No other runtime feature work.
- No React-template generation or acceptance.
- No new domain behaviors; no resolving JNG-5777 product defects.
- No copied/renamed runtime-only spec tree; no new page-object framework.

## Decisions

### D1 — Branch from `develop`; port only the wire-in build integration
The implementation branch starts from `develop`. `feature/wire-in-frontend-runtime` is 13
commits behind develop; basing on it would inherit a stale project-template pin. We port the
runtime build capability (`build-frontend-runtime.sh` and the runtime dependency pin) onto
current develop instead of cherry-picking the branch wholesale.
_Rejected:_ branch from wire-in (Draft 0/1) — regression risk from staleness.

### D2 — Deploy the runtime actor into Karaf with a `_runtime` context postfix (primary path)
> **Superseded:** the runtime is now served at `/{model}/{actor}` like the React actor (#173 `d713e65`), one engine at a time. See `react-template-e2e-parity` D4 (amended).
The generated `frontend-runtime/<actor>` app is built and deployed as the single selected
frontend in the Karaf distribution under its retained `_runtime` context. Playwright targets
that full actor root through one `PLAYWRIGHT_BASE_URL`. This resolves the backend/auth/data
question that a standalone Vite preview leaves open and matches how the platform ships the
selected actor.
_Rejected:_ per-model Vite dev server as the acceptance path (Draft 0/1) — leaves backend,
auth, and test-data isolation unresolved.

> Non-normative developer note (not in scope, backs no requirement): a Vite preview of the
> built actor with `/api` proxied to a running backend may be used for local iteration only; it
> is never the acceptance path.

### D3 — Delegate `::` construction to the pinned `@judo/test-ids`; IDs are opaque
Specs never hand-write raw grammar strings and never re-implement `::` joining. Thin helpers
convert a generated model ID into the shape the package expects, call the public canonical
helper, and return an exact-string Playwright locator. Known transfer IDs (including ones
containing `::`, `+`, `/`, `=`, `(`, `)`) are used as exact strings, never split or parsed.
The existing build-generated `VisualElementIds` catalog is the source of `sourceId`/`xmi:id`
identity inputs — reused, not re-derived.
_Rejected:_ a separate hand-written `model-ids.ts` extraction script (Draft 0) — redundant
with the `VisualElementIds` catalog that already exports these IDs, and a drift source.

### D4 — Generate the harness via `generator-template`; protect with `.generator-ignore`
The target-neutral `playwright.config.ts`, the thin locator helpers, and the pinned
`@judo/test-ids` dependency are emitted by the tatami generator per `testActor`, and protected
by `.generator-ignore` so regeneration does not clobber them and all actors stay consistent
(matches the "highly generative" project rule in AGENTS.md). CI is edited only via
`github/workflows/playwright-e2e.yml.hbs`, never the generated `playwright-e2e.yml` directly.
_Rejected:_ hand-writing/force-adding helpers (Draft 0) — conflicts with the generative rule
and drifts across the 5 actors.

### D5 — Pin an exact `@judo/test-ids` >= 0.32.0; the exact pin is the single enforcement point
The generated E2E package and the generated runtime actor MUST resolve the identical exact
released `@judo/test-ids` version carrying the contract (verified current: 0.32.0). The exact
pin is the sole enforcement point — it makes a floating range impossible by construction, so no
separate floating-range preflight is kept.
_Correction of drafts:_ Draft 1 (0.30.x) and Draft 2 (`^0.30.1` / commit `70fd331`) are stale;
the source of truth is package.json 0.32.0.

### D6 — Contract-first migration in model waves; RelationTest pilot
Order: RelationTest (contract smoke + §2.5 + saved/unsaved rows) → RelationTest behavior suite →
CRUDActionsTest → OperationParametersTest → ActionGroupTest → DebateTest. Each wave first adds
failing contract assertions, then applies the minimum selector conversion to pass on the runtime;
behavior assertions stay intact. Model-by-model commits keep each independently revertible.

### D7 — `resolveTransferId` semantics and the `row::unknown` guard
Row/cell/option selectors use the exact resolver precedence. The function returns `undefined`
only when no identity field and no index are present; `getRowTestId` then emits the literal
`"unknown"`. A visible `table::<id>::row::unknown` is therefore a **contract failure** the smoke
suite rejects, not an accepted state. `idx-<n>` is scoped to a single render and MUST NOT
identify the same entity across sorting, filtering, reload, or mutation. The `<column>` token is
the model `column.field` (attribute/relation field name), never a translated header or visual index.

### D8 — Row lookup without a known backend ID stays table-scoped
When a test knows a row by canonical cell content but not by transfer ID, it first applies the
domain filter so the intended row is in the rendered (virtualized) window, then selects canonical
row IDs under the known table. Off-screen columns are reached by bounded horizontal scrolling of
the canonical grid container with a timeout failure — never `nth()` for entity identity.

### D9 — `table-interactions` (and peer narrative specs) captured as ADDED, not MODIFIED
The existing `openspec/specs/table-interactions/spec.md` and the relation/operation/validation
specs are narrative feature docs; their filtering/sorting/pagination behaviors are unchanged.
The new canonical row/cell addressing is therefore captured as ADDED requirements under
`unified-testid-selectors`, avoiding a MODIFIED delta that cannot match a requirement block.
Only `generator-template` (which has concrete `### Requirement:` blocks) gets a MODIFIED delta.

### D10 — Runtime contract additions are in scope, landed test-first, shipped as an exact bump
The pilot disproved the "runtime is the finished base" assumption. Making one real end-to-end
flow executable and canonical required source changes in `judo-frontend-runtime`
(`@judo/test-ids` selection-cell + filter-panel IDs; `TableRenderer` filter-panel slot;
`LinkSelectorDialog` canonical selector table + range `_mask`; confirm-dialog IDs; crud/relation/
selector eager-owner validation + local staging). Each change is landed test-first in the runtime
and consumed here as one exact homogeneous `@judo/*` version set (local pack until public release;
never mixed with registry). Recording these additions here scopes the exact runtime contract
consumed by this acceptance suite.
_Rejected:_ reintroducing label/glyph/positional/DOM-shape Playwright fallbacks to avoid runtime
changes — violates the unified-testid contract.

### D11 (RESOLVED) — Filter-panel overlay vs. row selection
The MUI filter-panel was a transient popover anchored to the filter button. Verified live: the
runtime filter button only called `showFilterPanel()`, ClickAway closed the panel, and re-clicking
the button raced it back open, so a helper toggling via the button could not deterministically
close it; `check({ force: true })` also failed because the overlay still intercepted.
_Resolution (task 3b.6):_ replace the anchored popover with a `packages/components` `FilterDialog`
— a modal panel that keeps the canonical `table::<id>::filter-panel` family and adds explicit
`::add`, `::confirm` and `::cancel` controls. The canonical close gesture is the panel's own
confirm/cancel, never Escape or a click-away (either would also dismiss a host selector dialog).
Committing closes the panel, so no overlay floats over the grid and `applyFilter`-then-`selectRow`
needs no forced check. `TableHelper.applyFilter`/`clearFilter` drive that protocol.
_Rejected:_ toggling `gridPreferencePanelStateSelector` from the test, or a positional/label/
DOM-shape fallback — both leak DOM internals into the suite.

## Risks / Trade-offs

- **Runtime does not yet implement every tatami domain behavior.** Keep failures explicit; link
  a defect; separate selector-contract failures from runtime behavior gaps; add no new silent
  skips; preserve existing JNG-5777 skips verbatim.
- **Runtime `data-testid` token shape unconfirmed statically.** `getFieldTestId` emits
  `sourceId || xmi:id`, so the token could be a short `esm/_…` or a full model-path form. The IDs
  are treated as opaque and fed verbatim to the helper (D3), but a first task confirms the concrete
  token from one live runtime DOM sample before bulk porting.
- **Coverage gaps in the runtime for addressed elements.** A pre-port DOM audit per model produces
  a gap report (nav, menu, dialog actions, action buttons, options/chips, tabs); a missing testid
  is a runtime gap reported out-of-scope, and blocks that element's spec — never a glyph fallback.
- **MUI virtualization hides rows/cells.** Filter-into-window + bounded scroll (D8); never `nth()`.
  A doubly-virtualized cell (row off-screen vertically and column off-screen horizontally) uses a
  single bounded both-axes scroll, still never `nth()`.
- **Mutable runtime test state.** The selected runtime actor owns one dataset; it is reset and
  re-seeded to a known baseline before mutating runs. Serialization alone does not restore state.
- **A field legitimately renders in multiple regions.** The same `field::<id>` can appear in an inline
  table cell and an inline edit form on one page; lookups scope `field::<id>` under its owning
  container rather than asserting a page-global single match.
- **Dynamic IDs contain separators.** Never split transfer IDs; exact-string locators (D3).
- **Generated files overwrite custom config/helpers.** Add `.generator-ignore` entries before
  regeneration; a scenario asserts persistence.
- **`@judo/test-ids` sanitization.** `slugify`/`sanitizeId`/`joinTestId` may transform IDs; the
  DOM-audit task records the actual attribute so exact-string locators stay correct.
- **ActionGroupTest helper asymmetry.** Only `ApiHelper.ts` is committed for ActionGroupTest (no
  `TableHelper.ts`); the per-model harness generation must account for this when emitting helpers.
- **Large breaking test diff (30 specs).** Model-by-model waves, each independently runnable and
  revertible; RelationTest to green first.
- **JNG-6391 divergence.** Reference-only; if it merges independently, resolve conflicts in favor
  of the unified grammar.

## Migration Plan

1. Branch from `develop`; port `build-frontend-runtime.sh` + the runtime dependency pin; record
   the exact ported files/commits.
2. Confirm the live runtime `data-testid` token shape from one rendered actor (as part of the
   pre-port DOM audit); pin exact `@judo/test-ids` >= 0.32.0 as the single enforcement point.
3. Generate/build one RelationTest runtime actor, deploy it into Karaf under `_runtime`, verify
   the actor root and same-origin API are reachable.
4. Generate the target-neutral harness (config + thin helpers + `.generator-ignore`); add failing
   RelationTest contract smoke tests (field uniqueness, §2.5, saved/unsaved/`row::unknown`,
   column token, bounded scroll).
5. Migrate RelationTest specs; run against the runtime with retries disabled; classify failures.
6. Migrate CRUDActionsTest → OperationParametersTest → ActionGroupTest → DebateTest; preserve
   coverage and JNG-5777 skips.
7. Extend `playwright-e2e.yml.hbs` with the runtime job (`PLAYWRIGHT_BASE_URL`, retries disabled,
   report/trace upload); regenerate; verify idempotent regeneration and no Sandbox output.
8. Run the full five-model runtime acceptance matrix (retries disabled); record passed/failed/
   pre-existing-skipped per model with linked defects.

**Rollback:** remove the runtime-target workflow/config and runtime bundles. Per-model waves
are individually revertible.

## Open Questions

- Acceptance precondition (was an open question): the acceptance run pins exact `@judo/test-ids`
  coordinates and, until a public release exists, follows a documented local Maven/npm publish
  command that makes the pinned artifact resolvable for both the E2E package and the runtime
  actor. The run does not start against an unresolvable pin.
- Which runtime behavior failures (if any) remain after the selector smoke suite passes? Unknown
  until each generated actor is deployed and each model wave runs.
