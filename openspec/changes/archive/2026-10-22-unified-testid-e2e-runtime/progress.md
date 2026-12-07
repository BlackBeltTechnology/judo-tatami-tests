# JNG-6411 — progress and PR summary

Derived from the committed diffs on `feature/JNG-6411_Unify_data_testId_contract` in five
repositories. Every count in the migration table is reproducible with
`scripts/verify-no-legacy-locators.sh`; every live result was produced with `--retries=0`.

## 1. Spec migration status

**25 of 43 spec files are on the canonical grammar; 18 remain.**

A spec counts as migrated when it addresses the UI only through modeled identities and the
generated helpers. The 18 remaining files are exactly the 18 that still import
`helpers/utils.ts`, the legacy locator layer that is deleted with the last of them.

| Model | Specs | Migrated | Remaining | Notes |
| --- | --- | --- | --- | --- |
| RelationTest | 13 | 13 | 0 | pilot model, complete — 66 passed live |
| CRUDActionsTest | 2 | 2 | 0 | 2 passed, 2 skipped (1 JNG-5777, 1 blocked by 5.3a.10 family) |
| ActionGroupTest | 19 | 8 | 11 | `PlanetBulkOperations` replaces deleted `StarBULKOperations`; runtime migrated set 20 passed, 4 skipped |
| OperationParametersTest | 7 | 3 | 4 | harness generated this round |
| DebateTest | 1 | 0 | 1 | not started |
| **Total** | **43** | **25** | **18** | |

Of the 25 migrated, 18 have **zero** legacy hits and 7 keep a bounded residual: a positional
fallback where the model itself offers no identity (RelationTest ×6, `FlowersRowOperations` ×1).

**Legacy locator inventory:** the current ActionGroupTest measurement is **1193 hits** after
removing `StarBULKOperations.spec.ts`; it included 32 legacy hits. Re-run the repo-wide inventory
when the remaining model migrations resume. Earlier notes quoting "1216 → 1202" were
**ActionGroupTest-scoped**, not repo-wide.

### Remaining 18, in the order they should be taken

1. `ActionGroupMainFunctionality` (15 hits, in progress — 5 of 7 cases already moved into
   `GalaxyAttributesAndSingleRelation`, 2 blocked by 5.3a.10)
2. ActionGroupTest, by ascending size: `GodGalaxiesAccessViewPage` (27),
   `PlanetSingleAssociationViewPage` (39), `PlanetRowOperations`
   (54), `OperationFaultTest` (60), `SpaceProbesEntityInFrontend` (61),
   `StarSystemAccessViewPage` (69), `PlanetOperationCreateInputModal` (86),
   `StarsAggregationTable` (91), `PlanetOperations` (112),
   `MatterAssociationRelationTablePage` (186), `SpaceShipReadonly` (254)
3. OperationParametersTest: `FloristsOperations` (42), `FloristsRowOperations` (42),
   `GardenerOperations` (60), `GardenerRowOperations` (64)
4. DebateTest: `DebateTest` (126)

## 2. What the committed diffs change

### judo-frontend-runtime (PR #69) — 6 commits, ~1105 insertions

| Commit | Change |
| --- | --- |
| `a46a28e` | Enum option addressed by member value; a table forwards the caller's refresh into row-action context; a selector page separates the Add/Set variant from the operation-input variant; the dialog host passes the eager parent transfer and relation name. |
| `81fbd59` | An operation button takes its role from the modeled operation name — several operations on one row previously shared one test ID. |
| `d1dc4b2` | Date/datetime/time fields drop MUI X's sectioned structure so `::input` is the real editor; a checkbox names its inner `input[type=checkbox]`. |
| `3fc7da1` | Decimal scale read from the modeled data type — decimals could not be entered at all (`2.34` → `2`). |
| `1acded7` | An eager relation create stays staged instead of being discarded by a refresh, and its selector is dismissed; a staged temporal value is formatted by its column type. |
| `6981339` | Temporal values serialized by modeled type: the registry is derived from the loaded model, keyed by simple name too, with a type hint for transfers that carry no `__entityType`. |

### judo-ui-react-template (PR #604) — 2 commits

`822a1642` maps `openaddselector` to `set` and gives an operation button its modeled name, both
mirroring `@judo/test-ids`. `f4c258c0` applies the same date and checkbox input fixes as the
runtime, keeping one spec runnable against either engine.

### judo-esm-fullstack-project-template (PR #173) — 1 commit

`d713e65` drops the `_runtime` context-path namespace, whose premise was withdrawn once the
generator started rejecting `frontendType=react,runtime`. The runtime actor is served at
`/{model}/{actor}`, and `App.tsx` derives `modelSource` from `document.baseURI`.

### judo-ui-e2e-template (PR #48) — 0 commits this round

Its contract alignment was already committed as `f3ad3d0`; the working tree held nothing but
agent config.

### judo-tatami-tests (PR #287) — 6 commits, 51 files, +2362 / −1278

| Commit | Change |
| --- | --- |
| `87392003` | Runner consolidated into `scripts/`; `.deployment-state` makes switching implementations a re-invocation (react 2m28s, switch 2m00s, same-type re-run 48s); `SERVE_ONLY`; local template install. Three runner defects fixed: stop before rebuild, signal the process group, and accept a readiness 200 only from this run's process. `refute` replaces `! grep`, which `set -e` silently exempts. |
| `71122fec` | Filter-panel, selection-cell, column-header, enum-option and tab helpers; a shared debounce wait. |
| `43223871` | RelationTest migration finished — 66 passed. |
| `4dd91e36` | `AstronomerSingleAggregationViewPage` (2), `GalaxiesAccessCreateModal` (3), `GalaxyAttributesAndSingleRelation` (3 of 5). |
| `7f1dbedc` | OperationParametersTest harness generated with `.generator-ignore`. |
| `9cfa9bc9` | Per-model runtime workflow jobs; docs and OpenSpec artifacts. |

## 3. Verification behind these commits

- Unit: touched runtime packages **3565 passed** (test-ids 129, actions 861, components 1655,
  app-shell 595, codegen 325); react template 58; esm template context-path matrix.
- Live, `--retries=0`: RelationTest **66 passed**; CRUDActionsTest **2 passed / 2 skipped**;
  ActionGroupTest **8 passed / 2 blocked**.
- Contract scripts: runner ✓ · workflow ✓ · generated harness ✓ · `openspec validate --strict` ✓.
- Caveat: `packages/model-parser` reports 13 failures under `pnpm -r test`. They are
  performance-threshold assertions (e.g. 151 ms against a 150 ms budget) on a loaded machine;
  that package is untouched by this branch.

## 4. Open items

- **5.3a.10 (diagnosed, unfixed):** replacing an aggregated single relation makes the owner's
  save fail with HTTP 500 — `On association there can be any attribute / reference inside the
  payload`. The staged replacement is embedded in the owner's update payload instead of being
  persisted first. Fixing it means deciding eager semantics for aggregations, which affects
  every eager link and table.
- **JNG-5777** skips preserved in RelationTest and CRUDActionsTest.
- 18 specs and the five `utils.ts` copies remain, per the table above.
