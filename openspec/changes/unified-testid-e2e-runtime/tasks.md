## 1. Baseline and dependency gate

- [x] 1.1 Create the implementation branch from `develop`; use `feature/wire-in-frontend-runtime` only as reference and record the exact ported files (`build-frontend-runtime.sh`, runtime dependency pin). (design D1)
- [x] 1.2 Inventory the 30 maintained specs, existing `test.skip` cases (incl. JNG-5777), per-model Playwright commands, and current `VisualElementIds` imports so migration counts are mechanically verifiable. (runtime-e2e-execution: Runtime migration acceptance)
- [x] 1.3 Resolve and pin the exact `@judo/test-ids` version (>= 0.32.0) carrying the unified contract as the single enforcement point (the exact pin makes a floating range impossible by construction). (runtime-e2e-execution: Pinned runtime contract version)
- [x] 1.4 Verify `@judo/test-ids` resolves in one model's E2E package (`pnpm install`) from the pinned source and exports `resolveTransferId`, `getFieldTestId`, `getRowTestId`, `getCellTestId`; document the exact coordinates and local publish command that make the pinned artifact resolvable until a public release exists. (runtime-e2e-execution: Pinned runtime contract version, Documented reproducible run flow)

## 2. Runtime actor build and deployment

- [x] 2.1 Port and simplify the runtime generation/build command from the wire-in branch, preserving fail-fast on Maven/TypeScript errors in selected-model mode. (runtime-e2e-execution: Frontend-runtime actor build and deployment)
- [x] 2.2 Update the Tatami Karaf feature generation to include generated frontend-runtime actor bundles under `_runtime` contexts without removing React bundles covered by `openspec/specs/distribution/spec.md`. (runtime-e2e-execution: Frontend-runtime actor build and deployment; generator-template: Generated target-aware E2E harness)
- [x] 2.3 Regenerate RelationTest, build its runtime model actor, install the generated feature in Karaf, and verify the `_runtime` actor root and same-origin API are reachable. Verified live: `./build-frontend-runtime.sh RelationTest runtime` emits `Web-ContextPath: /RelationTest_runtime/Actor`, the generated Karaf feature carries only `frontend-runtime-relation_test__actor`, and the started assembly answers 200 on both the actor root and `POST /api/RelationTest/Actor/Actor/transferObjectA/~list`. A `_runtime` context collision is impossible by construction rather than by check: one engine is built and served per stack (`-DfrontendType`), co-hosting is rejected by the generator, and the React actor is therefore absent (404) from a runtime stack — so the superseded "leaves the React actor reachable" clause no longer applies. (runtime-e2e-execution: Frontend-runtime actor build and deployment)
- [x] 2.4 As part of the RelationTest pre-port DOM audit, confirm and record the concrete runtime `data-testid` token shape per field type in use (primitive, date, enum, boolean, relation) for field root, input, table, and row, including any `@judo/test-ids` sanitization, and use the recorded post-sanitization value for exact-string locators. (runtime-e2e-execution: Pre-port DOM audit gate)

## 3. Generated target-neutral harness

- [x] 3.1 Add failing generator assertions requiring `PLAYWRIGHT_BASE_URL`-driven config, actor-specific API metadata, the shared selector helper, and matching `.generator-ignore` entries. (generator-template: Generated target-aware E2E harness)
- [x] 3.2 Extend the Tatami generator registry/templates to emit the runtime Playwright config, the exact pinned `@judo/test-ids` dependency, and minimal locator wrappers per `testActor`. (generator-template: Generated target-aware E2E harness)
- [x] 3.3 Add `.generator-ignore` entries so checked-in config/helpers/specs survive regeneration. (generator-template: Generated target-aware E2E harness; unified-testid-selectors: Thin locator helpers delegate to the pinned package)
- [x] 3.4a Grep the 30 pilot specs for the element classes they actually address (options/chips, tabs, selector dialogs) and only emit wrappers for classes in use; do not generate unused options/tabs/dialog wrappers speculatively. (unified-testid-selectors: Thin locator helpers delegate to the pinned package)
- [x] 3.4 Implement thin wrappers that delegate `::` construction to `@judo/test-ids` for the in-use element classes (fields, relation actions, standalone/field buttons, navigation, tables, rows, cells, and only the confirmed options/tabs/selector-dialog classes); reject empty IDs; never split transfer IDs; use exact-string locators for known IDs including `::`, `+`, `/`, `=`, `(`, `)`. (unified-testid-selectors: Canonical model identity selectors, Canonical transfer identity precedence, Model-driven action and navigation selectors, Thin locator helpers delegate to the pinned package)
- [x] 3.5 Rewrite `TableHelper` and update `ApiHelper` to select rows/cells via the canonical table hierarchy and derive same-origin API waits from the configured origin — no `div[data-field]`, no global `nth()` entity selection, no hardcoded `:8181`. (unified-testid-selectors: Hierarchical table, row, and cell selectors, Thin locator helpers; runtime-e2e-execution: One target-neutral Playwright suite)
- [x] 3.6 Regenerate all five E2E actors and prove harness files are byte-equivalent except rendered model/actor metadata. (generator-template: Generated target-aware E2E harness)

## 3b. Runtime contract additions (discovered during the pilot)

Each landed test-first in `judo-frontend-runtime`, published as an exact homogeneous `@judo/*`
version set consumed here. These make the RelationTest flow executable and canonical, and are
the parity the deferred React-template phase depends on.

- [x] 3b.1 `@judo/test-ids`: add canonical selection-cell `getSelectionCellTestId`
  (`table::<id>::row::<transfer>::cell::__check__`) and MUI DataGrid filter-panel IDs
  (`getFilterPanelTestId` + `::column|operator|value`). (unified-testid-selectors: Hierarchical table, row, and cell selectors)
- [x] 3b.2 `packages/components` `TableRenderer`: custom `filterPanel` slot that stamps the
  canonical panel/column/operator/value IDs via MUI `filterFormProps`. (unified-testid-selectors: Hierarchical table, row, and cell selectors)
- [x] 3b.3 `packages/components` `LinkSelectorDialog`: canonical selector table root
  (`table::<field-id>`) with canonical rows, and a `_mask` on the range request so the selector
  grid returns its displayed columns and each candidate is identity-addressable. (unified-testid-selectors: Relation selector dialog is field-scoped, Canonical transfer identity precedence)
- [x] 3b.4 `packages/feedback` confirm-dialog: canonical `dialog::confirmation[::title|content|
  actions|confirm|cancel]` IDs. (unified-testid-selectors: Relation selector dialog is field-scoped)
- [x] 3b.5 `packages/actions` crud/relation/selector handlers: skip parent-bound eager
  `validateCreateRelation` when the eager owner has no server identity (fixes runtime `400
  MISSING_IDENTIFIER_OF_BOUND_OPERATION`) and stage eager add/set relations locally until the
  parent persists. (runtime-e2e-execution: Runtime migration acceptance)
- [x] 3b.6 Runtime filter-panel overlay vs. row selection: resolved by replacing the anchored MUI
  popover with `packages/components` `FilterDialog` — a modal panel that keeps the canonical
  `table::<id>::filter-panel` family and adds explicit `::add`, `::confirm` and `::cancel`
  controls. The canonical close gesture is the panel's own confirm/cancel, never Escape or a
  click-away (which would also dismiss a host selector dialog). Committing closes the panel, so
  no overlay floats over the grid and `applyFilter`-then-`selectRow` needs no forced check.
  `TableHelper.applyFilter`/`clearFilter` drive that protocol. (unified-testid-selectors:
  Hierarchical table, row, and cell selectors)

## 4. RelationTest contract-first migration (pilot)

- [x] 4.1 Run the pre-port DOM audit for RelationTest; produce the element-class coverage report and flag any runtime gaps. (runtime-e2e-execution: Pre-port DOM audit gate)
- [x] 4.2 Add failing contract smoke tests: unique field root/input descendants, region-scoped lookup for a field rendered in multiple regions, and the PDF §2.5 relation-link collision case. (unified-testid-selectors: Unique hierarchical field selectors)
- [x] 4.3 Add failing saved-row, signed-ID precedence, unsaved `temp` row, generic-id, empty-string-identity, and positional-fallback scenarios; reject any visible `table::<id>::row::unknown`, empty transfer segment, or duplicate resolved identity. (unified-testid-selectors: Canonical transfer identity precedence, Hierarchical table, row, and cell selectors)
- [x] 4.4 Add failing empty-table, model-field column token, opaque/duplicate-column-field, opaque/duplicate nav-path, responsive dual-mount nav-path, sanitized-token, bounded off-screen-column, bounded off-screen-row (filtered), and doubly-virtualized (both-axes) scenarios before changing table access. (unified-testid-selectors: Hierarchical table, row, and cell selectors, Model-driven action and navigation selectors, Canonical transfer identity precedence)
- [x] 4.5 Migrate `CrudActionsOnSingleAndManyRelationsTest.spec.ts` to generated model identities plus canonical field/table/action helpers, preserving the JNG-5777 skip and the `single-relations`/`collection-relations` assertions. The legacy file is split across `TransferObjectALifecycle`, `ManyRelationTable`, `ManyAssociationAssociationCrud`, `ManyRelationCompositionCrud` and `InlineSingleAssociationRelation`; `prepareOwner` is unblocked now that 3b.6 landed the modal-filter protocol. The JNG-5777 skip had been silently dropped by the split and is restored as `ManyRelationCompositionCrud.spec.ts` → `creates and removes a many aggregation association on a saved record — JNG-5777`, rewritten onto the canonical grammar (saved-record `manyAggregationAssociation` table, `TransferObjectC` target form, `::action::remove`, view Save) so it runs unchanged once the defect is fixed. Verified live: `1 skipped, 4 passed`. (unified-testid-selectors: all; runtime-e2e-execution: Runtime migration acceptance)
- [x] 4.6 Migrate `InlineAssociationTableTest.spec.ts`, `InlineEditTest.spec.ts`, `SelectedTargetTest.spec.ts`, `TagRepresantedRelationsTest.spec.ts` with no legacy raw IDs, icon-glyph names, or MUI DOM-shape entity locators. All four legacy files are deleted and replaced by `ManyRelationTable`, `InlineCollectionEdit`, `InlineCollectionBulkRemove`, `RelationSelectorAvailability`, `SingleRelationTabs` and `TagRelation`. Verified mechanically across `tests/`: no glyph `getByRole`, no `div[data-field]`/positional entity locator, and no raw `Actor/(esm/…)` testid outside the two helper unit specs that assert such IDs are *rejected*. (unified-testid-selectors: all)
- [x] 4.7 Run all RelationTest specs against the deployed runtime with retries disabled; separate selector-contract failures from runtime behavior defects and retain traces on failure. Live runtime stack, `--retries=0`, two full runs: `63 passed` and `62 passed / 1 failed / 1 skipped`. **No selector-contract failure in either run** — the canonical grammar resolved every element. The single failure is a non-deterministic data/timing defect, not a contract gap: it hit a *different* spec in each observed run (`InlineSingleAssociationRelation:91`, then `InlineCollectionBulkRemove`), and each failing spec passes in isolation against the same stack. Traces are retained under `test-results/<spec>/trace.zip`. (runtime-e2e-execution: One target-neutral Playwright suite, Documented reproducible run flow)

## 5. Remaining model migrations

- [x] 5.1 DOM-audit and migrate both CRUDActionsTest specs with canonical helpers while preserving CRUD/bulk/single-relation/collection-relation coverage; run against the runtime with retries disabled. Built and deployed the CRUDActionsTest runtime stack (`Web-ContextPath: /CRUDActionsTest_runtime/Actor`). Both specs were already on the canonical grammar (helpers byte-identical to RelationTest; zero glyph `getByRole`, zero `locator(`, zero positional entity locators). Two audit findings were fixed: (a) the JNG-5777 skip had been silently dropped by the earlier migration and is restored as `creates, updates and deletes a derived association aggregation item — JNG-5777`, rewritten onto the canonical grammar (derived `smallItems` table has no create action, so the row is created through the modeled `createSmallItems` page); (b) a live DOM probe found a **runtime selector gap**: on the BoxSingleRelations view the stored-containment `lining` field emits no `data-testid` at all and the view offers no `::update`, so the owner can never be saved — per the audit gate that spec is blocked with an explicit reason rather than worked around with a glyph fallback. Verified live, `--retries=0`: `2 passed, 2 skipped`. (runtime-e2e-execution: Pre-port DOM audit gate, Runtime migration acceptance)
- [ ] 5.2 DOM-audit and migrate all six OperationParametersTest specs while preserving operation input/output/void/fault and row-operation coverage; run against the runtime. (runtime-e2e-execution: Pre-port DOM audit gate, Runtime migration acceptance)
- [ ] 5.3 DOM-audit and migrate all sixteen ActionGroupTest specs (using JNG-6391 only for stabilized behavior flows), accounting for the missing committed `TableHelper.ts`; run against the runtime. (runtime-e2e-execution: Pre-port DOM audit gate, Runtime migration acceptance)
- [ ] 5.4 DOM-audit and migrate `DebateTest.spec.ts` preserving recursive-structure coverage; run against the runtime. (runtime-e2e-execution: Pre-port DOM audit gate, Runtime migration acceptance)
- [ ] 5.5 Confirm no migrated spec contains glyph `getByRole`, a `VisualElementIds` PO import used as a selector, or a raw `Actor/(esm/…)` testid. (unified-testid-selectors: Canonical model identity selectors, Unique hierarchical field selectors)

## 6. CI workflow generation

- [ ] 6.1 Add failing generator-workflow assertions for `PLAYWRIGHT_BASE_URL`, retries-disabled per-model runtime jobs, and report/trace upload. (generator-template: GitHub workflow generation)
- [ ] 6.2 Extend `github/workflows/playwright-e2e.yml.hbs` with per-model runtime execution while retaining the existing `playwrightTest`/`testActor` conditions; emit no job for a `playwrightTest: true` model with zero `testActor` actors, and emit one job per actor (without duplicating specs) for multi-`testActor` models. (generator-template: GitHub workflow generation)
- [ ] 6.3 Regenerate `.github/workflows/playwright-e2e.yml`, validate its YAML/job dependencies, and prove the runtime job does not create or select a duplicate runtime-only spec tree. (generator-template: GitHub workflow generation)

## 7. Acceptance and documentation

- [ ] 7.1 Run project regeneration; verify only intended generated files change, no `models/Sandbox` output is tracked, and a second regeneration is idempotent. (generator-template: Generated target-aware E2E harness)
- [ ] 7.2 Run the focused generator/helper checks and build the generator modules with the project's Java 21 / Maven toolchain. (generator-template: Generated target-aware E2E harness)
- [ ] 7.3 Run the complete five-model Playwright runtime matrix with retries disabled, serializing runtime and React acceptance runs and resetting/re-seeding the shared dataset to a known baseline before mutating runs, with isolated Playwright storage state per actor since they share one backend/realm/origin; record passed/failed/pre-existing-skipped counts per model plus linked runtime defects. (runtime-e2e-execution: Runtime migration acceptance)
- [ ] 7.4 Update `PlaywrightTests.md` and the architecture docs with the canonical grammar, `PLAYWRIGHT_BASE_URL`, runtime build/deploy/run commands, failure classification, and the explicitly deferred React-template activation step. (runtime-e2e-execution: Documented reproducible run flow)
- [ ] 7.5 Run `openspec validate unified-testid-e2e-runtime --strict --no-interactive` and repair any failures. (all)
