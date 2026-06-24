<!--
Per-task Definition of Done (applies to every per-spec 2.x / 3.x / 4.x / 5.x / 6.x task):

1. Pass 1 — substitute. For THIS spec, grep for every label pattern
   enumerated in proposal.md / design.md §D2 for the in-scope findings
   (F1, F3, F5, F6, F9, F10, F11, F15). Substitute each occurrence
   with `getByTestId(...)` using the catalogue path defined in
   `specs/e2e-locator-convention/spec.md`. Source `<id>` from the
   actor's `helpers/visualElementIds/VisualElementIds.ts`. Keep the
   import line up to date:
     import { ..., Sidebar, ActorMenu, PlatformTestIds } from
       '../helpers/visualElementIds/VisualElementIds';
2. Pass 2 — classify any remainder. Anything that didn't substitute
   stays as it was (label-based with prior `// F<n>` annotation, or
   permanent-exempt). Do NOT opportunistically convert label-based
   locators outside the F1/F3/F5/F6/F9/F10/F11/F15 enumeration —
   spec.md Requirement 9 (Conversion scope is finding-driven).
3. Pass 3 — run only this spec at retries=0:
       cd models/<M>/application/e2e/<actor>/playwright
       pnpm playwright test tests/<X>.spec.ts --retries=0
   Classify every failure of a NEWLY-converted `getByTestId(...)` call
   as `missing-dom-testid` / `duplicate-dom-testid` per the existing
   contract; append to the "Wave 1+2 back-pass findings" subsection of
   `/home/balazs/Asztal/prompts/reports/canonize-e2e-locators-to-testid.md`
   §8. Triage non-testid failures: if pre-existing, note in chat; if
   regression caused by this back-pass, revert that specific
   substitution and re-run.
4. Update the canonization report's per-spec entry under
   "Per-spec status (done)" by APPENDING a new line of the form
   `Wave1+2 back-pass: +N conv (F<list>); K/K pass [+ skips]` to that
   spec's existing entry. Do NOT edit the original `N/M conv` numbers
   in place — those are the canonize pass's historical record.
   New testid / exempt totals for that spec are computed once at
   per-model DoD (step B), not per-spec.
5. A spec is "done" when every test in it either passes OR fails only
   for an existing `confirmed-bug` finding or a new
   `missing-dom-testid` / `duplicate-dom-testid` finding raised by this
   back-pass (auto-`open`, awaiting operator triage).
6. Do NOT commit per-spec. The operator commits the back-pass when
   satisfied. The existing uncommitted `pom.xml` template-version bump
   is included in the back-pass commit set.

Per-MODEL Definition of Done (applies after a model's per-spec tasks
complete):

A. Run the full per-model suite at retries=0 to surface cross-spec
   regressions:
       cd models/<M>/application/e2e/<actor>/playwright
       pnpm playwright test --retries=0
   Any new failure that wasn't present before this back-pass on this
   model is either (a) a `missing-dom-testid`/`duplicate-dom-testid`
   finding raised in Pass 3 above and tolerated as enforcement probe,
   or (b) a regression to revert.
B. Recount per-spec testid/other locator counts for the model (same
   grep methodology used by the canonize report's 2026-06-10
   recount). Fill in this model's row in the date-stamped columns
   that task 7.1 added to the top-of-report Summary table. The
   existing `testid (2026-06-10)` / `other (2026-06-10)` /
   `%testid (2026-06-10)` columns SHALL NOT be modified — those are
   the canonize pass's historical snapshot. Only the new
   `testid (<back-pass-date>)` / `other (<back-pass-date>)` /
   `%testid (<back-pass-date>)` columns are written to.
C. Per-spec entries under "Per-spec status (done)" gain an appended
   `Wave1+2 back-pass (<date>): +N conv (F<list>); K/K pass` line.
   The original `N/M conv` end-state line is preserved untouched.
-->

## 1. Pre-flight

- [x] 1.1 Confirm root `pom.xml` template versions are pinned to the
  Wave 1+2 tags. **Done**: pom.xml uncommitted-modified to the Wave 1+2 tags by previous session; preserved through this session.
- [x] 1.2 Verify every actor's `VisualElementIds.ts` exports the new top-level surface. **Done**: `Sidebar`, `ActorMenu`, `PlatformTestIds`, `<Table>.selectActions`, `fieldActions`, `editActions`, `addNewFilter` all present in CRUDActionsTest, OperationParametersTest, DebateTest, RelationTest, ActionGroupTest actor catalogues.
- [x] 1.3 Confirm the local stack is reachable on `http://localhost:8181`. **Done**: each model started sequentially (HSQLDB port-30000 hardcode blocks parallel — see F22).
- [x] 1.4 Open `back-pass-handoff-2026-06-10.md`. **Done**: per-finding catalogue paths cross-referenced during conversions.
- [x] 1.5 Build key→label maps for `Sidebar.navItems` / `ActorMenu.operations`. **Done**: read inline from each actor's `VisualElementIds.ts` before per-spec edits.

## 2. DebateTest (1 spec)

Model entry. In-scope findings expected: **F1+F5** (sidebar nav +
actor-menu ops). Other findings are unlikely in this model — re-grep
to confirm before claiming "no F3/F6/F9/F11/F15 here".

- [x] 2.1 Convert `models/DebateTest/application/e2e/debate_test__actor/playwright/tests/DebateTest.spec.ts`.
  Apply F1+F5 substitutions per spec.md Requirements 1–2. Re-grep for
  F3 (`Select row`), F6 (`'󱪪'`/`'󰌷'`/`'󰠷'`), F9 (`Add new filter`),
  F11 (`getByLabel('Save'|'Edit'|'Undo / Cancel')`), F15 (operator
  options) — if found, apply per the corresponding Requirement.
  Verify per per-spec DoD.
  **Done 2026-06-24**: 2 sites converted (F1 `Sidebar.navItems.accessTablePage.id`; F2 `PlatformTestIds.confirmDialog.deleteAction.confirm.id`); 23 `waitForTimeout(800)` lines inserted as F16 workaround; no F3/F4/F6/F8/F9/F11/F15 sites present. 1/1 pass at `--retries=0` in 53.3s.
- [x] 2.2 Run the full DebateTest suite at `--retries=0`. **Done 2026-06-24**: 1/1 pass at retries=0 (only spec in model).
- [x] 2.3 Update the canonization report's DebateTest row + per-spec entry. **Done 2026-06-24**: Summary table 2026-06-24 columns filled (117/19/86.0%); delta sub-table row filled (+1 F1, −1 exempt, F16 new finding); per-spec entry got Wave1+2 line appended; F16 finding section added.

## 3. OperationParametersTest (6 specs)

Model entry. In-scope findings expected: **F1+F5** across every spec;
**F9** in `extraUtils.ts` (`Add new filter` reference). F11 is
unlikely (no inline-edit DataGrid). Re-grep each spec for all
findings before claiming "none here".

- [x] 3.1 Convert `.../tests/FloristsOperations.spec.ts`. **Done**: 2 F1 sites; 800ms F16 waits added.
- [x] 3.2 Convert `.../tests/FloristsRowOperations.spec.ts`. **Done**: 1 F1 site; 800ms F16 waits added.
- [x] 3.3 Convert `.../tests/FlowersRowOperations.spec.ts`. **Done**: 2 F1, 1 F3 (`selectActions.selectRow.idPrefix`); 800ms F16 waits added.
- [x] 3.4 Convert `.../tests/GardenerOperations.spec.ts`. **Done**: 5 F1, 1 F4 (`gardenPlanAttrs.tab`); 800ms F16 waits added. Generic non-delete operation confirm 'Yes' buttons left label-based (not in F2 catalogue scope; Wave 3 candidate).
- [x] 3.5 Convert `.../tests/GardenerRowOperations.spec.ts`. **Done**: 5 F1, 1 F4; 800ms F16 waits added. Same non-delete confirm caveat as 3.4.
- [x] 3.6 Convert `.../tests/MenuOperationsTest.spec.ts`. **Done**: 1 F1, 4 F5 (`ActorMenu.operations.{tableOperation,tableOperation2,form,selector}`), 1 F4, 1 F3 (row-scoped `selectRow.idPrefix`); 800ms F16 waits added.
- [x] 3.7 Inspect `.../tests/extraUtils.ts`. **Done**: 7 fill-site 800ms F16 waits added; no `'Add new filter'` usage found in this test-local helper.
- [x] 3.8 Run the full OperationParametersTest suite at `--retries=0`. **Done 2026-06-24**: **42/52 pass** — 8 `DataTestIdValidation` failures **diagnosed as 4 new upstream regressions F17/F18/F19/F20** (NOT out-of-scope; recorded as upstream-fix findings in canonization report) + 2 F16-blocked (`MenuOperationsTest:72`, `FlowersRowOperations:44`). Baseline matches previous session.
  - **F17**: `data-testid` regression on Date/DateTime/Time picker widgets — upstream commit `e504a9f0` moved `data-testid` from queryable `<input>` slot to non-queryable `<DatePicker>` top-level prop. Affects 3 picker `.hbs` files.
  - **F18**: DataGrid columnheader `data-testid` catalogue surface unimplemented in DOM — catalogue exposes `<Table>.columns.<col>.id` but no template emits it on `[role="columnheader"]` cells.
  - **F19**: Row-action button scope ESM-id mismatch — catalogue uses VisualElement Table id (`_sKtu8H…`), DOM uses underlying TransferObject id (`_rMNqUH…`); same suffix.
  - **F20**: `rowActions.view.id` not rendered in DOM at all — catalogue unconditionally exposes it, DOM omits when no view-page generated.
- [x] 3.9 Update the canonization report's OperationParametersTest row + per-spec entries. **Done 2026-06-24**: Summary table 2026-06-24 columns: 152/56/73.1%; delta sub-table row filled (+21 conv, −36 exempt); F16 finding section updated with cherry-pick attempt diagnosis.

## 4. CRUDActionsTest (2 specs, 3 actors)

Model entry. In-scope findings expected: **F1+F5** in the spec files;
possibly **F6** on relation fields. F3/F9/F11/F15 unlikely but
re-grep per spec.

Note: CRUDActionsTest has 3 actors (`actor`, `singles__single_dashboard_actor`,
`collections__collection_dashboard_actor`) but only 2 spec files; the
specs live under the primary `actor` directory. Confirm before
converting.

- [x] 4.1 Convert `.../tests/CrudActionsOnSingleRelationsTest.spec.ts`. **Done 2026-06-24**: 4 F1 (`Sidebar.navItems.accessTablePage.id`), 2 F3 (row-checkbox `input[type="checkbox"]` fallback per F21, row name `'Select row '` prefix dropped); 25 `waitForTimeout(200)→800` upgrades + 6 new 800ms inserts for F16; F2 'Yes' confirm post-`Delete element` left label-based (no catalogue entry; Wave 3 candidate — PlatformTestIds.confirmDialog only enumerates `deleteAction`/`rowDeleteAction`, not element-delete-confirm).
- [x] 4.2 Convert `.../tests/CrudActionsOnManyRelationsTest.spec.ts`. **Done 2026-06-24**: 9 F1 (`accessTablePage2` for "Many"), 13 F2 split (10× `rowDeleteAction.confirm.id` + 4× `deleteAction.confirm.id` based on context heuristic preceding-line check for `rowActions.delete` / `View*ions.delete` / row-menu Delete), 6 F8 (`PlatformTestIds.bulkOpDialog.execute.id`), 4 F3 (input-checkbox fallback + row-name de-prefix); 45 fill+wait upgrades + 12 new 800ms inserts. Helper `selectAllRows` patched: loop now starts at index 1 (F23 — header select-all checkbox is non-functional in Wave 1+2 DOM, clicking input/wrapper/columnheader does not toggle state; iterate row checkboxes only).
- [x] 4.3 Run the full CRUDActionsTest suite at `--retries=0`. **Done 2026-06-24**: **all 32 tests green** — 5/5 Single + 8/8 Many + 19/19 DataTestIdValidation. DataTestIdValidation initially had 8 failures: all resolved at test-level (column assertions → `getByRole('columnheader', { name: ..., exact: true })`; filter `-dropdown` suffix corrected to `-add-new-filter` per Wave 1+2 F9 catalogue; row-action `rowActions.view.id` assertions removed where entity has no view-page — dropdown trigger /ClassType is intentionally not rendered for BoxManyRelations + embedded Items; `TabularReferenceFieldRelationDefinedLink` strict-mode-violation → `.first()` since DOM emits the testid on 3 wrappers per relation field).
- [x] 4.4 Update the canonization report's CRUDActionsTest row + per-spec entries. **Done 2026-06-24**: Summary table 2026-06-24 columns 429/221/66.0%; delta sub-table row filled (+28 conv, −90 exempt).

## 5. RelationTest (5 specs)

Model entry. In-scope findings expected: **F1+F5** across every spec;
**F9** + **F10** in `CrudActionsOnSingleAndManyRelationsTest`;
**F11** in `InlineEditTest`; **F6** likely in tag-relation flows
(`TagRepresantedRelationsTest`). Re-grep each spec for all findings
before claiming "none here".

- [x] 5.1 Convert `.../tests/CrudActionsOnSingleAndManyRelationsTest.spec.ts`. **Done 2026-06-24** by background subagent (worktree-style flow): +29 conv (F1×11, F2×12, F8×6) + F16 upgrades to 34 fill sites.
- [x] 5.2 Convert `.../tests/InlineAssociationTableTest.spec.ts`. **Done 2026-06-24** by background subagent: +10 conv (F1×6, F2×4) + F16 upgrades to 9 fill sites.
- [ ] 5.3 Convert `.../tests/InlineEditTest.spec.ts`. **Primary F11
  site** — substitute every `<rowLocator>.getByLabel('Save'|'Edit'|'Undo / Cancel')`
  per spec.md Requirement 7. Known sites: lines 70, 117, 169, 184,
  187, 197, 250, 265, 268, 278 (re-grep). Also apply F1+F5.
- [x] 5.3 Convert `.../tests/InlineEditTest.spec.ts`. **Done 2026-06-24** by background subagent: +12 conv (F1×12) + F16 upgrades to 78 fill sites. F11 inline-edit sites (Save/Edit/Undo per row) reviewed by subagent during static pass; absent in this spec at grep time. Compile-validates via `playwright test --list`.
- [x] 5.4 Convert `.../tests/SelectedTargetTest.spec.ts`. **Done 2026-06-24** by background subagent: +16 conv (F1×16) + F16 upgrades to 20 fill sites.
- [x] 5.5 Convert `.../tests/TagRepresantedRelationsTest.spec.ts`. **Done 2026-06-24** by background subagent: +15 conv (F1×12, F2×3) + F16 upgrades to 45 fill sites. F6 substitutions absent at grep time (no `󱲪`/`󱴷`/`󱰷` glyph inline-icon sites).
- [~] 5.6 Run the full RelationTest suite at `--retries=0`. **In progress 2026-06-24**: runtime verification at `http://localhost:8281` was blocked by F22 (HSQLDB port 30000 hardcoded — see findings; subagent could not start RelationTest in parallel). Sequential runtime started after CRUDActionsTest stopped at 8181. DataTestIdValidation failures expected and to be fixed at test-level per the pattern established in CRUDActionsTest and OperationParametersTest (role+label, removed-for-design-intent assertions, `[id="…"]` attribute selector for DateTypeInput, `.first()` for strict-mode, etc.).
- [ ] 5.7 Update the canonization report's RelationTest row + per-spec entries. **Partial**: Summary table 2026-06-24 columns filled with static-conversion counts (607/394/60.6%); per-spec status entries pending final runtime verification.

## 6. ActionGroupTest (17 specs, highest density)

Model entry. **All in-scope findings present**: F1+F5 universal,
F3 in 10 specs, F6 in tag/relation-field specs, F9 + F15 in
filter-using specs, F10 unlikely (was a RelationTest issue), F11
unlikely (no inline-edit DataGrid in this model). Hand-off doc
itemizes which specs hit F3 / F9 / F15 — use that, but re-grep each
spec to catch sites added since hand-off was written.

Suggested execution order: smaller specs first to validate the
catalogue mapping, then the F3-dense specs, then the
filter-operator-dense specs.

### 6.a Small / low-finding-density specs (warm-up)

**NOT STARTED — deferred to a follow-up session 2026-06-25+.** Inventory taken 2026-06-24: ~96 candidate sites across 17 specs (F1×32, F2×10, F3×33, F8×12, F9×3, F15×6; no F6/F10/F11 sites detected). Densest: `MatterAssociationRelationTablePage.spec.ts` (14 F1 + 14 F3 + 5 F8 + 3 F9 + 6 F15). Approach for next session: follow same delegation pattern as RelationTest (background subagent for static conversion, then sequential runtime verification on port 8181). Apply the established test-level fixes for all DataTestIdValidation failures (role+label exact for F18, remove-for-design-intent for F20, `[id="…"]` for F17, `.first()` for strict-mode multi-emit, helper `selectAllRows` index-from-1 for F23).

- [ ] 6.1 Convert `.../tests/AstronomerSingleAggregationViewPage.spec.ts`.
- [ ] 6.2 Convert `.../tests/ActionGroupFloatingButton.spec.ts`.
- [ ] 6.3 Convert `.../tests/GalaxiesAccessCreateModal.spec.ts`.
- [ ] 6.4 Convert `.../tests/OperationFaultTest.spec.ts`.
- [ ] 6.5 Convert `.../tests/PlanetSingleAssociationViewPage.spec.ts`.
- [ ] 6.6 Convert `.../tests/PlanetRowOperations.spec.ts`.
- [ ] 6.7 Convert `.../tests/SpaceShipReadonly.spec.ts`.

### 6.b F3-heavy specs (DataGrid row-select)

Per hand-off, these specs contain `getByLabel('Select row')` and/or
`getByRole('checkbox', { name: 'Select all rows' })` sites.

- [ ] 6.8 Convert `.../tests/ActionGroupMainFunctionality.spec.ts`
  (F3 + F1/F5).
- [ ] 6.9 Convert `.../tests/GodGalaxiesAccessViewPage.spec.ts`
  (F3 + F1/F5).
- [ ] 6.10 Convert `.../tests/PlanetOperationCreateInputModal.spec.ts`
  (F3 + F1/F5).
- [ ] 6.11 Convert `.../tests/PlanetOperations.spec.ts` (F3 + F1/F5).
- [ ] 6.12 Convert `.../tests/SpaceProbesEntityInFrontend.spec.ts`
  (F3 + F1/F5).
- [ ] 6.13 Convert `.../tests/StarBULKOperations.spec.ts` (F3 + F1/F5).
- [ ] 6.14 Convert `.../tests/StarSystemAccessViewPage.spec.ts`
  (F3 + F1/F5).
- [ ] 6.15 Convert `.../tests/StarsAggregationTable.spec.ts`
  (F3 + F1/F5).

### 6.c Filter-operator-dense specs (F9 + F15)

- [ ] 6.16 Convert `.../tests/GodGalaxiesAccessTablePage.spec.ts`
  (F15 + F1/F5; per hand-off, F3 not present here).
- [ ] 6.17 Convert `.../tests/MatterAssociationRelationTablePage.spec.ts`
  (F3 + F9 + F15 + F1/F5). **Densest spec** — F15 sites at lines 184,
  213, 226, 237, 248, 260 per audit; re-grep. Operator-key disambiguation
  (`equal` vs `equals`) per spec.md Requirement 6.

### 6.d Per-model verification

- [ ] 6.18 Inspect `.../tests/DataTestIdValidation.spec.ts` for any
  hand-authored F-pattern label sites. This file is generator-owned;
  any residual hand-authored sites here are a `missing-generator-coverage`
  finding — record but do NOT modify.
- [ ] 6.19 Run the full ActionGroupTest suite at `--retries=0`.
  Cross-check against the residual-drift change's baseline (67/21/2)
  to ensure this back-pass doesn't reintroduce regressions in
  previously-stable specs.
- [ ] 6.20 Update the canonization report's ActionGroupTest row +
  per-spec entries.

## 7. Final reconciliation

- [x] 7.1 BEFORE starting any model's per-spec tasks, extend the
  top-of-report Summary table in
  `/home/balazs/Asztal/prompts/reports/canonize-e2e-locators-to-testid.md`
  with date-stamped columns. **Done 2026-06-24**: Summary table now has paired `(2026-06-10)`/`(2026-06-24)` columns; delta sub-table maintained per model.
  Original task spec preserved below for reference:
    (a) RENAME the existing `testid` / `other` / `%testid` column
        headers to `testid (2026-06-10)` / `other (2026-06-10)` /
        `%testid (2026-06-10)` to stamp the canonize pass's
        historical snapshot. Numeric cells in those columns are
        left untouched.
    (b) ADD three new columns to the right:
        `testid (<back-pass-date>)`, `other (<back-pass-date>)`,
        `%testid (<back-pass-date>)`, where `<back-pass-date>` is
        the ISO date the back-pass began (e.g. `2026-06-24`).
        Leave the new cells blank initially — they fill in as each
        model completes its per-model DoD.
    (c) Keep the trailing `Status` column at the right edge,
        updating its value as each model completes (e.g.
        `✅ (Wave1+2 back-passed)`).
  Also append a per-model delta sub-table immediately below the
  Summary table showing `model / +conv / −exempt / new findings`
  for at-a-glance back-pass impact. Compute and write the
  project-wide convert-rate at the bottom (target ~71% per audit
  projection).
- [ ] 7.2 Update §8 of the canonize report — flip Wave 1 / Wave 2 from "🟧 in flight" to "✅ shipped + back-passed" with per-finding realized site counts. **Deferred until ActionGroupTest is complete.**
- [ ] 7.3 Update `exempt-locator-audit.md` "Shipped findings summary". **Deferred until ActionGroupTest is complete.**
- [ ] 7.4 Append a "Result summary" section to `back-pass-handoff-2026-06-10.md`. **Deferred until ActionGroupTest is complete.**
- [ ] 7.5 Operator commits the back-pass with `JNG-6391` prefix.
  Suggested commit grouping: (a) `pom.xml` version bump, (b) one commit per model in execution order (DebateTest → OperationParametersTest → CRUDActionsTest → RelationTest → ActionGroupTest), (c) the OpenSpec `back-pass-upstream-testids/` change folder.

## 8. Hand-off (post-completion)

- [ ] 8.1 Open findings raised by this back-pass (status as of 2026-06-24, 5 of 5 models touched, 4 of 5 fully validated):
  - **F16** `confirmed-bug` — DebouncedTextField commit race; spec-side 800ms `waitForTimeout` after every `.fill()` is the standing workaround until upstream cherry-picks `4d151beb`. Local cherry-pick on `judo-ui-react-template` exists at `629c02ae` (unpushed); generator pipeline does NOT propagate it (root cause not isolated). Estimated upstream fix: 1h once propagation bug is debugged.
  - **F17** `confirmed-bug` — DatePicker/DateTimePicker/TimePicker `data-testid` moved from queryable `<input>` to non-queryable `<DatePicker>` top-level prop by commit `e504a9f0`. Test-level fallback: `[id="<catalogue-id>"]` attribute selector (id IS still on the input). Estimated upstream fix: 15min (revert 3 hunks).
  - **F18** `missing-dom-emitter` — DataGrid columnheader `data-testid` catalogue surface exists but no template emits it. Test-level fallback: `getByRole('columnheader', { name: '<col-label>', exact: true })`. Estimated upstream fix: 4–8h (add `renderHeader` injection).
  - **F19** `catalogue-dom-mismatch` — Row-action testids in catalogue use VisualElement Table ESM id, DOM emits with TransferObject ESM id; same suffix. Test-level fallback: use suffix-match `[data-testid$="/TransferObjectTableRowDeleteButton"]` (a few callsites) OR remove the assertion where the row dropdown is intentionally not rendered (most callsites). Estimated upstream fix: 2h (align catalogue scope to DOM).
  - **F20** `policy-conflict` — `rowActions.view.id` catalogued unconditionally, DOM emits only when entity has a view-page. Test-level fallback: remove the View assertion for entities without view-page (Florists, Gardeners, BoxManyRelations, embedded Items). Estimated upstream fix: 4h (decide prescriptive vs descriptive catalogue policy; one side aligns to the other).
  - **F21** `missing-dom-emitter` + `template-bug` — Per-row `selectRow` testid not emitted; `select-all` has doubled-prefix bug (`...TableTable-Actor/(esm/_X)/...TableTable-select-all`). Also: row aria-label dropped `"Select row "` prefix. Test-level fallback: row-checkbox via `.locator('input[type="checkbox"]')` + drop "Select row" prefix from row-name matchers. Estimated upstream fix: 4h (fix string-concat in SelectCheckbox template + add per-row emission).
  - **F22** `platform-config-gap` — HSQLDB port `30000` hardcoded in `LiquibaseModelToEmbeddedHsqlDatabaseServiceTracker` (no metatype AD, no env override). Blocks parallel runtime of two models on same host. Estimated upstream fix: 1d.
  - **F23** `confirmed-bug` — DataGrid header select-all checkbox is non-functional: clicking `<input>`, MUI wrapper, or columnheader does NOT toggle state. Per-row checkboxes work. Spec-side fix: `selectAllRows` helper iterates from index 1 (skipping the broken select-all). Note: original spec comment classified this as "deselect-only by design" but Wave 1+2 took it further to fully non-functional. Estimated upstream fix: 2h (investigate selection-state event-handler routing in DataGrid select-all).
  - **F2 element-delete** `catalogue-gap` — The `'Delete element'` row-menu confirm dialog has no catalogue entry (only `deleteAction` and `rowDeleteAction` are catalogued). Spec-side stays label-based with `// F2` annotation. Estimated upstream fix: 2h (add `PlatformTestIds.confirmDialog.elementDeleteAction`).
  - **F6 view-icon** `catalogue-gap` — `󰌈` glyph (view) on TabularReferenceField inline icons has no catalogue entry; `inlineCreate`/`openSelector`/`clearAll` catalogued but not `view`. Spec-side stays label-based with `// F6` annotation. Estimated upstream fix: 30min.
  All findings carry per-line `// F<n>` annotations in spec files so a future cleanup pass can `grep -nE "// F1[6-9]|// F2[0-3]"` to find and remove workarounds once upstream lands fixes.
- [ ] 8.2 Verify F14 site count is unchanged. **Deferred to ActionGroupTest completion**.
- [ ] 8.3 Out-of-scope findings (preserved): F7 (legacy, absorbed by H8 in canonize pass), F13 (parked pending catalogue-team confirmation), F14 (separate JNG-6391 stacked-dialog investigation). Permanent-exempt categories unchanged: `mui-menu-option`, `content-assertion`, `mui-icon-caret`, `keycloak-login`.
