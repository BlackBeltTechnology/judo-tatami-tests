## Why

ActionGroupTest's e2e suite had ~42 failing tests under the previously-pinned
`judo-ui-react-template` and `judo-ui-e2e-template` versions, dominated by a
"Cluster A" pattern that the prior bug-doc framed as a `DebouncedTextField`
debounce-window race in two-level nested forms (Galaxy → Star → Planet).
Empirical investigation during this change established that the debounce
race was **not** the actual root cause of the canonical Cluster A failure
mode. Two distinct issues drove the suite's brokenness:

1. The pinned template versions predated upstream MUI v8 / DOM-shape work
   on the `judo-ui-react-template` and `judo-ui-e2e-template` branches.
   The mismatch broke generic helper code paths (DatePicker handling,
   dialog-input disambiguation, deselect-all-rows, lazy cell timing).
2. The new React template renders `DebouncedTextField` with no accessible
   label when the i18n key resolves to `defaultValue: ''`. Tests that
   located inputs via `page.getByLabel('Name', { exact: true })` (and
   similar) silently matched **wrong elements** behind stacked dialogs, so
   `.fill()` typed into something else and the form submitted with an
   empty inner-relation object. The 400 the server then returned looked
   like a debounce race in traces; it was a locator-targeting bug.

The structural `onBlur` flush in `DebouncedTextField` (upstream
`judo-ui-react-template` commit `4d151beb`) is still beneficial for real
users who type-then-quickly-click without a Tab between, and is included
via the version bump. But it is **not** what fixed the e2e suite.

The full original diagnosis (now superseded on the locator-targeting axis)
lives at
`models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright/tests/test-reports/cluster-a-nested-form-state-bug.md`.

## What Changes

- Bump `judo-ui-react-template-version` in `pom.xml` to
  `1.0.0.20260427_150608_4d151beb_feature_JNG_6393_Same_test_data_ids_in_multiple_div`.
  Includes `DebouncedTextField` `onBlur` flush plus DOM-shape changes from
  the JNG-6393 line.
- Bump `judo-ui-e2e-template-version` in `pom.xml` to
  `1.0.0.20260428_104409_802f2a5d_feature_JNG_6391_Test_Data_TestId` so the
  regenerated `helpers/utils.ts` matches the new React DOM (segmented MUI
  v8 DatePicker, dialog-input filter, lazy-cell timeout, row-by-row
  deselect for the now-deselect-only "Select all rows" header).
- Regenerate model frontends and e2e helper files (15 frontends, 5 helpers)
  via the standard build pipeline.
- Apply test-side locator fixes to specs whose `getByLabel(...)` calls
  silently target wrong elements when the form's i18n label resolves to
  `defaultValue: ''`. The fix pattern is dialog-scope + stable
  `data-testid` (or `input[name="..."]`) instead of label-text matching.
  Affected specs (Class A in the residual analysis): `PlanetOperations`
  (already done in this change), `MatterAssociationRelationTablePage`,
  `StarsAggregationTable`, `PlanetOperationCreateInputModal`,
  `PlanetSingleAssociationViewPage`, `GodGalaxiesAccessViewPage`.
- Apply DatePicker-helper fix to specs that assert directly via
  `getByPlaceholder('MM/DD/YYYY')` instead of going through the helper's
  segmented-DatePicker reader. Affected: `SpaceProbesEntityInFrontend`,
  `SpaceShipReadonly` (Class B in the residual analysis).
- Investigate and fix Class C / Class D residuals as far as is mechanical
  (filter / sort / aggregation paths, and operation-input modal flows).
- Update
  `models/ActionGroupTest/.../test-reports/cluster-a-nested-form-state-bug.md`
  to reflect the corrected diagnosis (locator-targeting, not debounce).
- Add a sibling resolution report
  `cluster-a-resolution-report.md` capturing the pass-count delta from the
  full-suite run (baseline 42 failed / 46 passed / 2 skipped at retries=4
  → post-fix figures captured at retries=0).

This change does **not** modify any source under `judo-ui-react-template`
or `judo-ui-e2e-template`. The upstream commits already exist and are
consumed via the version bumps.

## Capabilities

### New Capabilities
- `actiongroup-nested-form-stability`: Captures the requirements for the
  ActionGroupTest e2e suite to reach a clean baseline under the bumped
  upstream template versions. Includes the joint version-pin requirement,
  the dialog-scoped + testid locator pattern for fields whose i18n label
  resolves to empty, the helper-based DatePicker assertion pattern, and
  the single-pass full-suite acceptance gate.

### Modified Capabilities
None. No existing spec under `openspec/specs/` describes the e2e
locator-targeting contract or the upstream template-version pin policy.

## Impact

**Code**
- `pom.xml` — two property bumps (`judo-ui-react-template-version`,
  `judo-ui-e2e-template-version`).
- 15 regenerated
  `models/*/application/frontend-react/.../src/components/widgets/DebouncedTextField.tsx`
  files (auto-produced).
- 5 regenerated `models/*/application/e2e/.../playwright/helpers/utils.ts`
  files (auto-produced).
- ~6 hand-edited test specs under
  `models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright/tests/`
  for Class A locator fixes (one already applied: `PlanetOperations.spec.ts`).
- ~2 hand-edited test specs for Class B DatePicker helper migration.
- `models/ActionGroupTest/.../test-reports/cluster-a-nested-form-state-bug.md`
  — diagnosis correction.
- New `models/ActionGroupTest/.../test-reports/cluster-a-resolution-report.md`
  — single-pass pass-count delta.

**Dependencies**
- Both upstream template snapshots already published to JudoNG Nexus:
  - React: `1.0.0.20260427_150608_4d151beb_feature_JNG_6393_Same_test_data_ids_in_multiple_div`
  - E2E: `1.0.0.20260428_104409_802f2a5d_feature_JNG_6391_Test_Data_TestId`

**APIs / breaking changes**
- None. The `onBlur` flush in `DebouncedTextField` is a strict superset of
  prior behavior. Test-side locator changes are entirely within tatami-tests.

**Test coverage**
- Net positive. Baseline 42 failed → expected ≤5 failed after Class A + B
  fixes (Class C / D residuals categorized in the resolution report and
  flagged as out-of-scope follow-up if not mechanically fixable). No tests
  are removed or weakened.

**Risk**
- Medium. The investigation already burned through the original debounce
  hypothesis before landing on the locator one. Remaining residuals (Class
  C: number filter / sort, Class D: operation modal flows) may require
  further investigation that this change explicitly time-boxes. If a
  residual cannot be mechanically fixed, it is documented in the
  resolution report and called out as a follow-up change.

**Acceptance gate (relaxed from earlier draft)**
- Single-pass full-suite run at retries=0 on
  `models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright`
  with **0 failures attributable to Class A or Class B**. Class C / D
  residuals that remain are itemized in the resolution report. The 20×
  stability gate in the original draft is dropped: 90 tests × 20 = 1800
  executions is a 4+ hour run for a single model, prohibitive given the
  scope already in flight.
