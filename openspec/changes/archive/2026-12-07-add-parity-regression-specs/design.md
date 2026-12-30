# Design

## Context

See `proposal.md` (Why). State on 2026-11-12:

| Fact | Evidence |
|---|---|
| The RackInspect fixes are on runtime PR #84 (`jfr-V`, head `f4074ce`), not on `main` | `git log main..HEAD` in `jfr-V` |
| Newest runtime pack containing them: `branch-int-15d756f` | `target/frontend-runtime-packs/` |
| Five models have Playwright trees; the four others have none | `test-models.yaml`, `models/*/application/e2e` |
| `hiddenBy` occurs twice in the Tatami models, never on a menu item (ActionGroupTest operation button `endWar`, CardsAndLabelsTest tab `partners`) | grep `hiddenBy=` in `models/*/model/*.model` |
| RelationTest column `field` of `TransferObjectA` table has `width="333"` | `RelationTest.model:315` |
| ActionGroupTest has a singleton access `earth` (`upper="1"`, DERIVED) whose Planet page shows the `creatures` relation table; `PlanetDerivedFields.spec.ts` already navigates there | `ActionGroupTest.model`, menu item `PlanetMenuItem` |
| Binary types exist only in ActionGroupTest (11) and OperationParametersTest (1) | grep `type:BinaryType` |
| Tatami models are English and labels mostly equal the capitalised model name, so a label-vs-name bug is invisible there | `label=` vs `name=` in `<tabs>`/`<actions>` |
| RackInspect reference for `hiddenBy` on menu items: `MenuItemAccess hiddenBy=<principal DataMember>`, actor `principal=<TransferObjectType>` | `judo-ai-builder/tests/rackinspect/.../rackinspect-esm.model` |

## Goals / Non-Goals

**Goals:** one spec per fixed behaviour, each passing on React first and then on the runtime pack;
each runtime fix shown to be guarded (the spec fails without it).

**Non-Goals:** RackInspect project-side items (F8 landing redirect, F12 custom component, customization
port gaps); runtime items still open (F2/F3 tab and button i18n beyond the model label, F5 file field
look, F6, F11, F14, F16); G12 dialog edit mode (no runtime fix); visual pixel comparison.

## Decisions

### D1. Case map

| ID | Behaviour (RackInspect finding) | Runtime fix | Host model / page (candidate, confirmed in task 1) |
|---|---|---|---|
| G1 | Lazy relation table on a singleton page loads (F1, F1b) | `4968d43` | ActionGroupTest `earth` access, Planet view, `creatures` table; fallback `ParityRegressionTest` |
| G2 | Non-updateable view page read-only (F18) | `1d8d607` | a RelationTest or ActionGroupTest view page of a class without update |
| G3 | Numeric column width renders | `2fbfce7` | RelationTest `TransferObjectA` table (`width="333"`) |
| G5 | Enum and nullable boolean show their label (F15) | `bdb2607`, `363da87` | RelationTest enum (A/B/C) or OperationParametersTest flower enum; nullable boolean host found in task 1, else `ParityRegressionTest` |
| G6 | Link shows its first display part (F15) | `bdb2607` | a single relation link in RelationTest |
| G7 | Row action labels not truncated (F17) | `88112a3` | ActionGroupTest table with inline row actions (`PlanetRowOperations` page) |
| G8 | Locale date/timestamp format | `5b14c5c` | any model with DateType + TimestampType in a table and form |
| G9 | Pagination text via `system.pagination.*` | `983e722` | a paged table (`StarsAggregationTable` page) |
| G4 | Principal-hidden menu item | `aa9d7ea` | `ParityRegressionTest` |
| G10 | Tab / operation button show the label, not the model name | `2ca20e0` (tab label from element) | `ParityRegressionTest` |
| G11 | Binary attribute renders as file field | none needed if already equal | ActionGroupTest binary attribute |

G-ids are fixed; G12 stays reserved for the dialog edit mode gap.

### D2. New model `ParityRegressionTest`

One actor `ParityRegressionTest::Actor` (`testActor: true`, `playwrightTest: true`) with a principal
transfer that has two derived booleans, `menuHiddenA` (always true) and `menuHiddenB` (always false).
Two menu items carry `hiddenBy` on each. One entity page with a tab bar and an operation button whose
labels differ from their names (e.g. name `addressesGroup`, label `Postal addresses`). If task 1 finds
no host for G1 or the nullable boolean, the model gets a singleton access with a lazy relation table
and a nullable boolean attribute too. The model is kept minimal; nothing else is added.

*Rejected:* extending RelationTest or ActionGroupTest. Adding elements there regenerates their apps and
can shift generated ids that the migrated specs rely on.

### D3. Negative control

For every G-case with a runtime fix, the spec is run once against a runtime build without that commit
(`git revert --no-commit <sha>` in a throwaway INT worktree, pack, run, discard). It must fail. This
proves the spec guards the fix and is not trivially green. Result recorded per case in tasks.md.

*Rejected:* trusting a green run. Most of these specs would also pass if the page simply rendered
nothing comparable.

### D4. Assertions compare fixed expected text, not engine output

Expected texts (enum label, date string, pagination text) are literals taken from the React run and
written into the spec. The spec never reads one engine to assert the other. Truncation (G7) is
asserted geometrically: `scrollWidth <= clientWidth` on each inline row action button.

### D5. Spec files are new files

Each case goes into a new spec file named after the behaviour (`RegressionSingletonRelationTable.spec.ts`
etc.) in the host model's Playwright tree. Existing spec files are not edited, so the
`dual-engine-suite-migration` baseline stays comparable.

### D6. Branch model: own worktree, small PR, integration branch for testing

The work is a small PR of its own, but it is tested against the full, not yet merged fix set.

| Repo | Code is written on | Tested against |
|---|---|---|
| `judo-tatami-tests` | worktree `runtime/tatami-regr`, branch `feature/JNG-6411_parity-regression-specs`, based on #287 (`feature/JNG-6411_Unify_data_testId_contract`) | itself |
| `judo-frontend-runtime` | not changed here | pack built from `integration/JNG-6411-parity` (`jfr-INT`, now `15d756f`), i.e. all small runtime PRs together |
| `judo-ui-react-template` | not changed here (React defects get their own change) | top of the stack #604 -> #605 -> #606 (`~/.m2` jar) |

- The spec code is committed only on the feature branch, one topic per commit, never on an
  integration branch.
- At the end the feature branch is merged into the integration branch (merge only, not pushed,
  rebuildable). The PR is opened from the feature branch with base #287.
- The worktree gets its own Karaf/HSQLDB ports like the `tatami-lane-*` worktrees, so it can run
  next to other Tatami checkouts. One Tatami run per checkout at a time.
- Negative-control packs (D3) come from a throwaway worktree off `jfr-INT` with one commit reverted;
  `jfr-INT` itself is never edited.

## Risks / Trade-offs

- **Runtime fixes unmerged** -> the runtime runs use the INT pack; CI on #287 fails for these specs
  until #84 reaches `main`. Accepted; recorded in the PR description.
- **React may fail a case** (for example date or pagination text differs) -> paired React change, the
  case waits. The case table records it.
- **Negative control cost** -> one throwaway pack per reverted commit. Cases sharing a commit
  (`bdb2607`: G5, G6) share one pack.
- **New model build time** -> one more model in CI. Kept small.
- **G1 on ActionGroupTest may not reproduce** (the `earth` page may resolve its owner synchronously)
  -> the negative control shows it; then G1 moves to `ParityRegressionTest`.

## Open Questions

None blocking. The host choice per case is settled in task 1 by evidence, with `ParityRegressionTest`
as the fallback.
