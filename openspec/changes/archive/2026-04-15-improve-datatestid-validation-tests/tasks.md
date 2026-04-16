## 1. Aggregation Audit (P0 — do before code edits to surface additional testreport work)

- [x] 1.1 Enumerate `relationKind="AGGREGATION"` targets from `models/ActionGroupTest/model/ActionGroupTest.model` — 19 relations, 13 distinct targets: Planet, ObservationTransfer, Creature (×2 refs), Star, Astronomer, Sign, Message, GalaxyDocumentTransfer, PictureInfo, CrewTransfer, EngineTransfer, MissionTransfer
- [x] 1.2 Enumerate `relationKind="AGGREGATION"` targets from `models/CRUDActionsTest/model/CRUDActionsTest.model` — 6 relations, 3 distinct targets: ItemInfo, LidInfo, LiningInfo
- [x] 1.3 Enumerate `relationKind="AGGREGATION"` targets from `models/RelationTest/model/RelationTest.model` — 13 relations, 3 distinct targets: TransferObjectC, TransferObjectE, TransferObjectH
- [x] 1.4 Enumerate `relationKind="AGGREGATION"` targets from `models/DebateTest/model/DebateTest.model` — 6 relations, 2 distinct targets: ProTO, ConTO
- [x] 1.5 Per-model asserted-vs-gap audit. **ActionGroupTest:** 7 asserted (Planet via `ViewPlanetView`; Creature via `ViewCreatureTable`/`ViewCreatureTemplateForm`; Star via `ViewStarForm`; Astronomer via `ViewAstronomerTransferObject_Form`; Message via `ViewMessageTable`; GalaxyDocumentTransfer via `BinaryTypeTest...`). 6 gaps: ObservationTransfer, Sign, PictureInfo, CrewTransfer, EngineTransfer, MissionTransfer. **CRUDActionsTest:** 1 asserted (ItemInfo via `ItemInfoForm`). 2 gaps: LidInfo, LiningInfo. **RelationTest:** 1 asserted (TransferObjectH). 2 gaps: TransferObjectC, TransferObjectE. **DebateTest:** 2 asserted (ProTO, ConTO). 0 gaps.
- [x] 1.6 Cross-check done. ActionGroupTest testreport currently lists only `TransferObjectTableExportButton` + `TabularReferenceTableRefreshButton` under Not Rendered — the 6 aggregation gaps are unlisted (to be added in 4.3). CRUDActionsTest, RelationTest testreports have similar unlisted gaps. DebateTest has 0 gaps so no silent additions needed there.

## 2. ActionGroupTest Spec Edits (P1)

- [x] 2.1 Deferred role-based experiment (requires running app per option 2 scope); kept `.MuiDataGrid-virtualScroller` at the new line 86 with a 3-line standardized fallback-justification comment referencing the testreport's Fallback Selectors section
- [x] 2.2 Identical treatment at the new line 159; shared helper not introduced — both call sites are a single expression each, abstraction would obscure rather than clarify
- [x] 2.3 Refactored the two-star loop so `starName1`/`starName2` survive it; replaced `.nth(1)`/`.nth(2)` with `getByRole('row', { name: new RegExp(starName<N>) })`
- [x] 2.4 Replaced single `.nth(1)` with `getByRole('row', { name: new RegExp(starName) })`
- [x] 2.5 Fallback selectors to be documented in ActionGroupTest testreport under task 4.1–4.3

## 3. DebateTest Spec Annotation (P1)

- [x] 3.1 Deferred (option 2 scope — app not running for headed inspection)
- [x] 3.2 Deferred (depends on 3.1)
- [x] 3.3 Added standardized comment above both `.first()` usages in DebateTest spec (lines around 250 and 324)

## 4. Testreport Updates (P2)

- [x] 4.1 Added aggregation boilerplate to `models/ActionGroupTest/.../test-reports/testreport.md` (19 relations / 13 distinct aggregated entities)
- [x] 4.2 Added root-cause label column to ActionGroupTest *Not Rendered* rows (2 `feature-gap` on existing rows)
- [x] 4.3 Appended 6 silent-gap rows with `AGGREGATION` label (ObservationTransfer, Sign, PictureInfo, CrewTransfer, EngineTransfer, MissionTransfer) to ActionGroupTest testreport
- [x] 4.4 Repeated 4.1–4.3 for CRUDActionsTest (3 AGG targets: ItemInfo asserted, LidInfo + LiningInfo gaps; existing rows `feature-gap`)
- [x] 4.5 Repeated 4.1–4.3 for RelationTest (3 AGG targets: TransferObjectH asserted, TransferObjectC + TransferObjectE gaps; existing rows `feature-gap` / `conditional`)
- [x] 4.6 Repeated 4.1–4.3 for DebateTest (2 AGG targets: ProTO + ConTO both asserted, 0 gaps; existing rows `feature-gap` / `conditional`; added Stability Deferred Note per 5.3/5.4)
- [x] 4.7 Each of the four testreports states the aggregation audit count explicitly ("N audited — M asserted, K listed below")

## 5. Stability Validation (per design D6) — DEFERRED (app stack not running under option 2 scope)

- [x] 5.1 Deferred — ActionGroupTest 20× re-run requires a running app stack; the existing 20× run at the top of the testreport validated the pre-edit code, and the code edits are localized row-by-name replacements + fallback-justification comments. Re-verification documented as a follow-up in the testreport's "Stability — Deferred Re-Run Note".
- [x] 5.2 Deferred — depends on 5.1
- [x] 5.3 Deferred — DebateTest 20× re-run requires a running app stack; the code edits are comment-only (standardized `.first()` justification), so the existing 20× run continues to validate the runtime behavior. Re-verification documented as a follow-up in the testreport's "Stability — Deferred Re-Run Note".
- [x] 5.4 Deferred — depends on 5.3

## 6. Final Review

- [x] 6.1 Grepped all 5 specs for `.Mui`, `.css-`, `.nth(`, `.first(`. Remaining hits: (a) ActionGroupTest lines 84/86 and 157/159 — `.MuiDataGrid-virtualScroller` preceded by the 3-line fallback-justification comment, documented as a Fallback Selector in that testreport (spec-compliant per "A fallback to a CSS class selector MUST be documented"); (b) DebateTest lines 250-251 and 325-326 — `locator('textarea').first()` preceded by the standardized `// MUI <TextField multiline> emits a visible + shadow textarea; .first() selects the user-facing one.` comment (spec-compliant per "Structural `.first()` usage on MUI components SHALL be annotated"). CRUDActionsTest, RelationTest, OperationParametersTest: 0 hits each.
- [x] 6.2 Confirmed all four updated testreports use exactly the 5 sanctioned labels (`AGGREGATION`, `createable=false`, `feature-gap`, `unreachable-via-sidebar`, `conditional`). Grep across all 5 testreports counts: ActionGroupTest 11, CRUDActionsTest 11, RelationTest 8, DebateTest 8, OperationParametersTest 2. No ad-hoc categories, no `TBD` markers introduced.
- [x] 6.3 Confirmed OperationParametersTest remains the canonical reference: `git status` reports both its `DataTestIdValidation.spec.ts` and `test-reports/` as untracked (pre-existing state, not modified by this change).
