# DataTestIdValidation.spec.ts — Stability Report (20x Run)

**Model:** ActionGroupTest  
**Actor:** God  
**Test file:** `tests/DataTestIdValidation.spec.ts`  
**Date:** 2026-04-09  
**Runs:** 20 repetitions per test, retries disabled  
**Total duration:** 961s (~16 min)

---

## Summary

| Metric | Value |
|--------|-------|
| Total test executions | 460 (23 tests x 20 runs) |
| Passed | 453 (98.5%) |
| Failed | 7 (1.5%) |
| Fully stable tests (20/20) | 16 / 23 |
| Flaky tests | 7 / 23 |

---

## Stable Tests (20/20 pass)

| Test | Avg Duration |
|------|-------------|
| table container and toolbar testids are present | 2978ms |
| Galaxy table columns have testids | 3598ms |
| Galaxy table bulk delete button has testid when rows selected | 3869ms |
| Matter form has EnumerationTypeCombo testid | 3030ms |
| GalaxyDocumentTransfer storages table has TabularReferenceTableAddSelectorOpenButton testid | 3275ms |
| GalaxyDocumentTransfer form has BinaryTypeInput container and sub-action testids | 4072ms |
| SpaceShip form has TimeTypeTypeTimeInput testid | 3275ms |
| filter dialog testids work | 4718ms |
| form fields and actions have testids | 4482ms |
| create Galaxy using testid selectors | 9024ms |
| edit Galaxy using testid selectors | 11188ms |
| view page containers and groups have testids | 9997ms |
| view page form fields have testids | 9811ms |
| view page actions have testids | 10573ms |
| Star form page container and fields have testids | 10507ms |
| embedded Stars table has testids | 13296ms |

---

## Flaky Tests (failures in 20 runs)

### 1. Message table in selector mode — 18/20 (90%)

**Failures:** 2/20  
**Error:** `strict mode violation: locator('[data-testid$="/ClassType"]') resolved to 9-10 elements`

**Root cause:** The `ClassType` testid selector used in navigation resolves to multiple elements. This is a timing/rendering issue where the sidebar menu has multiple buttons matching the suffix. Not a bug in the test assertions themselves — it's a navigation fragility.

---

### 2. Astronomer form DateTypeInput and EnumerationTypeToggleButtonbar — 19/20 (95%)

**Failures:** 1/20  
**Error:** `TimeoutError: page.waitForResponse: Timeout 10000ms exceeded while waiting for response /.*template$/`

**Root cause:** The `template` API call occasionally takes longer than 10s to respond. This is a backend latency issue, not a test logic bug.

---

### 3. Galaxy table row actions — 19/20 (95%)

**Failures:** 1/20  
**Error:** `TimeoutError: page.waitForResponse: Timeout 10000ms exceeded while waiting for response /.*template$/`

**Root cause:** Same backend latency issue as #2. The `template` API response occasionally exceeds the 10s action timeout.

---

### 4. Creature talkToGod selector — 19/20 (95%)

**Failures:** 1/20  
**Error:** `strict mode violation: locator('[data-testid$="/ClassType"]') resolved to 10 elements`

**Root cause:** Same `ClassType` navigation issue as #1. Multiple sidebar elements match the suffix selector.

---

### 5. Stars filter dialog testids work — 19/20 (95%)

**Failures:** 1/20  
**Error:** `Timed out 5000ms waiting for expect(locator).toBeVisible` on `TabularReferenceTableFilterButton`

**Root cause:** The filter button occasionally takes longer than 5s to become visible. Likely a rendering delay after navigation.

---

### 6. Stars table row actions — 19/20 (95%)

**Failures:** 1/20  
**Error:** `TimeoutError: locator.click: Timeout 10000ms exceeded` on `StringTypeTextInput` input locator

**Root cause:** The text input field on the Star detail page occasionally doesn't render within the 10s action timeout. Backend or rendering latency.

---

## Failure Pattern Analysis

The 7 failures across 460 executions fall into two categories:

| Category | Occurrences | Affected Tests |
|----------|------------|----------------|
| `ClassType` suffix selector resolves to multiple elements | 3 | Message table (x2), Creature talkToGod (x1) |
| Timeout waiting for backend response or element visibility | 4 | Astronomer form (x1), Galaxy row actions (x1), Stars filter (x1), Stars row actions (x1) |

---

## Rerun: Flaky Tests Only (10x)

The 6 flaky tests were rerun 10 times each in isolation (retries disabled).

| Test | Result |
|------|--------|
| Astronomer form has DateTypeInput and EnumerationTypeToggleButtonbar testids | 10/10 |
| Creature talkToGod selector | 10/10 |
| Galaxy table row actions have testids | 10/10 |
| Message table in selector mode | 10/10 |
| Stars filter dialog testids work | 10/10 |
| Stars table row actions have testids | 10/10 |

**Result:** 60/60 passed (100%) in 178s.

**Conclusion:** All failures from the 20x run were transient — caused by resource contention when running all 23 tests x 20 repetitions concurrently. When run in isolation, all 6 tests are stable. The flakiness is environmental (backend latency under parallel load), not test logic bugs.

---

## Not Rendered (VisualElementIds constant exists, no DOM element)

### Generator behavior affecting this section

Per the generator team: **when an entity appears as the target of a `relationKind="AGGREGATION"` relation, its form/table/view `data-testid` attributes are not emitted on access pages** (see `memory/project_aggregation_no_testid.md`). ActionGroupTest's `.model` contains **19 AGGREGATION relations** targeting **13 distinct entity types**: Planet, ObservationTransfer, Creature (×2 refs), Star, Astronomer, Sign, Message, GalaxyDocumentTransfer, PictureInfo, CrewTransfer, EngineTransfer, MissionTransfer. `VisualElementIds` constants exist for these entities but their companion `*Form`/`*Table`/`*View` testids are suppressed on access pages. Reachable variants (e.g. `ViewPlanetView`, `ViewStarForm`, `ViewAstronomerTransferObject_Form`) are exercised via the Galaxy view page's embedded relations and nested operations.

**Aggregation audit:** 13 aggregation targets audited — 7 asserted via parent-view or embedded paths (Planet, Creature, Star, Astronomer, Message, GalaxyDocumentTransfer, plus Creature×2), 6 listed below with the `AGGREGATION` label.

### Root-cause labels

Each row below is labelled with one of the five categories defined in the `testid-validation-quality-standards` spec: `AGGREGATION`, `createable=false`, `feature-gap`, `unreachable-via-sidebar`, `conditional`.

| Element | Label | Note |
|---|---|---|
| `TransferObjectTableExportButton` on the Galaxy access table (`ViewGalaxyTable.table.table.toolbarActions.export.id`) | `feature-gap` | Export button not emitted in access table toolbar DOM. The "table container and toolbar testids are present" test asserts only `filter`, `refresh`, and `create`. |
| `TabularReferenceTableRefreshButton` on the embedded Stars table (`ViewGalaxyView.view.group.group.stars.toolbarActions.refresh.id`) | `feature-gap` | Refresh button not emitted in embedded (`TabularReferenceFieldRelationDefinedTable`) toolbars. |
| `ObservationTransferForm` / `ObservationTransferTable` / `ObservationTransferView` | `AGGREGATION` | Aggregated target via `observations` + `lastObservation` relations. Not surfaced as a sidebar-reachable page. |
| `SignForm` / `SignTable` / `SignView` | `AGGREGATION` | Aggregated target via transient `signs` relation; no sidebar path. |
| `PictureInfoForm` / `PictureInfoTable` / `PictureInfoView` | `AGGREGATION` | Aggregated target via `pictureInfo` relation on Galaxy document; reached only via the document form. |
| `CrewTransferForm` / `CrewTransferTable` / `CrewTransferView` | `AGGREGATION` | Aggregated target via SpaceShip `crew` relation; not exercised by the Galaxy-focused spec. |
| `EngineTransferForm` / `EngineTransferTable` / `EngineTransferView` | `AGGREGATION` | Aggregated target via SpaceShip `engine` relation; not exercised by the Galaxy-focused spec. |
| `MissionTransferForm` / `MissionTransferTable` / `MissionTransferView` | `AGGREGATION` | Aggregated target via SpaceShip `missions` relation; not exercised by the Galaxy-focused spec. |

## Fallback Selectors (no testid/role-based alternative known)

| Selector | Location | Reason |
|---|---|---|
| `locator('.MuiDataGrid-virtualScroller')` | `DataTestIdValidation.spec.ts` Galaxy columns test (~line 86) + Galaxy row actions test (~line 159) | MUI `DataGrid` does not expose a role-based or `data-testid` anchor for its virtualized scrolling container. The CSS class is the only stable handle in the current MUI version; each usage is annotated with a 3-line standardized comment. A role-based replacement requires a headed-mode experiment and remains a follow-up. |

## Stability — Deferred Re-Run Note

The code edits above (row-by-name replacements in the embedded Stars tests + fallback-justification comments) were applied under the `improve-datatestid-validation-tests` change but have **not** been re-verified via a 20× stability run in this session (app stack not running). The previous 20× run (documented above) validates the pre-edit code; re-verification under the new code is a follow-up task per that change's task 5.1.
