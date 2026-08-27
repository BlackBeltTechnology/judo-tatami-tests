## Why

The JUDO platform renders the same frontend from two engines: the **React template**
(static code generation) and the **frontend-runtime** (model-driven runtime). The design
note `dataid-template-runtime (1).pdf` defines a unified `data-testid` contract so a single
Playwright suite can run against both engines.

The runtime side provides the canonical grammar base for this change:
`judo-frontend-runtime/packages/test-ids` (`@judo/test-ids`, verified on disk)
exports the canonical grammar helpers (`getFieldTestId`, `getFieldRoleTestId`,
`getFieldButtonTestId`, `getTableTestId`, `getRowTestId`, `getCellTestId`,
`getButtonTestId`, `getNavItemTestId`, dialog/options/tabs helpers) and re-exports
`resolveTransferId` from `@judo/model-api` with the chain
`__signedIdentifier ?? __identifier ?? __tempId ?? id ?? idx-<index>`. Many runtime renderers
already emit this grammar.

The RelationTest pilot proved the runtime base was **not** complete: closing the executable
end-to-end flow required a set of runtime contract additions and behavior fixes in
`judo-frontend-runtime` (published as an exact `@judo/*` version bump consumed here). These
are in scope for this change and are the same parity work the deferred React-template phase
will depend on. See the "Runtime contract additions" impact below.

The tatami E2E suite does not. The 30 committed specs across 5 models are React-template-only:
icon-font glyph locators (`getByRole('button', { name: '<glyph> Create' })`), generated
`VisualElementIds` Page Objects, and raw colliding model-path testids like
`Actor/(esm/_ZVpS8M7uEe27c5LD4UmIwA)/ClassType` that match three nested nodes at once
(PDF §2.5). None of these locators exist in the runtime DOM, so **not one current spec can
run against the runtime**. This change rewrites the tatami E2E suite to the unified grammar
and makes it executable against the frontend-runtime actor. The React template is explicitly
deferred (PDF §5).

## What Changes

- **NEW** `unified-testid-selectors` capability: the cross-engine `data-testid` grammar the
  tatami specs target — `field::<id>` / `::input` / `::autocomplete` / `::dropdown` /
  `::button::<action>`, `table::<id>::row::<resolveTransferId(row)>::cell::<column>`,
  `button::<id>`, `nav::item::<path>`, dialog/options selectors — with the `resolveTransferId`
  precedence and the §2.5 uniqueness guarantees. Specs construct all selectors by delegating
  to the pinned `@judo/test-ids` package (no re-implemented `::` joining) and never split a
  resolved transfer ID.
- **NEW** `runtime-e2e-execution` capability: build and deploy the generated `frontend-runtime`
  actor per model, target it via a full `PLAYWRIGHT_BASE_URL`, and run the same checked-in
  spec files against the runtime engine. Includes a pre-port DOM audit gate and a documented
  reproducible run flow.
- **MODIFIED** `generator-template` capability (CI + harness generation): extend the generated
  `playwright-e2e.yml.hbs` with a runtime-target job and generate the target-neutral Playwright
  config + thin locator helpers per `testActor`, protected by `.generator-ignore`.
- **BREAKING (test harness only)**: the 30 migrated specs stop matching current React-template
  DOM (glyph `getByRole`, `VisualElementIds` POs, raw model-path testids). No product behavior
  changes; only locator strategy changes.

## Capabilities

### New Capabilities

- `unified-testid-selectors`: the shared `data-testid` grammar, `resolveTransferId` precedence,
  hierarchical field/table/button/navigation/dialog selectors, and the thin helper layer that
  delegates construction to `@judo/test-ids`.
- `runtime-e2e-execution`: building/deploying the frontend-runtime actor per model, the
  `PLAYWRIGHT_BASE_URL` target boundary, the pre-port DOM audit gate, and the runtime
  acceptance run.

### Modified Capabilities

- `generator-template`: the generated CI workflow and the generated target-neutral E2E harness.

## Impact

- **Runtime base pin:** consume an exact released homogeneous `@judo/*` version set carrying
  the unified contract; no floating range for the acceptance run. Local acceptance uses a
  homogeneous local pack set (`pack-frontend-runtime.sh` → 16 tarballs) until the public
  release exists; registry and local packs are never mixed.
- **Runtime contract additions (in scope, discovered during the pilot):** the runtime base
  required source changes in `judo-frontend-runtime` to make the flow executable and
  canonical, each landed test-first:
  - `@judo/test-ids`: canonical selection-cell (`::cell::__check__`) and MUI DataGrid
    filter-panel IDs (`::filter-panel[::column|operator|value]`).
  - `packages/components` `TableRenderer`: custom filter-panel slot emitting the canonical
    panel/column/operator/value IDs via `filterFormProps`.
  - `packages/components` `LinkSelectorDialog`: a canonical selector table root
    (`table::<field-id>`) with canonical rows, plus a `_mask` on the range request so the
    selector grid returns and can identify its displayed columns.
  - `packages/feedback` confirm-dialog: canonical `dialog::confirmation[::title|content|
    actions|confirm|cancel]` IDs.
  - `packages/actions` crud/relation/selector handlers: skip parent-bound eager
    `validateCreateRelation` when the eager owner has no server identity
    (`MISSING_IDENTIFIER_OF_BOUND_OPERATION` fix) and stage eager add/set relations locally.
- **Branch base:** branch from `develop`; port only the useful build integration from
  `feature/wire-in-frontend-runtime` (it is 13 commits behind / 3 ahead of `develop`, verified),
  not the stale branch wholesale.
- **Test sources:** `models/*/application/e2e/*/playwright/tests/**/*.spec.ts` for RelationTest,
  CRUDActionsTest, OperationParametersTest, ActionGroupTest, DebateTest (30 files).
- **Helpers/config:** generated `playwright.config.ts`, shared locator helpers, and `ApiHelper`
  (same-origin API waits derived from the configured actor origin); protected by
  `.generator-ignore`. The existing `VisualElementIds` catalog is reused as an **identity input**
  (source of `sourceId`/`xmi:id`), not as a complete selector.
- **Build/generation:** `build-frontend-runtime.sh` (ported), runtime dependency pin, and
  `generator-template/src/main/resources/github/workflows/playwright-e2e.yml.hbs` + its
  regenerated output; runtime actor bundles added to Karaf features with a `_runtime` context
  postfix. Each frontend engine is deployed as its own stack with its own backend, auth realm and
  test data — the two engines are never co-hosted on one origin (see
  `react-template-e2e-parity`).
- **Prior art:** `feature/JNG-6391_Test_Data-TestId` is reference-only (action-to-element
  locator inventory); it canonized to the **old** grammar and is not a base.
- **Out of scope for this change:** `judo-ui-react-template` alignment is owned by the separate
  `react-template-e2e-parity` change, which is proposed and not yet accepted (superseding the
  earlier PDF §5 deferral); that change depends only on React-side test-id emission and does not
  rely on browser-state namespacing, which `judo-ng@unify-frontend-selection` withdraws;
  new domain behaviors beyond the contract/behavior fixes listed above, and resolving
  pre-existing JNG-5777 skips.
