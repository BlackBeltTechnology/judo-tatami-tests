## Why

The driving change `canonize-e2e-locators-to-testid` (committed as
`905d9355` on `feature/JNG-6391_Test_Data-TestId`) completed Pass 1/2/3
across all 31 hand-authored Playwright specs in 5 in-scope models. It
left **15 findings (F1–F15)** for cases where conversion was blocked by
upstream catalogue or DOM gaps. The catalogue contract requires
`getByTestId` whenever the catalogue exposes an entry; these findings
were the bounded set of "catalogue does not yet expose it" sites that
stayed label-based as `// F<n>` annotated exemptions.

Two upstream waves landed on 2026-06-10 closing 7 of those findings:

| Wave | Findings closed | DOM repo (`judo-ui-react-template`) | Catalogue repo (`judo-ui-e2e-template`) |
|---|---|---|---|
| W1 | F2, F4, F8 (catalogue gaps) | n/a (DOM already had hardcoded testids) | tag `1.0.0.20260610_142822_49c39dd6…` |
| W1 | F11 (reclassified Class I catalogue-only) | n/a | same tag |
| W1 | F10 (duplicate-DOM dedup) | tag `1.0.0.20260610_142815_253c400b…` | n/a |
| W2 | F1+F5 (sidebar nav + actor-menu ops) | same react tag | same e2e tag |
| W2 | F3 (DataGrid row-select / header-select) | same | same |
| W2 | F6 (TabularReferenceField inline icons) | same | same |
| W2 | F9+F15 (filter dialog chrome + per-operator MenuItems) | same | same |

Root `pom.xml` was bumped to the new template tags. All 5 actors'
`VisualElementIds.ts` files were regenerated and verified to contain
the new top-level exports (`Sidebar`, `ActorMenu`, `PlatformTestIds`)
plus the new per-table leaves (`selectActions`, `fieldActions`,
`editActions`, `addNewFilter`).

What remains is the **spec back-pass**: apply Pass 1/2/3 from the
parent change to each affected spec, converting the label-based
sites that were previously `// F<n>` exemptions to `getByTestId(...)`
calls referencing the newly-published catalogue paths. ~653 label sites
become convertible across 5 models. The hand-off document at
`/home/balazs/Asztal/prompts/reports/back-pass-handoff-2026-06-10.md`
itemizes the per-finding site lists and replacement patterns.

This change executes that back-pass under a single OpenSpec scope so
the convert-rate moves from ~50.5% toward the audit's projected ~71%
ceiling and so the `e2e-locator-convention` contract is enforced
against the new catalogue surface.

## What Changes

- **Convert F11 sites** (MUI DataGrid inline-edit row controls)
  in `RelationTest/InlineEditTest.spec.ts` from
  `getByLabel('Save'|'Edit'|'Undo / Cancel')` to
  `getByTestId(<Table>.editActions.{save|edit|cancel}.id)`.
- **Convert F3 sites** (DataGrid row/header select checkboxes) across
  the 10 ActionGroupTest specs identified by the hand-off, from
  `getByLabel('Select row')` / `getByRole('checkbox', { name: 'Select row'|'Select all rows' })`
  to `getByTestId(<Table>.selectActions.selectAll.id)` (header) and
  `` getByTestId(`${<Table>.selectActions.selectRow.idPrefix}${rowId}`) `` (per-row).
- **Convert F1+F5 sites** (sidebar nav + actor-menu ops) across every
  spec in all 5 models, from
  `getByRole('button', { name: '<icon> <EntityName>' })` to
  `getByTestId(Sidebar.navItems.<key>.id)` (page-nav) and
  `getByTestId(ActorMenu.operations.<key>.id)` (operations). The
  per-actor numeric-suffix key (e.g. `accessTablePage`, `accessTablePage2`,
  …) SHALL be resolved via the catalogue's `label` field.
- **Convert F6 sites** (TabularReferenceField inline icons `󱪪` / `󰈈` /
  `󰌷` / `󰠷`) wherever a relation-field container hosts them, from
  `<fieldTestId>.getByRole('button', { name: '<glyph>' })` to
  `getByTestId(<Table>.fieldActions.{inlineCreate|openSelector|clearAll}.id)`.
- **Convert F9 sites** (Add new filter button) from
  `getByRole('button', { name: 'Add new filter' })` to
  `getByTestId(<Filter>.addNewFilter)`.
- **Convert F15 sites** (filter operator MenuItems) from
  `getByRole('option', { name: 'Not equals'|'Less than'|… })` to
  `getByTestId(PlatformTestIds.filterDialog.operators.{notEqual|lessThan|…}.id)`.
  Operator-name disambiguation (`equal` vs `equals`, `notEqual` vs
  `notEquals`) SHALL follow column type per the hand-off doc.
- **Convert F2 sites** (delete-confirm `'Yes'`/`'No'` buttons) from
  `getByRole('button', { name: 'Yes' })` to
  `getByTestId(PlatformTestIds.confirmDialog.{deleteAction|rowDeleteAction}.{confirm|cancel}.id)`.
  Wave 1's `expose-platform-constant-testids` shipped this surface; the
  catalogue keys are at `PlatformTestIds.confirmDialog` in every actor's
  `VisualElementIds.ts`.
- **Convert F4 sites** (tab-bar group tabs) from
  `getByRole('tab', { name: '<groupLabel>' })` (originally annotated
  `// F4`) back to `getByTestId(<view>.tabBar.<group>.tab.id)`. Wave 1
  corrected the catalogue suffix so the testids now match the DOM
  (`GroupTab-tab`).
- **Convert F8 sites** (bulk-op Execute confirm) from
  `getByRole('button', { name: /Execute Operation/ })` (originally
  annotated `// F8`) to `getByTestId(PlatformTestIds.bulkOpDialog.execute.id)`.
  Wave 1 exposed the hardcoded `use-crud-dialog-execute` testid as a
  catalogue constant.
- **Revert F10 reversions** in `CrudActionsOnSingleAndManyRelationsTest.spec.ts`
  back to `getByTestId(<Table>.toolbarActions.create.id)`. The duplicate
  is gone in DOM; strict-mode no longer trips.
- **Apply F16 spec-side workaround** (see Requirement on F16 in `specs/e2e-locator-convention/spec.md`) — insert
  `await page.waitForTimeout(800)` immediately after every `.fill(value)`
  call that precedes a form submit in the same test. F16 is a new
  finding discovered during DebateTest Pass 3: the Wave 1+2
  `judo-ui-react-template` tag (`253c400b`) regressed the
  DebouncedTextField commit timing such that `.fill()` values are not
  propagated to React form state before a subsequent submit click,
  causing backend `400 MISSING_REQUIRED_ATTRIBUTE` errors. 800ms
  empirically exceeds the debounce commit window across all forms
  observed (probe10 verification on DebateTest). This is a SPEC-SIDE
  PATCH for an upstream regression and is mandatory for any spec whose
  Pass 3 would otherwise fail on backend validation. Removal of these
  waits is tracked as a follow-up cleanup change once the upstream fix
  lands.
- **Each spec follows Pass 1/2/3** from the parent change's per-task
  Definition of Done. Convert one spec at a time, verify against the
  running local stack at `--retries=0`, then move on.
- **Findings still possible**: a converted `getByTestId(<id>)` that
  fails at runtime SHALL be recorded as a `missing-dom-testid` or
  `duplicate-dom-testid` finding per the existing contract (Wave 1/2
  closed catalogue gaps, but DOM emission still depends on the
  regeneration pipeline). Such findings are appended to the back-pass
  section of the parent canonization report.
  - **F16** (the DebouncedTextField commit race) is already recorded
    and tracked; the 800ms workaround is the standing remediation
    until the upstream fix ships.
  - **F16 cherry-pick attempt (2026-06-24, abandoned)**: cherry-picked
    upstream commit `4d151beb` ("DebouncedTextField: flush pending
    debounce on blur", originally on `feature/JNG-6393_…`) onto
    `feature/JNG-6391_Test_Data-TestId` as `629c02ae`, installed as
    `1.0.0-SNAPSHOT`, and pointed `pom.xml` at the SNAPSHOT. The
    cherry-pick is verifiably present in the jar's `.hbs` template,
    yet the regenerated `DebouncedTextField.tsx` does NOT contain
    `handleBlur` after rebuild (even with the target file deleted to
    force regen). Some step after the generator reverts the file.
    Root cause not isolated; `pom.xml` reverted to the Wave 1+2 tag
    and the 800ms workaround remains in force. See §F16 in the
    canonization report for the full diagnosis trace.
- **Reports updated** on completion:
  - `/home/balazs/Asztal/prompts/reports/canonize-e2e-locators-to-testid.md`
    §8 — change Wave 1 / Wave 2 rows from "🟧 in flight" to
    "✅ shipped + back-passed" with per-spec conversion counts.
  - `/home/balazs/Asztal/prompts/reports/exempt-locator-audit.md`
    "Shipped findings summary" — add F1/F3/F5/F6/F9/F10/F11/F15 rows
    once back-pass completes.
  - `/home/balazs/Asztal/prompts/reports/back-pass-handoff-2026-06-10.md`
    — append a "Result summary" section at the bottom.
- **Out of scope**:
  - F7 (legacy, largely absorbed by H8 already applied in canonization).
  - F12 (rescinded — H10' supersedes).
  - F13 (`partial-rescind`, parked pending catalogue-team confirmation).
  - F14 (`getByTestId().click()` no-op in stacked dialogs — JNG-6391
    DebouncedTextField race; not a catalogue issue, separate
    investigation in `judo-ui-react-template`).
  - Permanent-exempt categories (`mui-menu-option`, `content-assertion`,
    `mui-icon-caret`, `keycloak-login`).
  - `ApplicationSelectionTest`, `CardsAndLabelsTest`,
    `SimpleOrderManagement`, `Sandbox` (same out-of-scope set as
    parent change).
  - Any `helpers/*.ts` / `DataTestIdValidation.spec.ts` /
    generated-frontend / generator code (same read-only set).

## Capabilities

### Modified Capabilities

None. The `e2e-locator-convention` capability introduced by
`canonize-e2e-locators-to-testid` already mandates the testid-first
locator strategy and already defines the `missing-dom-testid` /
`duplicate-dom-testid` finding classes. This change is purely
enforcement of that existing contract against the new catalogue
surface published by Wave 1+2; no requirement text needs to change.

The platform-side testid contracts under `data-testid-validation`,
`testid-action-buttons`, `testid-row-actions`,
`testid-association-table-actions`, etc. are also unchanged — they
were authored against the catalogue's expected surface, which Wave
1+2 brought the actual catalogue closer to.

## Impact

**Affected code (write):**

- `models/RelationTest/application/e2e/relation_test__actor/playwright/tests/InlineEditTest.spec.ts` (F11)
- `models/RelationTest/application/e2e/relation_test__actor/playwright/tests/CrudActionsOnSingleAndManyRelationsTest.spec.ts` (F9, F10)
- `models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright/tests/`
  - `DataTestIdValidation.spec.ts` (F3 — verify hand-off note; this file is otherwise generator-owned and read-only, so any change is a finding signal not a code edit) — **investigate, do not modify**
  - `GodGalaxiesAccessViewPage.spec.ts` (F3)
  - `StarBULKOperations.spec.ts` (F3)
  - `PlanetOperationCreateInputModal.spec.ts` (F3)
  - `PlanetOperations.spec.ts` (F3)
  - `StarsAggregationTable.spec.ts` (F3)
  - `ActionGroupMainFunctionality.spec.ts` (F3)
  - `SpaceProbesEntityInFrontend.spec.ts` (F3)
  - `MatterAssociationRelationTablePage.spec.ts` (F3, F9, F15)
  - `StarSystemAccessViewPage.spec.ts` (F3)
  - `GodGalaxiesAccessTablePage.spec.ts` (F15)
- F1+F5 + F6: cross-model — grep-driven across every spec in all 5
  models. See `tasks.md` for the per-model conversion order.
- `pom.xml` (already modified, uncommitted; bumps the two template
  versions to the Wave 1+2 tags). This change commits that bump.

**Affected code (read-only / not modified):**

- All `helpers/*.ts` files in every actor.
- `DataTestIdValidation.spec.ts` in every model.
- All generated frontend / backend code.
- Generator pipeline modules.

**Test coverage impact:**

- No new tests, no removed tests, no changed assertions.
- Locator strategy is the only thing that changes within each test.
- Each spec is re-run at `--retries=0` against the live local stack
  and must pass (or fail only for `confirmed-bug` findings) before
  being considered done.

**Tracking artifacts (outside the repo):**

- `/home/balazs/Asztal/prompts/reports/canonize-e2e-locators-to-testid.md`
  is updated after the back-pass completes (§8 Wave 1+2 status flip,
  Summary table delta).
- `/home/balazs/Asztal/prompts/reports/exempt-locator-audit.md`
  "Shipped findings summary" table updated with the 8 closed findings.
- `/home/balazs/Asztal/prompts/reports/back-pass-handoff-2026-06-10.md`
  gains a final "Result summary" section.

**Dependencies:**

- `judo-ui-e2e-template` ≥ `1.0.0.20260610_142822_49c39dd6_feature_JNG_6391_Test_Data_TestId`
- `judo-ui-react-template` ≥ `1.0.0.20260610_142815_253c400b_feature_JNG_6391_Test_Data_TestId`

Both already pinned in `pom.xml`; the version bump is included in
this change's commit set.

**Risk:** Low per spec — same mechanical pattern as the parent
canonization change, with the additional safety that the catalogue
paths to convert TO are explicitly enumerated by the hand-off doc
(per finding × per spec). Main residual risks:

- **F3 per-row testid** depends on each row having a stable
  `__identifier`. Specs that previously used MUI row-index for
  `getByLabel('Select row')` may need a small refactor to capture
  that identifier; fallback is `page.locator('[data-testid^="…"]')`.
- **F6 `fieldActions` is emitted on EVERY Table** catalogue node
  (per the unconditional-emission policy in
  `expose-tabular-reference-field-actions-catalogue/design.md`).
  Non-relation-field Tables will fail-fast on those testids — same
  signal as a typo'd id and easy to triage.
- **F1 numeric-suffix keys** in ActionGroupTest god require matching
  the right `Sidebar.navItems.accessTablePage<N>` by its `label`
  field. The conversion tool SHALL read `label` from the catalogue
  before substituting.
- **F15 operator naming**: `equal` (numeric/string columns) vs
  `equals` (boolean/enum columns) yield different testid values
  (`filter-operator-equal` vs `filter-operator-equals`). The
  conversion SHALL select based on the owning column's type.
- **F10 `JNG-6393` commit** sits upstream of F10's fix on the
  react-template branch and removed `data-testid` from some
  Stack/Grid wrappers. Verify the F10 reversions don't reintroduce
  a locator that lost its testid.
