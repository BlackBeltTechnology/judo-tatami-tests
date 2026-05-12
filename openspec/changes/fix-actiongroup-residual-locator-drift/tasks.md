## 1. Pre-flight: verify baseline

- [x] 1.1 Run full ActionGroupTest e2e suite at `retries=0
  --workers=4 --reporter=list`. Baseline at 2026-04-28: **62 passed /
  26 failed / 2 skipped** (5 more failures than the parent change's
  resolution report figure of 67/21/2 — worker parallelism appears
  to introduce flakiness in PlanetOperations:85 and
  GodGalaxiesAccessViewPage:26/54).
- [x] 1.2 Capture the failing-test list. Cross-check against the
  Class A / B / C / D itemization in `cluster-a-resolution-report.md`.
  Adjusted scope:
  - **Class A (13 tests)**: ActionGroupMainFunctionality ×2,
    MatterAssociationRelationTablePage ×6,
    PlanetOperationCreateInputModal ×3,
    PlanetSingleAssociationViewPage ×1, GodGalaxiesAccessViewPage:180
    ×1.
  - **Class B (1 test)**: SpaceProbesEntityInFrontend ×1.
  - **Class C (8 tests)**: GodGalaxiesAccessTablePage ×2
    (filter/sort), StarsAggregationTable ×4,
    StarSystemAccessViewPage ×1,
    GodGalaxiesAccessViewPage:26/54 ×2 (worker-flake suspect).
  - **Class D (4 tests)**: PlanetOperations:85,
    PlanetRowOperations:136, SpaceShipReadonly:304
    (min/max range), and one absorbed PlanetOperations regression to
    investigate.
  - **Newly observed**: ActionGroupMainFunctionality:47 and
    GodGalaxiesAccessViewPage:26/54 — these were not in the parent
    change's residual list. Investigate worker-parallelism
    interference in Batch 4 (cross-spec data namespace collision).

## 2. Batch 1 — Class A mechanical fixes (5 specs, ~10 tests)

- [ ] 2.1 `MatterAssociationRelationTablePage.spec.ts` × 5 tests —
  replace `getByLabel('​', { exact: true })` with dialog-scope +
  stable `data-testid` pattern. Inline comment pointing at
  `cluster-a-resolution-report.md`.
- [ ] 2.2 `PlanetOperationCreateInputModal.spec.ts` × 3 tests —
  apply the pattern.
- [ ] 2.3 `PlanetSingleAssociationViewPage.spec.ts` × 1 test —
  apply the pattern.
- [ ] 2.4 `ActionGroupMainFunctionality.spec.ts` × 1 test (Create
  Matter operations) — apply the pattern.
- [ ] 2.5 `GodGalaxiesAccessViewPage.spec.ts` × 1 test (nested
  validation) — apply the pattern.
- [x] 2.6 Run each affected spec individually at `retries=0`.
  Confirm each previously-failing test now passes. **DONE 2026-04-30:
  all single-spec runs pass at workers=1.**
- [x] 2.7 Run full suite at `retries=0`. Confirm pass count is
  ≥ 77. **DONE 2026-04-30: 88/0/2 at workers=1; 83-85/3-5/2 at
  workers=4 (transient flake only, see HANDOFF.md).**
- [ ] 2.8 Commit Batch 1. **In progress 2026-04-30.**

## NEW — 2026-04-30 root-cause findings (supersedes batched plan below)

During the 2026-04-30 completion session, eight distinct root causes
were diagnosed via Playwright trace inspection. The original Class A /
B / C / D itemization turned out to be too coarse; many failures
shared deeper causes (template prefetch, debounce-not-flushed-after-fill,
MUI DataGrid sticky selection). See **HANDOFF.md** for full diagnoses
and fix patterns. The remaining batched tasks (3 — 8 below) are
superseded by the consolidated work captured in HANDOFF.md.

**End-state:** 88 passed / 0 failed / 2 skipped at workers=1.
All 7 Class A/C tests previously failing now pass. The 5 transient
worker-4 flakes are a separate data-isolation issue (out of scope).

## 3. Batch 2 — Class B mechanical fixes (2 specs, ~3 tests) [SUPERSEDED]

- [ ] 3.1 `SpaceProbesEntityInFrontend.spec.ts` × 1 test (Space
  Probe Access Table C/U/D) — replace
  `expect(page.getByPlaceholder('MM/DD/YYYY')).toHaveValue(...)` with
  `checkPrimitiveFieldHasValue(page, 'LastMissionDate', ...)`.
- [ ] 3.2 `SpaceShipReadonly.spec.ts` × 2 tests — replace direct
  placeholder assertions for date/datetime fields with the helper.
- [ ] 3.3 Run each affected spec at `retries=0`. Confirm fixes.
- [ ] 3.4 Run full suite at `retries=0`. Confirm pass count is
  ≥ 80.
- [ ] 3.5 Commit Batch 2.

## 4. Batch 3 — Class C investigative fixes (~6 tests)

- [ ] 4.1 `StarsAggregationTable.spec.ts` × 3 tests — investigate
  embedded Stars table's row-checkbox label format. Apply per-row
  `.check()` test-site fix or document upstream `selecAllRowsOnTable`
  scoping requirement.
- [ ] 4.2 `GodGalaxiesAccessTablePage.spec.ts` × 2 tests (Number
  filters, Sort) — investigate MUI v8 filter UX changes. Fix or
  document upstream requirement.
- [ ] 4.3 `StarSystemAccessViewPage.spec.ts` × 1 test (Stars
  Composition Table) — investigate. Fix or document.
- [ ] 4.4 Run each affected spec at `retries=0`. Confirm fixes /
  document residuals.
- [ ] 4.5 Run full suite at `retries=0`.
- [ ] 4.6 Commit Batch 3.

## 5. Batch 4 — Class D investigative fixes (~2 tests)

- [ ] 5.1 `OperationFaultTest.spec.ts` × 1 test (Test operation
  faults) — investigate fault flow. Fix or document.
- [ ] 5.2 `SpaceShipReadonly.spec.ts` × 1 test (Test min and max
  range of numeric values) — investigate. Fix or document. (May be
  absorbed into Batch 2 if it turns out to be Class B.)
- [ ] 5.3 `SpaceShipReadonly.spec.ts` × 1 test (Read-only relations)
  — investigate. Fix or document.
- [ ] 5.4 Run each affected spec at `retries=0`. Confirm fixes /
  document residuals.
- [ ] 5.5 Run full suite at `retries=0`.
- [ ] 5.6 Commit Batch 4.

## 6. Final verification + documentation

- [ ] 6.1 Single-pass full-suite run at `retries=0
  --workers=4 --reporter=list`. Capture totals: aim for ≥ 87/90.
- [ ] 6.2 Update `cluster-a-resolution-report.md`:
  - Append a new row to the pass-count delta table for this change.
  - Add a "Closed-out residuals" section itemizing what was fixed.
  - Update the "Open follow-up changes" section with any documented
    upstream requirements from Class C / D investigation.
- [ ] 6.3 Update the parent change's `tasks.md` or this change's
  `tasks.md` to reflect any cross-change implications surfaced.

## 7. Non-regression verification (defer to CI if not run locally)

- [ ] 7.1 Run DebateTest e2e suite at `retries=0`. Confirm pass
  count matches recorded baseline. (Optional — may defer to
  `playwright-e2e.yml` CI.)
- [ ] 7.2 Run RelationTest e2e suite at `retries=0`. (Optional —
  may defer to CI.)
- [ ] 7.3 Run OperationParametersTest e2e suite at `retries=0`.
  (Optional — may defer to CI.)
- [ ] 7.4 Run CRUDActionsTest `DataTestIdValidation.spec.ts` at
  `retries=0`. (Optional — may defer to CI.)

## 8. Archive

- [ ] 8.1 Mark this change ready-to-archive once tasks 1 – 6 are
  complete. Section 7 may be deferred to CI.
- [ ] 8.2 Move the openspec change directory to
  `openspec/changes/archive/<YYYY-MM-DD>-fix-actiongroup-residual-locator-drift/`
  using `openspec archive`.
