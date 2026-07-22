## Why

The `data-testid-validation` family of specs in this repo declares a
contract: every model-derived UI element (form field, table, column,
row/toolbar action, filter dialog, action button) SHALL render a stable
`data-testid` and SHALL be uniquely addressable by it. The auto-generated
`VisualElementIds.ts` per actor enumerates the catalogue this contract
promises.

The hand-authored Playwright spec files, however, mostly **don't exercise
this contract**. They use `getByRole`, `getByLabel`, `getByText`,
`getByTitle`, `getByPlaceholder`, and `getByAltText` instead, totalling
**3,054 non-testid locator calls** across the 5 in-scope models against
only **117 `getByTestId`** calls. As a result, regressions where the
platform stops emitting a testid (or starts emitting it twice) go
undetected — the label-based locators happily find something else and
the test keeps passing.

**The main goal of this change is diagnostic**: by switching the
hand-authored specs to `getByTestId` for every element that the
catalogue claims is addressable by testid, the e2e suite becomes a live
enforcement layer for the testid contract. Two failure modes are now
surfaced automatically:

1. **Missing testid** — `getByTestId(catalogued.id)` finds zero elements
   ⇒ the platform is not rendering a testid it promised. **Recorded as
   a finding for investigation.**
2. **Duplicate testid** — `getByTestId(catalogued.id)` finds ≥2 elements
   and Playwright's strict-mode triggers ⇒ the testid is not unique on
   the page. **Recorded as a finding for investigation.**

Secondary benefits — same as before, but now incidental rather than the
primary motivation:

- **i18n / label drift resistance.** Empty labels, zero-width-space
  labels, and nerd-font icon prefixes have already broken specs (see
  `fix-actiongroup-cluster-a-debounce-race` and
  `fix-actiongroup-residual-locator-drift`).
- **MUI/role disambiguation.** `getByRole('button', { name: '󱪝 Create' })`
  matches any rendered button with that label; testids resolve uniquely.
- **Template-regeneration safety.** Model-derived testids stay stable
  across React template versions; ARIA structure does not.

The `DataTestIdValidation.spec.ts` files already demonstrate the
canonical, testid-only pattern that the rest of the suite should follow.

## What Changes

- **Convert hand-authored spec files** (`tests/**/*.spec.ts`) across the
  5 in-scope models to use `getByTestId` as the primary locator
  strategy, drawing every replacement testid from the
  auto-generated `VisualElementIds.ts` in the same actor.
- **Leave generated helpers untouched.** `helpers/utils.ts`,
  `helpers/testIdHelpers.ts`, `helpers/visualElementIds/VisualElementIds.ts`,
  and the partially-frozen `helpers/ApiHelper.ts` / `helpers/TableHelper.ts`
  are produced by the JUDO platform UI module generator and are
  regenerated on every build — touching them in-tree is not durable.
- **Attempt to convert everything.** For each non-testid locator,
  attempt to map it to a `VisualElementIds.ts` entry. The default
  posture is *convert*, not *exempt*.
- **When a non-testid locator has no candidate in `VisualElementIds.ts`
  but conceptually addresses a model element** (e.g. a confirm dialog's
  "Yes" button, a DataGrid row's "Select row" checkbox, an inline-edit
  "Save", a pagination control, an `'󰁍 Back'` action), record a
  **`missing-catalog-entry`** finding in the report. The locator is
  left as-is for now; investigating whether the platform should expose
  it via the catalogue is a follow-up.
- **When a converted `getByTestId(...)` call fails at runtime**, record
  the failure as either a **`missing-dom-testid`** or
  **`duplicate-dom-testid`** finding. Triage:
  - If the operator confirms it is a platform bug, the finding stays
    open and is referenced as a follow-up; the spec keeps the
    `getByTestId(...)` call (it will fail until fixed, which is the
    point — the suite is now enforcing the contract).
  - If the operator confirms the element legitimately has no testid
    (e.g. truly external chrome), the locator is reverted to the
    original and recorded as a permanent exemption.
- **Bounded, permanent exemptions** — locators that genuinely fall
  outside the platform's testid contract and never will be in it:
  - Keycloak login form (external auth, not JUDO-rendered).
  - MUI menu items inside an open `getByRole('menu')` / option list
    where the option text is data, not chrome (e.g. selecting a filter
    operation; selecting an enum value from a Select).
  - `getByText(...)` content assertions whose purpose is to verify
    visible text (not to locate an element to interact with), and
    which are already scoped inside a testid'd ancestor.
  - Lone-icon decorative buttons (`'󰅀'`, `'󰍝'`) that are MUI's
    internal Select carets — addressable via their parent testid'd
    Select if needed.
- **Convert one spec file at a time**, run only that spec end-to-end
  against the running local stack, and verify green before moving on.
  Commit cadence is operator-driven (no auto-commits).
- **Maintain a live progress report** at
  `/home/balazs/Asztal/prompts/reports/canonize-e2e-locators-to-testid.md`
  that is rewritten after each spec is converted+verified. The report
  groups specs by model and, for each completed spec, records:
  - status (done / in-progress / pending)
  - converted locator count
  - left-as-exempt locator count, with category breakdown:
    - `keycloak-login`
    - `mui-menu-option`
    - `content-assertion`
    - `mui-icon-caret`
    - `ambiguous` (label maps to ≥2 catalogue entries)
  - Playwright run result (pass/fail).
  And a top-level **Findings** section listing every open
  `missing-catalog-entry`, `missing-dom-testid`, or
  `duplicate-dom-testid` finding, with the originating spec, the
  locator, the catalogue path attempted (if any), and the operator's
  triage decision (open / confirmed-bug / confirmed-exempt).
- **Skip `DataTestIdValidation.spec.ts`** in every model — already canonical.
- **Out of scope**: ApplicationSelectionTest, CardsAndLabelsTest,
  SimpleOrderManagement, Sandbox.

## Capabilities

### New Capabilities
- `e2e-locator-convention`: codifies the rule that hand-authored Playwright
  spec files SHALL use `getByTestId` as the primary locator strategy,
  drawing testids from the generated `VisualElementIds.ts`, with a
  bounded allow-list of framework-chrome exemptions. Establishes the
  contract that future spec files (and future regenerations) must honour.

### Modified Capabilities
None. The platform-side testid contracts documented under
`data-testid-validation`, `debatetest-testid-validation`,
`crudactions-testid-validation`, `relationtest-testid-validation`,
`testid-action-buttons`, `testid-row-actions`,
`testid-primitive-field-types`, `testid-table-columns`,
`testid-binary-input`, `testid-conditional-actions`,
`testid-conditional-toolbar`, `testid-association-table-actions`,
`testid-unconditional-coverage`, and `testid-stars-details` are
unchanged — this change only adjusts how the existing tests *consume*
those testids.

## Impact

**Affected code (write):**
- `models/DebateTest/application/e2e/debate_test__actor/playwright/tests/DebateTest.spec.ts`
- `models/OperationParametersTest/application/e2e/operation_parameters_test__actor/playwright/tests/{FloristsOperations,FloristsRowOperations,FlowersRowOperations,GardenerOperations,GardenerRowOperations,MenuOperationsTest}.spec.ts`
- `models/CRUDActionsTest/application/e2e/crudactions_test__actors__actor/playwright/tests/{CrudActionsOnSingleRelationsTest,CrudActionsOnManyRelationsTest}.spec.ts`
- `models/RelationTest/application/e2e/relation_test__actor/playwright/tests/{CrudActionsOnSingleAndManyRelationsTest,InlineAssociationTableTest,InlineEditTest,SelectedTargetTest,TagRepresantedRelationsTest}.spec.ts`
- `models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright/tests/{ActionGroupFloatingButton,ActionGroupMainFunctionality,AstronomerSingleAggregationViewPage,GalaxiesAccessCreateModal,GodGalaxiesAccessTablePage,GodGalaxiesAccessViewPage,MatterAssociationRelationTablePage,OperationFaultTest,PlanetOperationCreateInputModal,PlanetOperations,PlanetRowOperations,PlanetSingleAssociationViewPage,SpaceProbesEntityInFrontend,SpaceShipReadonly,StarBULKOperations,StarSystemAccessViewPage,StarsAggregationTable}.spec.ts`
- **Total: 31 spec files**, all hand-authored and git-tracked.

**Affected code (read-only / not modified):**
- All `helpers/*.ts` files (regenerated; not durable to edit).
- `DataTestIdValidation.spec.ts` in every model (already canonical).
- All generated frontend / backend code.
- The generator pipeline (`generator-engine`, `generator-template`,
  `generator-maven-plugin`, `generator-overrides`).

**Test coverage impact:**
- No new tests, no removed tests, no changed assertions.
- Locator strategy is the only thing that changes within each test.
- Each converted spec is re-run against the live local stack
  (`./judo.sh build start`, app on `http://localhost:8181`) with
  `pnpm playwright test tests/<X>.spec.ts --retries=0` and must pass
  before being considered done.

**Tracking artifact (outside the repo):**
- `/home/balazs/Asztal/prompts/reports/canonize-e2e-locators-to-testid.md`
  is updated after every spec conversion. Single source of truth for
  progress, conversion counts, and exemption justification.

**Dependencies:** None new. Uses existing `@playwright/test`, existing
auto-generated `VisualElementIds.ts`, and the existing local stack.

**Risk:** Low per spec — changes are mechanical and surgical, and each
spec is verified live before moving on. The biggest risk is testid
ambiguity (same label maps to multiple forms on one page); the
implementation plan resolves this by inspecting surrounding locator
context per call and falling back to leaving the original call untouched
when ambiguous.
