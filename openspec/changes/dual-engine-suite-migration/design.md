# Design

## Context

See `proposal.md` for motivation. Verified state on 2026-10-22 (branch
`feature/JNG-6411_Unify_data_testId_contract`):

| Fact | Evidence |
|---|---|
| Legacy hits: ActionGroupTest 1045/16 files, OperationParametersTest 95/4, DebateTest 126/1, RelationTest 0, CRUDActionsTest 0 | `bash verify-no-legacy-locators.sh <Model>` |
| Tests (spec files): Relation 67 (13), CRUD 4 (2), OperationParameters 20 (6), ActionGroup 75 (23), Debate 1 (1) | grep of `test(`/`test.skip(`/`test.fixme(` under `tests/*.spec.ts` |
| CI gate covers only RelationTest and CRUDActionsTest | `build.yml.hbs:34`, `.github/workflows/build.yml:34` |
| `stash@{0}` touches `TableHelper.ts.hbs`, five `TableHelper.ts` copies, `RecordFlows.ts`, `TableHelper.spec.ts` | `git stash show --stat stash@{0}` |
| React #604 (`feature/JNG-6411_Unify_data_testId_contract`, head `ac5b8975`) contains `::grid`/`::loading` (`9961d0c5`) and enum options by member value (`b4dae6be`) | `git merge-base --is-ancestor` in `/tmp/jng6411-wt/followups` |
| React #605 (`feature/react-followups`, head `c3ad4459`, base #604) adds link display parts and create-after-unset (`78f76b81`), sectioned date ids (`59287e7d`), confirm before clear/bulk delete (`a0cb1aa3`) | `git log ac5b8975..c3ad4459` |
| No commit in #604/#605 mentions the row-overflow interception (parity 4.7) | `git log` subject grep |
| React button group: `DropdownButton` gets `id="<xmi>-button-group"` and emits `field::<id>::container`, `::menu`, `::menu::item::<id>` | `buttongroup.hbs`, `DropdownButton.tsx.hbs:99,125,133` |
| Runtime button group emits `<group>` and `<group>::dropdown`; items use `getButtonTestId` | `InlineButtonGroupRenderer.tsx:99-142,173` (jfr-B) |
| Runtime B worktree `jfr-B` is on `fix/JNG-6411_runtime-e2e-findings` = #80 (base #78), head `6c92bf8` | `git log`, `gh pr list` |
| `minValueBy`/`maxValueBy` are only resolved, never consumed | `instance-resolver.ts:96-97`; no other non-test reference in `packages/*/src` |
| `app-bar::menu-toggle` exists only in runtime `AppBar.tsx:100`; no spec or helper uses it | grep over all five `playwright/{tests,helpers}` = 0 files |
| Inline-edit divergences listed in the spec header | `RelationTest/.../InlineCollectionEdit.spec.ts:21-30` |
| Discoverer group `_0LmPoBMbEe2_DOUDKkB20Q` is `customImplementation="true"` | `ActionGroupTest-esm.model:869` |
| React wraps it in `ComponentProxy`; with no registered service the modeled children render | `ViewGalaxyView.tsx:526`; `@pandino/react-hooks` `G` renders `children` when no service |
| Only `registerViewGalaxyViewCustomImplementations.tsx.default` exists on disk; no `.tsx`; nothing under `src/custom` is tracked (`application/**/*` is gitignored) | `ls`, `git ls-files`, `models/ActionGroupTest/.gitignore` |
| Runtime: `VisualElementRenderer` uses `customizations.getComponent(element["xmi:id"])` first; `createCustomizations({ components: { Discoverer } })` maps name to source id | `customizations-context.tsx:130`, generated `src/generated/customizations.ts:2318` |
| The runtime app folder has an empty `src/customizations/` and no `.generator-ignore` | `ls -la` of `frontend-runtime/action_group_test__god__god` |
| `target/frontend-runtime-packs` does not exist in this repo | `ls target` |

## Goals / Non-Goals

**Goals:** one decision per divergence with an owner; paired engine changes that keep both engines in
sync; zero legacy locators in all five models; per-engine acceptance totals.

**Non-Goals:** the other four models without Playwright suites; committing `scripts/`; changing the
backend; React application-level storage namespacing (withdrawn in the parity change).

## Decisions

### D1. Consolidate, do not reopen

Open tasks of the five predecessor changes are carried into `tasks.md` with a back-reference
(`[from <change> <id>]`). Completed tasks stay where they are as baseline. The co-hosted `_runtime`
requirements of `unified-testid-e2e-runtime` (D2 there) are not carried; the single-URL topology of
`react-template-e2e-parity` D4 holds. Predecessors are archived with `--skip-specs`: their spec deltas
are restated in this change, so archiving them must not apply conflicting deltas.

*Rejected:* finishing each change separately. They share the same acceptance run, so each would
block on the others.

### D2. Divergence decision table

| ID | Divergence | Owner repo | Direction | Status | Evidence / note |
|---|---|---|---|---|---|
| E1 | Field-level display of `validation-failed` faults; runtime drops them (= runtime 5.3c.1) | `judo-frontend-runtime` | Runtime aligns to React (`form-utils.ts.hbs`) | Decided | Unblocks `GalaxyMatterReferencePage` skipped case and `GodGalaxiesAccessViewPage` |
| E2 | `minValueBy`/`maxValueBy` not consumed by runtime (= runtime 5.3c.2) | `judo-frontend-runtime` | Runtime aligns to React | Decided | Unblocks `SpaceShipConditionalBehaviour` range skip and `SpaceShipReadonly` |
| E3 | Single-relation link shows only `name` on React | `judo-ui-react-template` | React aligns to runtime (model) | Decided; implemented in #605 `78f76b81`, unverified live | parity 4.10 |
| E4 | Create disabled after unset on React | `judo-ui-react-template` | React aligns to runtime | Decided; implemented in #605 `78f76b81`, unverified live | parity 4.11 |
| E5a | Enum option ids by member value | `judo-ui-react-template` | React fixes | In #604 `b4dae6be`, unverified live | parity 4.6 |
| E5b | Row overflow click intercepted in a tabbed dialog | `judo-ui-react-template` | React fixes | No fix found in #604/#605 | parity 4.7 |
| E5c | `table::<id>::grid` / `::loading` | `judo-ui-react-template` | React emits | In #604 `9961d0c5`; Tatami side is `stash@{0}` | parity 4.9 |
| E6 | Discoverer custom group | each engine, Tatami app code | Each engine supplies its own implementation; same canonical ids | Decided by user | D3 |
| E7 | Button-group overflow: runtime `<group>::dropdown`, React `field::<xmi>-button-group::container` / `::menu::item::<id>` | `judo-ui-react-template` | React emits `<group>::dropdown` and canonical button ids on menu items | Decided (user, 2026-10-22) | specs use `::dropdown` |
| E8 | App-bar navigation: React degrades horizontal menu to a drawer below `lg` and handles narrow viewports; runtime has no breakpoint handling (keeps in-bar navigation at every width) and a runtime-only `app-bar::menu-toggle` | `judo-frontend-runtime` | Runtime aligns to React: adopt React's responsive app-bar/drawer behaviour (breakpoint, drawer fallback, toggle semantics) | Decided (user, 2026-10-22: React handles it better, fix the runtime) | 0 spec references to the toggle |
| E9 | Inline row controls (React `::action::save`/`::cancel`, runtime `::action::remove`); boolean cell editor; multiple open drafts; discard behaviour; temp-id formats | to be decided | **Proposed:** audit first; temp id via shared `resolveTransferId` order; the engine missing a control adds it | Decided (user, 2026-10-22): audit-first default; per-item direction asked only where unclear | `InlineCollectionEdit.spec.ts:21-30`; parity design D5 |

Rule: when the direction of any divergence is unclear, including new ones found during migration,
the orchestrator stops and asks the user. Nothing in an "Open" row is implemented before the user
confirms it.

### D3. Discoverer customization (E6)

The React app ships only `registerViewGalaxyViewCustomImplementations.tsx.default` (a stub returning an
empty fragment) and it is untracked; no real `.tsx` exists. With nothing registered, `ComponentProxy`
renders the generated children, so React shows the modeled fields today. Assumption (not verified
live): the earlier React failures of the Discoverer specs came from a registered implementation in
an older working tree, or from the E3/E4 gaps.

Plan:
- Runtime: add a checked-in `src/customizations/Discoverer.tsx` and register it with
  `createCustomizations({ components: { Discoverer } })` in the runtime app's entry, plus a
  `.generator-ignore` entry and a `models/ActionGroupTest/.gitignore` exception so it is tracked and
  survives regeneration. Assumption: the runtime app entry that passes `customizations` to
  `JudoRuntime` is generated; the exact file to hook is identified in task 3.6.1.
- React: either register a matching implementation (tracked `.tsx` with `.generator-ignore`) or keep
  the generated children. The user chooses in task 3.6.1; the default is a matching implementation on
  both engines, so the custom path is exercised on both.
- Id contract the custom component must honour (both engines): `field::_0LmPoBMbEe2_DOUDKkB20Q`
  root, and for each child the ids the generated renderer would emit (`field::<id>`, `::input`,
  `::autocomplete`, `::button::<role>`), built through `@judo/test-ids`. Task 3.6.2 records the list
  from the live DOM.

### D4. Paired engine changes

Each E-item is a separate OpenSpec change in its owning repo, implemented test-first (unit/template
test fails first), stacked on #80 (runtime) or #605 (React) unless the user picks another base. The
Tatami task is done only when the engine is rebuilt and the unchanged spec passes on both engines.

### D5. Migration order

OperationParametersTest first (smallest open surface, exercises E5a/E5b), then ActionGroupTest
(largest; depends on E1, E2, E6, E7), then DebateTest. Within ActionGroupTest, smaller specs first;
`SpaceShipReadonly` (254) and `MatterAssociationRelationTablePage` (186) last. A model joins the CI
gate in the same task that brings it to 0.

## Risks / Trade-offs

- [Engine PR churn: #604/#605 or #78/#80 change under the suite] → pin the engine heads used in each
  recorded run (sha in the evidence line).
- [Packs missing: `target/frontend-runtime-packs` does not exist] → task 1.4 rebuilds them from jfr-B.
- [Stash conflicts after pulling] → task 1.2 restores it before anything else and runs
  `TableHelper.spec.ts`.
- E9 per-item directions are confirmed with the user after the audit (3.9); nothing else blocks.
- [Flaky data accumulation] → every run goes through the runner's dataset reset.

## Migration Plan

Follow `tasks.md` group order. Rollback per engine change is reverting its PR; the Tatami suite is
only marked green when both engines pass.
