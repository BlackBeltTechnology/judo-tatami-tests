## Context

Five `DataTestIdValidation.spec.ts` suites exist (ActionGroupTest, CRUDActionsTest, RelationTest, DebateTest, OperationParametersTest) with per-model `test-reports/testreport.md` files. All pass their 20× stability bars, but a cross-file audit against two constraints surfaced quality gaps that are narrow in scope but cross-cutting in impact:

1. **Generator aggregation rule** (per `memory/project_aggregation_no_testid.md`): entities targeted by `relationKind="AGGREGATION"` don't receive `data-testid` emission on access pages even though `VisualElementIds.ts` still exports constants for them. Only OperationParametersTest's testreport currently names this rule.
2. **Playwright + MUI resilient-testing guide** (per `memory/reference_playwright_mui_guide.md`): tests should avoid MUI auto-generated CSS classes (`.MuiDataGrid-*`, `.css-xxx-*`) and should not use `.nth()`/`.first()` as a duplicate-testid workaround. The standing exception (`feedback_no_first_workaround.md`) is that structural MUI duplicates — e.g. `<TextField multiline>`'s shadow textarea — can legitimately require `.first()`, but the usage needs an inline justification.

Concrete findings from the audit:

| File | Issue | Location |
|---|---|---|
| ActionGroupTest | `locator('.MuiDataGrid-virtualScroller')` CSS-class selector for table scrolling | `:83,153` |
| ActionGroupTest | `getByRole('row').nth(1|2)` row-by-index on static (non-virtualized) table | `:364,365,416` |
| DebateTest | `locator('textarea').first()` without justification comment | `:250` (and a sibling at `:324`) |
| ActionGroupTest, CRUDActionsTest, RelationTest, DebateTest | testreport *Not Rendered* section uses "not emitted" phrasing without labeling root cause or citing `AGGREGATION` | all four `test-reports/testreport.md` |

The change is narrow: 5 line-level code edits, 2 inline comments, and 4 testreport revisions. Stability must be preserved.

## Goals / Non-Goals

**Goals:**
- Encode the quality rules as a spec so future validation suites cannot silently re-introduce the anti-patterns.
- Eliminate the MUI CSS-class selectors and the row-by-index `.nth()` calls in ActionGroupTest.
- Annotate DebateTest's structural `.first()` with a one-line justification that references the MUI multiline-textarea rationale.
- Align the four non-compliant testreports to the OperationParametersTest template: explicit aggregation paragraph plus a root-cause label per *Not Rendered* row.
- Audit aggregated entities from each model's `.model` file against the corresponding testreport to close silent coverage gaps.
- Preserve the 20× stability bar (0 flakes) for every modified spec.

**Non-Goals:**
- Bulk `waitForTimeout` reduction across the suite — remains opportunistic per `feedback_playwright_wait_antipatterns.md`.
- Changes to generator behavior. The `AGGREGATION` testid suppression is documented, not fixed here.
- Changes to the five existing `*-testid-validation` specs. Their requirements describe generator behavior and are unchanged; this change only affects how tests are written and how testreports are structured.
- Refactoring test file structure, extracting shared helpers, or introducing Page Object Model scaffolding.
- New stability runs beyond post-edit regression. The 20× bar is already green.

## Decisions

### D1 — Replace `.MuiDataGrid-virtualScroller` with scrollable-element acquisition via testid context, not CSS class

**Context:** ActionGroupTest uses `page.getByTestId(ViewGalaxyTable.table.table._id).locator('.MuiDataGrid-virtualScroller')` to scroll the DataGrid horizontally to reveal off-screen columns. MUI CSS classes can change between versions (guide §6.1 anti-pattern).

**Decision:** Scope the scroll to the data-grid role scrolling container found relative to the testid container:
```ts
const tableScroller = page
  .getByTestId(ViewGalaxyTable.table.table._id)
  .locator('[role="rowgroup"], [role="grid"]')
  .first()
  .locator('xpath=ancestor-or-self::*[contains(@style, "overflow")]')
  .first();
```
This is still structural but is role-based, not class-based. **If this proves too brittle in the 20× run, fall back to `getByRole('grid').locator('div').filter({ has: page.getByRole('row') })` or, as a last resort, keep the `.MuiDataGrid-*` selector but add a `// MUI DataGrid internal — no role-based scroll container exposed` comment plus a CHANGELOG-style note in the testreport *Fallback Selectors* section. Document whichever path is taken in the spec and testreport.**

**Alternatives considered:**
- *Skip the scroll entirely* — rejected: we'd lose column-testid coverage for off-screen columns.
- *Use `page.mouse.wheel()`* — rejected: still requires identifying the target element; no net gain over selector choice.
- *Assert only on visible columns and document the others* — rejected: the scroll is cheap and gives us coverage we'd otherwise lose.

### D2 — Replace `getByRole('row').nth(N)` with content-filtered or testid-anchored row locators

**Context:** Three call sites use row-by-index (`:364,365,416`) on the Stars embedded table to check a row's checkbox and reveal bulk actions. The table is not virtualized, but row ordering depends on insertion and is not stable across reruns if parallel workers interleave.

**Decision:** Anchor the row by the star's created name (already in scope as `starName` from `faker.string.alpha(10)` with `TEST_DATA_PREFIX`). Replace with:
```ts
const starRow = starsTable.getByRole('row', { name: new RegExp(starName) });
await starRow.locator('input[type="checkbox"]').check();
```
For the two-row bulk-delete case, create two stars with distinct names and anchor each row by its own name. This makes the test deterministic under parallel worker interleaving and removes the dependency on DOM row order.

**Alternatives considered:**
- *Use row-level testid* (e.g., `stars.rowActions._id`) — rejected: row-level testids are per-action, not per-row; no row-identity testid is emitted.
- *Keep `.nth()` but add a comment* — rejected: the guide's §4 `.nth()` allowance is for virtualized DOM, which Stars table is not. Documenting an anti-pattern is weaker than fixing it when the fix is cheap.

### D3 — Annotate the structural `.first()` on `locator('textarea')` in DebateTest

**Context:** MUI `<TextField multiline>` renders two `<textarea>` nodes — a visible user-facing one and a hidden shadow textarea used for auto-sizing measurement. `.first()` is the correct disambiguator, but reads as a duplicate-testid workaround without context.

**Decision:** Add a one-line comment above each `.first()` usage:
```ts
// MUI <TextField multiline> emits a visible + shadow textarea; .first() selects the user-facing one.
await page.getByTestId(argFormGroup.description.id).locator('textarea').first().fill('pro desc');
```
The comment text is standardized so future readers and grep searches can find all structural `.first()` usages.

**Alternatives considered:**
- *Use `locator('textarea:not([aria-hidden="true"])')`* — considered: cleaner intent. Verify on one site first; if MUI's shadow textarea is consistently `aria-hidden` or has a predictable attribute, promote this to the canonical pattern and update the spec requirement accordingly.
- *Switch to `getByRole('textbox')`* — rejected: the parent testid already scopes the query; role-based would hop out of the scoped container needlessly.

### D4 — Testreport structure: aggregation paragraph + per-row root-cause label

**Context:** Four testreports use unstructured "not emitted" wording. OperationParametersTest's testreport is the only one that explicitly names the `AGGREGATION` rule.

**Decision:** Each *Not Rendered* section gains:
1. A boilerplate paragraph at the top, adapted from OperationParametersTest: names the aggregation rule, references `memory/project_aggregation_no_testid.md`, and enumerates the aggregated entities found in the model file.
2. A root-cause label column on every row, using one of five fixed categories: `AGGREGATION`, `createable=false`, `feature-gap`, `unreachable-via-sidebar`, `conditional`. Any new row must pick one.

The spec for this change codifies both the paragraph boilerplate and the five-category vocabulary so future testreports don't invent new categories ad-hoc.

**Alternatives considered:**
- *Free-form explanation per row* — rejected: what we have now. Leads to drift.
- *Machine-readable YAML frontmatter in testreports* — rejected: overkill for 5 files, no consumer.

### D5 — Aggregation audit: read each model, cross-check against the testreport

**Context:** For each of the 4 affected models, `relationKind="AGGREGATION"` targets must be enumerated from the `.model` file and verified against the testreport.

**Decision:** Per model, run (pseudo-code): for each AGG target entity `E`, confirm either the spec contains a `getByTestId(E*Table._id)` / `E*Form._id` / `E*View._id` assertion OR the testreport *Not Rendered* section lists `E*Table` / `E*Form` / `E*View` with the `AGGREGATION` label. Any entity that satisfies neither is a silent gap — add a *Not Rendered* row for it.

**Alternatives considered:**
- *Tooling: write a script that parses `.model` XMI and greps the spec* — rejected for this change: one-shot, 4 models, manual is faster. If the pattern recurs, promote to a shared script in a follow-up change.

### D6 — Validation: per-model 20× stability run post-edit

**Context:** Edits to ActionGroupTest (D1, D2) and DebateTest (D3) touch runtime locators and must not regress stability.

**Decision:** After code edits, run `for i in $(seq 1 20); do npx playwright test tests/DataTestIdValidation.spec.ts --retries=0 --reporter=list; done` in each edited model's playwright directory. Acceptance bar: 20/20 passes, 0 failures, 0 flakes. Update the testreport's stability table with new timings. CRUDActionsTest, RelationTest, and OperationParametersTest — no code edits, no new stability run required; but all four edited testreports have their final-summary statements updated to reflect the new *Not Rendered* categorization.

**Alternatives considered:**
- *One stability run across all 5 models* — rejected: only 2 models have code edits (ActionGroupTest, DebateTest). Running the unchanged models would waste ~30 minutes per model without signal.
- *Fewer iterations (5× or 10×)* — rejected: breaks the standing acceptance convention already documented in the testreports.

## Risks / Trade-offs

- **D1 role-based scroll container may be brittle** → fall back to the documented `.MuiDataGrid-*` + comment path. Record the fallback in the testreport's *Fallback Selectors* section with rationale. The 20× run will expose this risk immediately.
- **D2 row-by-name requires creating stars with globally unique names** → already the case (`TEST_DATA_PREFIX + faker.string.alpha(10)`), but the two-row bulk case needs two distinct faker calls. Enforce with a variable-name convention (`starName1`, `starName2`).
- **D3 inline comment bit rot** → future readers could delete the comment. Mitigation: the quality-standards spec codifies the requirement so a reviewer has a policy to point to.
- **D4 five-category vocabulary may prove insufficient** → if a new root cause emerges, extend the spec via a follow-up change rather than letting the category drift in-place.
- **D5 manual audit misses an entity** → mitigation: cross-check against `VisualElementIds.ts` exports, not just the spec. Any `*Form`/`*Table`/`*View` export for an aggregation target that is neither asserted nor listed is a gap.
- **Stability risk on ActionGroupTest** is the most material — the file has 44 `waitForTimeout` calls and the highest test count. If D1/D2 edits cause flakes, the correct response is to narrow the change (revert D1 to the fallback path) rather than bulk-replacing `waitForTimeout` (out of scope).

## Migration Plan

Not applicable — this change modifies test code and documentation only. No runtime artifacts, no deployed systems, no data migrations.

## Open Questions

- **D1 fallback selection:** confirm whether `[role="grid"]` descendants expose a role-based scroll container in the running MUI version before committing to the role-based path vs. the fallback. Resolvable by opening Playwright Inspector on the ActionGroupTest run locally — does not require a design decision now.
- **D3 aria-hidden pattern:** whether MUI's shadow textarea is reliably tagged (`aria-hidden` or equivalent) in the current MUI version. If yes, prefer the `:not([aria-hidden="true"])` pattern and update the spec's "structural .first() must be commented" requirement to "structural .first() preferred only when no attribute-based selector exists." Resolvable during D3 implementation; doesn't block the design.
