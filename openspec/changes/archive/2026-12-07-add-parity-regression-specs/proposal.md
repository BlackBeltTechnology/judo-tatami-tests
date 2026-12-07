# Proposal

## Why

Running the JUDO frontend runtime against a real project (RackInspect) surfaced runtime bugs that
the migrated Tatami suite never caught: a lazy relation table on a singleton page loaded no rows, a
non-updateable view page was editable, a numeric column width crashed the page, enum/boolean/link
values showed raw model text, row action labels were truncated, menu items hidden by the principal
were shown. They are fixed in the runtime (PR #84, `feature/JNG-6411_runtime-react-visual-parity`),
but nothing in Tatami turns red if they come back. The suite migration (`dual-engine-suite-migration`)
only moved existing tests; it did not add coverage for these behaviours.

## What Changes

- Add dual-engine Playwright specs that pin each RackInspect-found behaviour, with the React
  template as the reference. Each spec runs unchanged on both engines (same rule as
  `cross-engine-parity` in `dual-engine-suite-migration`).
- Reuse existing models where they already contain the triggering construct (RelationTest,
  ActionGroupTest, OperationParametersTest). Existing models and their migrated specs are not edited.
- Add one new small test model, `ParityRegressionTest`, for constructs no existing model has: a menu
  item hidden by a principal attribute, and labels that differ from model names (tabs, operation
  buttons). It also hosts the singleton lazy-table case if ActionGroupTest cannot reproduce it.
- A spec that fails on React is not weakened: it is recorded as a React defect and fixed through a
  paired change in `judo-ui-react-template`.

## Capabilities

### New Capabilities

- `engine-regression-coverage`: Tatami holds a dual-engine spec for every frontend behaviour fixed
  after a real-project finding, so the fix is guarded on both engines.

### Modified Capabilities

None. `test-models` "New model addition" already covers adding `ParityRegressionTest` through YAML
and regeneration.

## Impact

- New: `models/ParityRegressionTest/` (model, generated app, Playwright tree), an entry in
  `test-models.yaml`, its CI jobs and legacy-locator gate entry (generated).
- New spec files in the RelationTest, ActionGroupTest and OperationParametersTest Playwright trees;
  no existing spec file changes.
- Test coverage: adds the cases G1–G9, G11 listed in `design.md`; G10 needs the new model; G12 is
  out of scope (no runtime fix yet).
- Dependency: the runtime side passes only on a pack that contains PR #84 (INT pack
  `branch-int-15d756f` or later) until #84 merges to `main`. CI on #287 stays red for these specs
  until then.
- Possible paired React changes in `judo-ui-react-template` if a React-first run fails.
