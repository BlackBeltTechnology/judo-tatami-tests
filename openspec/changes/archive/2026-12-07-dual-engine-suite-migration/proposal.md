# Proposal

## Why

Four open Tatami changes (`unified-testid-e2e-runtime` 61/78, `react-template-e2e-parity` 32/62,
`keyboard-temporal-entry` 4/6, `fix-runtime-addselector-commit` 10/12) plus
`runtime-eager-relation-view-refresh` 13/14 each own a slice of one goal: a single checked-in
Playwright suite that passes unchanged on both the React template and the JUDO frontend runtime.
Their open tasks overlap, two of them still describe the obsolete co-hosted `_runtime` topology, and
the remaining engine divergences (E1–E9, see `design.md`) have no single owner. This change
consolidates them into one plan with one acceptance criterion.

## What Changes

- Retire the five changes above: annotate every open task as superseded by this change and archive
  them. Their completed tasks are the baseline and are not repeated.
- Establish a per-engine baseline for RelationTest and CRUDActionsTest on the current engine PRs
  (runtime #78/#80, React #604/#605).
- Resolve every engine divergence in the owning engine's repository through a paired OpenSpec change
  there (E1–E9). Engine conditionals, dual-shape locators, fallback selectors and skips used to hide
  a one-sided failure are forbidden.
- Give the ActionGroupTest "Discoverer" custom group (`customImplementation="true"`) an equivalent on
  each engine through that engine's own customization mechanism, emitting the same canonical ids.
- Migrate the remaining legacy locators: OperationParametersTest (95 hits / 4 files), ActionGroupTest
  (1045 / 16), DebateTest (126 / 1). RelationTest and CRUDActionsTest are already at 0.
- Gate all five models at 0 legacy-locator hits on every pull request.
- Generate one independent CI job per engine and per test actor.
- Document the dual-engine run flow and publish per-engine totals.

## Capabilities

### New Capabilities

- `cross-engine-parity`: one spec tree passes on both engines; divergences are resolved in the owning
  engine; custom components honour the shared id contract; the legacy-locator gate covers all five
  models. Consolidates `react-template-e2e-parity/specs/cross-engine-parity`.
- `runtime-e2e-execution`: per-engine build and deployment on one URL, target-neutral suite, template
  version propagation and the documented run flow. Consolidates the still-valid requirements of
  `react-template-e2e-parity/specs/runtime-e2e-execution` and drops the co-hosted `_runtime`
  requirements of `unified-testid-e2e-runtime`.

### Modified Capabilities

- `generator-template`: GitHub workflow generation emits per-engine, per-actor jobs and gates all five
  models.
- `distribution`: a model's Karaf feature carries only the declared engine's actor bundles.
- `validation`: backend validation faults are shown per field, and attribute-referenced bounds
  (`minValueBy`/`maxValueBy`) are enforced, identically on both engines (E1, E2).
- `single-relations`: a link shows every modeled display part, and create stays available after
  unset, identically on both engines (E3, E4).

## Impact

- Tatami: `models/{OperationParametersTest,ActionGroupTest,DebateTest}/application/e2e/*/playwright/**`,
  `generator-template/src/main/resources/github/workflows/{build,playwright-e2e}.yml.hbs`,
  `generator-template/.../playwright/helpers/TableHelper.ts.hbs` and its five copies,
  `.github/workflows/*.yml`, `PlaywrightTests.md`, and a checked-in runtime customization for the
  ActionGroupTest actor.
- `judo-frontend-runtime`: paired changes for E1, E2 and any runtime-owned E9 work.
- `judo-ui-react-template`: paired changes for E3, E4, E5, E7 and any React-owned E9 work.
- Test coverage: today 166 tests in 45 spec files (Relation 67/13, CRUD 4/2, OperationParameters
  20/6, ActionGroup 75/23, Debate 1/1). Coverage is preserved: legacy specs are deleted only when a
  migrated spec covers each case. Skips that currently hide E1/E2 gaps (`SpaceShipConditionalBehaviour`
  range case, `GalaxyMatterReferencePage` validation case) are removed when the gaps close, so the
  number of executed tests rises. Acceptance counts are recorded per engine.
- Local tooling under `scripts/` is gitignored and stays uncommitted; CI does not depend on it.
