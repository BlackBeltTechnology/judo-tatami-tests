> **Archived 2026-12-07 with 27 open tasks.** The open tasks below were not done in this change: they are dropped from PR #287 and move to a follow-up change if still needed. Specs were not synced to `openspec/specs` (`--skip-specs`), because the open tasks leave their requirements unmet.

# Tasks

Runtime pack for every runtime run: built from `integration/JNG-6411-parity` (`branch-int-15d756f` or
newer). React: the #604/#605/#606 jar in `~/.m2`. Every run uses retries 0; output saved under
`target/regression-runs/`. Branch model: design D6.

## 0. Worktree

- [ ] 0.1 Create worktree `runtime/tatami-regr` on new branch `feature/JNG-6411_parity-regression-specs` from #287 head; assign free Karaf/HSQLDB ports (not 8281/8381/8481); copy the git-ignored `scripts/` and the INT runtime pack. Check: `git worktree list` shows it; a RelationTest smoke spec passes there on the runtime pack.

## 1. Host confirmation (read-only)

- [ ] 1.1 For each G-case in design D1, confirm the host page and element on the generated React app (element id from `VisualElementIds`, page route, seed data needed). Check: D1 table updated with the confirmed host or "moves to ParityRegressionTest".
- [ ] 1.2 Find a nullable (0..1) boolean attribute shown as a combo in an existing model. Check: host recorded in D1, or G5-boolean moved to ParityRegressionTest.
- [ ] 1.3 Reproduce G1 on the `earth` page: on a runtime pack built with `4968d43` reverted, the `creatures` table shows 0 rows on first open while the record has creatures. Check: screenshot + row count saved; if not reproducible, G1 moves to ParityRegressionTest.

## 2. Specs on existing models (no model edit)

- [ ] 2.1 G3 `RegressionColumnWidth.spec.ts` (RelationTest): TransferObjectA table opens, rows render, no `pageerror`. Check: passes on React, then runtime.
- [ ] 2.2 G2 `RegressionReadOnlyView.spec.ts`: every stored input on a non-updateable view page is read-only/disabled, no save button. Check: passes on React, then runtime.
- [ ] 2.3 G5 `RegressionEnumBooleanLabels.spec.ts`: enum value in form and cell, nullable boolean false, both as React literals. Check: passes on React, then runtime.
- [ ] 2.4 G6 `RegressionLinkDisplay.spec.ts`: single relation link input text equals the React literal. Check: passes on React, then runtime.
- [ ] 2.5 G7 `RegressionRowActionWidth.spec.ts` (ActionGroupTest): `scrollWidth <= clientWidth` for each inline row action button at 1920x1080. Check: passes on React, then runtime.
- [ ] 2.6 G8 `RegressionDateFormat.spec.ts`: date and timestamp text in cell and form equal the React literals. Check: passes on React, then runtime.
- [ ] 2.7 G9 `RegressionPaginationText.spec.ts`: displayed-rows and page-size texts equal the React literals. Check: passes on React, then runtime.
- [ ] 2.8 G11 `RegressionBinaryField.spec.ts` (ActionGroupTest): binary attribute exposes the same file-field test ids. Check: passes on React, then runtime.
- [ ] 2.9 G1 `RegressionSingletonRelationTable.spec.ts` if 1.3 confirmed the host: rows visible on first open, no Refresh click. Check: passes on React, then runtime.

## 3. New model `ParityRegressionTest`

- [ ] 3.1 Create `models/ParityRegressionTest/model/ParityRegressionTest.model` per design D2 (principal with `menuHiddenA`/`menuHiddenB`, two `hiddenBy` menu items, tab + operation button with label != name; plus G1 / nullable boolean hosts if task 1 moved them). Check: model validates in the build (`mvn -pl models/ParityRegressionTest/model install`).
- [ ] 3.2 Add the model to `test-models.yaml` (`playwrightTest: true`, one test actor) and run `./regenerate-project.sh`. Check: generated POMs, Karaf feature and CI jobs exist; a second regeneration is a no-op; no existing model file changed (`git diff --stat models/` lists only the new model).
- [ ] 3.3 Build the model's React and runtime apps and seed data. Check: both deployments open the start page as the test actor.
- [ ] 3.4 G4 `RegressionHiddenMenuItem.spec.ts`: item hidden by `menuHiddenA` absent, item hidden by `menuHiddenB` present. Check: passes on React, then runtime.
- [ ] 3.5 G10 `RegressionLabelNotName.spec.ts`: tab and operation button show their labels. Check: passes on React, then runtime.
- [ ] 3.6 Moved cases from task 1 (G1 and/or nullable boolean), if any. Check: pass on React, then runtime.
- [ ] 3.7 Add the model to the legacy-locator gate. Check: `./verify-no-legacy-locators.sh ParityRegressionTest` exits 0.

## 4. Negative controls (design D3)

- [ ] 4.1 For each runtime fix commit (`4968d43`, `1d8d607`, `2fbfce7`, `bdb2607`+`363da87`, `88112a3`, `5b14c5c`, `983e722`, `aa9d7ea`, `2ca20e0`), build a throwaway runtime pack with it reverted and run the matching spec(s). Check: each matching spec fails; the result table (commit, spec, fail reason) is appended here. A spec that stays green is rewritten until it fails.

## 5. React defects (only if a React-first run failed)

- [ ] 5.1 For each failing case, open a paired change in `judo-ui-react-template` with the selector and the observed value; the spec stays unchanged. Check: case table in design D1 names the paired change, or "none needed".

## 6. Acceptance

- [ ] 6.1 Run the five existing Playwright suites on both engines. Check: pass counts equal the `dual-engine-suite-migration` baseline; `git diff` shows no edited existing spec or `.model` file.
- [ ] 6.2 Run all new regression specs on both engines. Check: all pass, totals per engine recorded.
- [ ] 6.3 `openspec validate add-parity-regression-specs --strict --no-interactive`. Check: valid.
- [ ] 6.4 Merge `feature/JNG-6411_parity-regression-specs` into the Tatami integration branch (merge commit only, not pushed) and rerun all five suites plus the regression specs there. Check: same totals as 6.1/6.2 on the integration branch head.
- [ ] 6.5 Push the feature branch (only with user permission) and open the PR with base #287. Check: `gh pr view` shows the base and the description lists G-cases, packs and negative-control results.
