## Context

The Playwright e2e suites in 5 in-scope models (DebateTest,
OperationParametersTest, CRUDActionsTest, RelationTest,
ActionGroupTest) contain 31 hand-authored spec files using a mix of
locator strategies. Today's count (specs only, excluding the canonical
`DataTestIdValidation.spec.ts`):

| Method            |  Count |
|-------------------|-------:|
| `getByRole`       |  2,495 |
| `getByLabel`      |    604 |
| `getByText`       |     99 |
| `getByPlaceholder`|      2 |
| `getByTestId`     |    117 |
| **Total non-tid** |  **3,054** |

Every model element (form field, table, column, row/toolbar action,
filter dialog) is already emitted with a stable `data-testid` by the
JUDO React component library and catalogued in the auto-generated
`helpers/visualElementIds/VisualElementIds.ts` for each actor (e.g.
6,503 lines for ActionGroupTest).

Three other facts shape this design:

1. **Generated, regenerated, and committed are different.** The
   per-actor `playwright/helpers/` directory contains a mix of
   git-tracked and untracked files. `utils.ts`, `testIdHelpers.ts`,
   and `VisualElementIds.ts` are **untracked** in every actor — they
   are regenerated on every `mvn install -DmodulesGeneration=true`.
   `ApiHelper.ts` / `TableHelper.ts` are tracked in some actors only,
   via the `.generator-ignore` freeze mechanism. The only **always
   durable** surface this repo controls is `tests/*.spec.ts`.

2. **Framework chrome has no model testid.** "Add new filter",
   "Clear all", the `󰈲 Filter` button, MUI confirm dialogs ("Yes",
   "Ok"), MUI DataGrid row checkbox ("Select row"), pagination
   ("Go to next page"), inline-edit "Save", and lone-icon dropdown
   carets (`󰅀`, `󰍝`) are not in `VisualElementIds.ts` because they are
   not model-derived — they belong to the React component library and
   are not currently emitted with `data-testid` in this repo's
   generated source (verified: 0 `data-testid` strings in
   `src/` of any model's frontend).

3. **One stack, manual run.** The operator starts the full stack
   (`./judo.sh build start`, app on `http://localhost:8181`, Keycloak
   side-car). The implementation loop runs one Playwright spec at a
   time against that live stack with retries=0 for fast feedback.

## Goals / Non-Goals

**Goals:**
- All hand-authored Playwright spec files in the 5 in-scope models use
  `getByTestId` as the primary locator strategy wherever a testid
  exists in the generated `VisualElementIds.ts`.
- Exemptions for framework chrome and content assertions are explicit
  and bounded (named allow-list, see proposal).
- Each spec is verified green against the live local stack before being
  marked done.
- A live, append-correct progress report at
  `/home/balazs/Asztal/prompts/reports/canonize-e2e-locators-to-testid.md`
  reflects exactly what is done, what remains, and the per-spec
  conversion/exemption counts.
- Behaviour assertions inside each spec do not change.

**Non-Goals:**
- No changes to generated frontend or backend code.
- No changes to any `helpers/*.ts` in the e2e directories
  (regenerated; not durable).
- No new helper files / shim modules in this repo.
- No changes to `DataTestIdValidation.spec.ts` (already canonical).
- No upstream changes to the JUDO platform UI generator (separate
  effort, would shrink the exemption allow-list).
- No CI gate. We may add one later; this change does not.
- No changes outside the 5 in-scope models (ApplicationSelectionTest,
  CardsAndLabelsTest, SimpleOrderManagement, Sandbox untouched).
- No auto-commits. The operator commits.

## Decisions

### D1 — Edit-in-place, spec-by-spec
**Decision:** Modify each spec file directly. No shim, no `lib/`
folder, no extracted helpers.
**Rationale:** Operator constraint ("i dont want any new helpers just
replacing the filters and locators where its possible"). Keeps changes
minimal and reviewable; every diff is local to one file.
**Alternatives considered:**
- *New `playwright/lib/locators.ts` shim per actor* — rejected; adds
  new tracked files the operator explicitly does not want.
- *Patch upstream JUDO UI generator* — out of scope for this repo.

### D2 — Three-pass conversion per spec
For each spec, in order:

1. **Pass 1 — catalogue-backed substitutions.** Walk every non-testid
   locator call and apply this lookup against the actor's
   `VisualElementIds.ts`:
   - `page.getByRole('button', { name: '<label>' })` → if exactly one
     `actions.<*>.label === '<label>'` exists in the lexically nearest
     view/form/table imported in the file, replace with
     `page.getByTestId(<that>.actions.<*>.id)`.
   - `page.getByRole('textbox'|'spinbutton', { name: '<label>' })`,
     `page.getByLabel('<label>')` → if exactly one
     `form.<*>.label === '<label>'` exists in the lexically nearest
     form, replace with
     `page.getByTestId(<form>.<*>.id).locator('input')`.
   - `page.getByLabel('<label> *')` (required-field marker) — strip the
     trailing ` *` before lookup.

2. **Pass 2 — catalogue-gap detection.** For every remaining
   non-testid call, classify it:
   - **Genuinely external chrome** (D5 allow-list) → mark as exempt
     in the per-spec audit log, leave the locator untouched.
   - **Conceptually a model element but absent from the catalogue**
     (e.g. confirm dialog buttons, DataGrid row checkbox, pagination,
     inline-edit save, `󰁍 Back` action where the view doesn't expose
     it) → record a **`missing-catalog-entry`** finding in the report;
     leave the locator untouched.
   - **Ambiguous** (label ≥2 catalogue matches) → leave untouched,
     bucket as `ambiguous` (D3).

3. **Pass 3 — runtime validation.** Run the spec. For each test that
   fails, triage:
   - Playwright "locator resolved to 0 elements" on a converted
     `getByTestId(...)` call → **`missing-dom-testid`** finding. The
     catalogue claims the testid exists; the rendered DOM does not
     have it.
   - Playwright "strict mode violation: locator resolved to N elements"
     on a converted `getByTestId(...)` call → **`duplicate-dom-testid`**
     finding. The catalogue's promise of uniqueness is violated.
   - Any other failure (assertion mismatch, navigation race, network
     error) → ordinary regression triage; if caused by my conversion
     (e.g. wrong catalogue entry picked), revert that specific
     replacement and re-run.

   Findings are recorded in the report's Findings section with the
   spec name, line, original locator, catalogue path attempted, and
   error class. The operator triages each finding (`open` →
   `confirmed-bug` or `confirmed-exempt`) and the spec's locator is
   adjusted accordingly:
   - `confirmed-bug` → keep the `getByTestId(...)` call (test will
     keep failing until the platform fix lands; this is the *point*).
   - `confirmed-exempt` → revert to the original locator and add the
     spec+line to a per-spec exempt allow-list in the report.

### D3 — Ambiguity rule: leave it alone
**Decision:** When a label maps to ≥2 entries in `VisualElementIds.ts`
(e.g. two forms on one page both have a `name` field), do NOT guess.
Leave the original locator untouched and bucket it as `ambiguous`.
**Rationale:** Operator constraint ("Make every task and code change
you do as simple as possible"). A wrong testid that "looks right"
silently makes the wrong assertion pass.

### D4 — Surrounding-context disambiguation is optional, never silent
If the operator wants to convert an ambiguous call, they do it by hand,
guided by the audit output. The codemod itself never tries to resolve
ambiguity from surrounding `.locator(...)` / `.getByTestId(...)` chains
— too easy to get wrong, too hard to review.

### D5 — Permanent exempt allow-list (much narrower than originally proposed)
Only these stay exempt without becoming findings:

- **Keycloak login** — external auth surface; not JUDO-rendered.
- **MUI menu options / list items inside an open dropdown** — the
  option's identity is its data value (e.g. selecting a filter
  operation, picking an enum value); the catalogue does not enumerate
  per-value options, so `getByRole('option', { name })` stays.
- **`getByText(...)` content assertions** whose purpose is to verify
  visible text (not to interact with an element) AND which are already
  scoped inside a testid'd ancestor.
- **Lone-icon Select carets** (`'󰅀'`, `'󰍝'`) emitted by MUI inside an
  already-testid'd Select — functionally part of the parent component;
  could be reached via `.locator('button')` on the parent testid if a
  test ever needs to.

**Everything else moves to findings**, not exemptions — including:

- `getByLabel('Select row')` (DataGrid row checkbox) — candidate
  catalogue entry: a row's `select` sub-id.
- `getByLabel('Save')` (inline edit) — candidate: row action `save`.
- `getByLabel('Go to next page'|...)` (pagination) — candidate:
  table-level pagination controls.
- `getByRole('button', { name: 'Yes' | '󰄬 Ok' | 'No' | 'Cancel' })`
  (confirm dialogs) — candidate: per-confirm-dialog testid pair.
- `getByRole('button', { name: '󰁍 Back' })` when the catalogue's
  surrounding view doesn't expose a `back` action — candidate: a
  conventional `view.back` entry.
- `getByRole('button', { name: '󱪝' | '��' })` (lone icon-only
  buttons that are NOT MUI Select carets) — candidate: actual model
  action that the visible text fails to disambiguate.
- `getByRole('button', { name: '�� Add' | '�� Set' })` (relation
  pickers) — likely already in catalogue as selectorDialog actions;
  check and convert, otherwise log as missing.
- `getByRole('button', { name: '󰄂 Submit' })` (page-level submit) —
  should be a form action.
- `getByRole('button', { name: '󱭈 Filter (N)' | 'Add new filter' |
  'Clear all' })` — filter dialog chrome; catalogue has
  `actionApply`/`actionClearAll` for some filters.

### D6 — Iteration loop (per spec)
1. Convert the spec (Passes 1 + 2 from D2).
2. Run only that spec:
   ```bash
   cd models/<M>/application/e2e/<actor>/playwright
   pnpm playwright test tests/<X>.spec.ts --retries=0
   ```
3. Categorise each test result:
   - **Pass** — nothing to do; move on.
   - **Fail with "locator resolved to 0 elements"** on a converted
     `getByTestId(...)` call → `missing-dom-testid` finding. Record
     in report, present to operator for triage, await decision
     (keep test failing as a contract probe vs. revert to original).
   - **Fail with "strict mode violation"** on a converted
     `getByTestId(...)` call → `duplicate-dom-testid` finding. Same
     triage flow.
   - **Fail for any other reason** — likely my mapping error or
     pre-existing flake. Re-inspect the diff; if my error, revert
     the specific replacement and re-run. If pre-existing, note in
     chat (NOT a regression caused by this change).
4. Failures-during-implementation chatter stays in chat; the final
   per-spec entry in the report shows only the end-state plus any
   findings raised by that spec. (Operator directive: "in the end i
   only want to see the end result for each spec".)
5. Findings recorded mid-spec persist in the report's Findings
   section regardless of how the spec eventually settles.

### D7 — Spec ordering: smallest → largest
DebateTest (1) → OperationParametersTest (6) → CRUDActionsTest (2) →
RelationTest (5) → ActionGroupTest (17). Smallest model first lets us
shake out the codemod and audit format against the lowest-risk
surface.

### D8 — Report file: full rewrite each update; findings persist
**Decision:** Rewrite the report file in full after each spec
completes. No append-only / partial updates.
**Rationale:** Single source of truth; no risk of duplicate or stale
sections. The file is small (projected <500 lines including Findings)
so full rewrites are cheap.

The report has three top-level sections:
1. **Summary** — per-model and total progress + counts.
2. **Per-model spec status** — done/in-progress/pending with counts.
3. **Findings** — every `missing-catalog-entry`,
   `missing-dom-testid`, `duplicate-dom-testid` discovered to date,
   each with: spec file, line, original locator, catalogue path
   attempted (if any), error class, operator triage status
   (`open` / `confirmed-bug` / `confirmed-exempt`).

Findings carry across spec boundaries — once recorded, they stay in
the report until the operator triages them. A finding never
disappears silently because a later spec stopped reproducing it.

### D9 — No codemod tooling committed
The audit/codemod logic lives in this conversation as throwaway Node
one-liners or bash + ripgrep pipelines. No scripts added to the repo.
**Rationale:** Operator constraint on minimal additions. If we later
decide we need a permanent script, that's a separate change.

### D10 — `DataTestIdValidation.spec.ts` is the reference
When in doubt about the canonical pattern for any locator shape (form
input, action button, table column, filter dialog), the
`DataTestIdValidation.spec.ts` in the same actor is the source of
truth. Mirror its style.

## Risks / Trade-offs

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Wrong testid mapping silently turns a test into a no-op assertion | Medium | High | D3 ambiguity rule + every spec re-verified live; runtime failures classify as findings, not silent passes |
| Specs left "failing on purpose" because of `confirmed-bug` findings accumulate and block model-level green | Medium | Medium | Findings are tracked in the report with triage status; the operator decides per-finding whether to keep the failing probe or revert. The change does not require model-level green; it requires every spec to be either passing OR documented as blocked on a triaged finding. |
| Many `missing-catalog-entry` findings flood the report and overwhelm review | Medium | Low | Group findings by category in the report; deduplicate identical findings raised by multiple specs |
| `VisualElementIds.ts` regenerates and changes an ID we hard-coded | Low | Medium | IDs are derived from stable ESM xmi:id values; regeneration changes only when the model changes. Spec breakage on next run → re-map. |
| `pnpm playwright test --retries=0` is harsher than CI default (retries=4); pre-existing flaky specs that pass on CI fail locally | Medium | Low | If a converted spec fails only at retries=0 but passes with retries=4 AND the failure mode is unrelated to a testid lookup, flag as pre-existing flake (NOT a regression nor a finding) |
| Operator triage backlog (findings recorded but not triaged) | Medium | Low | The report shows triage status per finding; `open` findings are visible at the top of the section |
| Report file drift if the operator edits or moves it | Low | Low | Path is hard-coded; drift is operator-visible and self-correcting |
| 29 specs is a long tail; mid-stream priorities change | Medium | Low | Per-spec granularity means we can stop cleanly at any spec boundary and resume later |
| ActionGroupTest's 1,028 non-testid calls across 17 specs is the bulk of the work | High | Medium | Order smallest→largest (D7) so by the time we reach ActionGroupTest the heuristics, report format, and finding triage process are well-validated |
