## 1. Pin upstream template versions

- [x] 1.1 Bump `judo-ui-react-template-version` in `pom.xml` to
  `1.0.0.20260427_150608_4d151beb_feature_JNG_6393_Same_test_data_ids_in_multiple_div`
- [x] 1.2 Bump `judo-ui-e2e-template-version` in `pom.xml` to
  `1.0.0.20260428_104409_802f2a5d_feature_JNG_6391_Test_Data_TestId`
- [x] 1.3 Verify both snapshots are resolvable from JudoNG Nexus
  (no `1.0.0-SNAPSHOT` references)

## 2. Regenerate model frontends and e2e helpers

- [x] 2.1 `git restore models/` to clear any stale partial regen state
- [x] 2.2 Run `./full-build-parallel.sh` end-to-end with both new template
  versions
- [x] 2.3 Verify all 15 generated `DebouncedTextField.tsx` files contain
  the `onBlur` flush handler (`grep -lc onBlur ... | wc -l → 15`)
- [x] 2.4 Verify all 5 generated `helpers/utils.ts` files contain MUI v8
  DatePicker handling and the `.and(input, textarea)` filter

## 3. Apply test-side locator fixes (Class A)

- [x] 3.1 `PlanetOperations.spec.ts:prepareTest` — replace
  `getByLabel('Name', { exact: true })` for the Planet Name field with
  dialog-scoped `getByTestId('God/(esm/_QKK8wE7vEeycO-gUAWxcVg)/StringTypeTextInput').locator('input')`
- [x] 3.2 Update the inline comment to describe the i18n-empty-label
  root cause (replacing the prior debounce-race narrative)
- [x] 3.3 Smoke-test `PlanetOperations.spec.ts` at `--retries=0` — must
  pass 4/4

## 4. Apply test-side restructure fixes (Class E)

- [x] 4.1 `StarsAggregationTable.spec.ts:122` — change
  `ViewStarView.planets._id` to `ViewStarView.view.planets._id` to
  match the new `VisualElementIds` nesting

## 5. Apply test-side helper migration (partial)

- [x] 5.1 `StarsAggregationTable.spec.ts` — replace 3× direct
  `getByLabel('Select all rows').check()` calls with the
  `selecAllRowsOnTable(page)` helper; add the import

## 6. Documentation updates

- [x] 6.1 Annotate
  `models/ActionGroupTest/.../test-reports/cluster-a-nested-form-state-bug.md`
  as **Superseded**, with a top-of-file note pointing at the corrected
  diagnosis (i18n empty-label + locator targeting). Preserve the
  original analysis intact below the supersedence note.
- [x] 6.2 Create
  `models/ActionGroupTest/.../test-reports/cluster-a-resolution-report.md`
  capturing:
    - Single-pass full-suite run output (67/90 pass at retries=0)
    - Pass-count delta vs bug-doc baseline (42 fail → 21 fail at retries=0
      after this change's interventions)
    - Itemized residual failures categorized as Class A through E
    - Which residuals are mechanical follow-ups vs need investigation

## 7. Single-pass acceptance verification

- [x] 7.1 Run `npx playwright test --retries=0 --reporter=list` over the
  full ActionGroupTest e2e suite. Capture totals: 67 passed, 21 failed,
  2 skipped.
- [x] 7.2 Confirm the 5 originally-failing PlanetOperations tests now
  pass (4 actually run; 1 was skipped).

## 8. Non-regression verification (single-pass)

- [ ] 8.1 Run DebateTest e2e suite at `--retries=0`. Confirm pass count
  matches recorded baseline.
- [ ] 8.2 Run RelationTest e2e suite at `--retries=0`. Confirm pass count
  matches recorded baseline.
- [ ] 8.3 Run OperationParametersTest e2e suite at `--retries=0`. Confirm
  pass count matches recorded baseline.
- [ ] 8.4 Run CRUDActionsTest `DataTestIdValidation.spec.ts` at
  `--retries=0`. Confirm pass count matches recorded baseline. (Other
  CRUDActions specs tracked by the separate
  `fix-crud-many-relations-bulk-delete-races` change.)

## 9. Out-of-scope follow-ups (documented, not done)

These remain as failures after this change. They are itemized in the
resolution report (task 6.2) and are explicitly **not** required to land
this change. Each should become a separate openspec change when
prioritized.

- [ ] 9.1 (FOLLOW-UP) `MatterAssociationRelationTablePage.spec.ts` × 5
  — uses `getByLabel('​', { exact: true })` (zero-width-space label)
  which doesn't match in the new template. Apply Class A pattern
  (dialog-scoped + testid).
- [ ] 9.2 (FOLLOW-UP) `PlanetOperationCreateInputModal.spec.ts` × 3
  — operation-input-modal flow with similar locator drift.
- [ ] 9.3 (FOLLOW-UP) `StarsAggregationTable.spec.ts` × 3 — embedded
  Stars table's row checkboxes don't match `/^Select row /` regex used
  by the helper. Either scope the helper to the right table or use
  per-row `.check()` patterns.
- [ ] 9.4 (FOLLOW-UP) `SpaceProbesEntityInFrontend.spec.ts` × 1 and
  `SpaceShipReadonly.spec.ts` × 2 — direct
  `getByPlaceholder('MM/DD/YYYY')` assertions. Replace with
  `checkPrimitiveFieldHasValue` helper calls.
- [ ] 9.5 (FOLLOW-UP) `GodGalaxiesAccessTablePage.spec.ts` × 2 (Number
  filters, Sort) — investigate whether MUI v8 filter UX changes broke
  the test interactions.
- [ ] 9.6 (FOLLOW-UP) `GodGalaxiesAccessViewPage.spec.ts` × 1 (nested
  validation) — needs trace-level investigation.
- [ ] 9.7 (FOLLOW-UP) `PlanetSingleAssociationViewPage.spec.ts` × 1
  (Single Assoc Table Actions) — likely Class A or similar.
- [ ] 9.8 (FOLLOW-UP) `OperationFaultTest.spec.ts` × 1 — fault flow
  needs investigation.
- [ ] 9.9 (FOLLOW-UP) `ActionGroupMainFunctionality.spec.ts` × 1 (Create
  Matter operations) — likely Class A in a deeply nested flow.
- [ ] 9.10 (FOLLOW-UP) `StarSystemAccessViewPage.spec.ts` × 1 (Stars
  Composition) — likely Class A or E.

## 10. Archive

- [x] 10.1 After the resolution report (6.2) lands, mark the openspec
  change as ready-to-archive. Tasks under section 8 SHOULD be completed
  before merging the change to develop, but are deferred to the user's
  CI workflow if not run locally.
  → **Ready to archive (2026-04-28).** Section 8 deferred to
  `.github/workflows/playwright-e2e.yml` per design R7 / task-10.1
  policy. Section 9 is out-of-scope follow-up work; each item becomes
  a separate openspec change when prioritized.
- [ ] 10.2 Move the openspec change directory to
  `openspec/changes/archive/<YYYY-MM-DD>-fix-actiongroup-cluster-a-debounce-race/`
  using `openspec archive` once accepted.
