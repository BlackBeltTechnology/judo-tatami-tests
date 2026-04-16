## Why

All 5 `DataTestIdValidation.spec.ts` suites pass their 20× stability bars, but an audit against (a) the JUDO generator's aggregation-suppression rule and (b) the user-provided Playwright + MUI resilient-testing guide surfaces concrete gaps: 2 MUI CSS-class selectors and 3 row-by-index `.nth()` locators in ActionGroupTest, one undocumented `.first()` on a structural MUI duplicate in DebateTest, and 4 testreports whose *Not Rendered* sections attribute missing testids to vague "not emitted" wording instead of citing the `AGGREGATION` generator rule. Only OperationParametersTest's testreport currently frames aggregation correctly — the other four leave readers to guess. Fixing these now, while the context is fresh and the aggregation rule is documented in memory, prevents the anti-patterns from being copy-pasted into the next model's validation suite.

## What Changes

- **Add a quality-standards capability** codifying the rules these suites must follow going forward: no MUI CSS-class selectors; no `.nth()`/`.first()` for duplicate-testid workarounds; structural `.first()` usage (e.g., MUI `<TextField multiline>`'s shadow textarea) requires an inline justification comment; testreports must label each *Not Rendered* entry with a root-cause category (`AGGREGATION`, `createable=false`, `feature-gap`, `unreachable-via-sidebar`, `conditional`); aggregated entities from the model file must be explicitly enumerated in the testreport.
- **ActionGroupTest spec fixes (P1):** replace `locator('.MuiDataGrid-virtualScroller')` at `DataTestIdValidation.spec.ts:83,153` with a testid-based or role-based locator; replace `getByRole('row').nth(1|2)` at `:364,365,416` with content-filtered locators.
- **DebateTest spec annotation (P1):** add a one-line justification comment above the `.first()` on `locator('textarea')` at `DataTestIdValidation.spec.ts:250,324`.
- **Testreport framing (P2):** add the aggregation-rule paragraph plus per-row root-cause labels to the *Not Rendered* sections of the 4 testreports that currently lack them (ActionGroupTest, CRUDActionsTest, RelationTest, DebateTest). Use OperationParametersTest's testreport as the template.
- **Aggregation audit (P0):** for each of the 4 testreports, walk the model file's `relationKind="AGGREGATION"` targets and confirm each is either (a) asserted via its accessible `Info*` sidebar variant or (b) explicitly listed under *Not Rendered*. Close any silent gaps found.
- **Out of scope:** bulk replacement of `waitForTimeout` calls (P3 from the audit) — handled opportunistically on future touches per `feedback_playwright_wait_antipatterns.md`, not as part of this change.

## Capabilities

### New Capabilities
- `testid-validation-quality-standards`: the authoring rules every `DataTestIdValidation.spec.ts` and its accompanying `test-reports/testreport.md` must follow — locator hygiene, justified structural `.first()`, and root-cause-labelled testreport *Not Rendered* sections that cite the generator's `AGGREGATION` rule.

### Modified Capabilities
<!-- Requirements in the 5 existing *-testid-validation specs are not changing; only the test-code quality and testreport structure are. No spec-level behavior change, so no delta specs. -->

## Impact

- **Affected test files:** `models/ActionGroupTest/.../DataTestIdValidation.spec.ts` (5 line-level edits), `models/DebateTest/.../DataTestIdValidation.spec.ts` (2 inline comments). The other 3 spec files are unchanged by this proposal.
- **Affected testreports:** `ActionGroupTest`, `CRUDActionsTest`, `RelationTest`, `DebateTest` testreports gain an aggregation paragraph and root-cause-labelled *Not Rendered* rows. `OperationParametersTest` testreport is already compliant.
- **Model files:** read-only — `relationKind="AGGREGATION"` targets are enumerated from each `<Model>.model` to drive the audit.
- **Stability contract:** each modified spec must pass the standing 20× stability run unchanged (0 flakes).
- **Memory:** `project_aggregation_no_testid.md`, `feedback_playwright_wait_antipatterns.md`, and `feedback_no_first_workaround.md` are the governing references and are not modified by this change.
- **No generator changes, no runtime changes, no CI changes.**
