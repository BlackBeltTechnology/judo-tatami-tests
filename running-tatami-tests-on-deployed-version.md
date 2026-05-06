# Run Playwright E2E suite against deployed JUDO Tatami Tests

## Mission
Run all Playwright E2E tests in this repo against the **deployed** JUDO Tatami Tests environment instead of a local Karaf, identify failures, fix what can be fixed **inside spec files only**, and produce per-model failure reports that group failures by root cause. The acceptance gate is **0 failed / 0 flaky / 0 retried at `--retries=0`** for every one of the 5 e2e-enabled models.

You may **not** redeploy. The deployed site is built from a pinned commit (currently `1.0.0.20260426_051627_dc32c090_develop`). Any changes you make to generator templates, Handlebars files, or model files will have **no effect** on what's being tested.

**Editable surface (this run):** only `playwright/tests/**/*.spec.ts` files. Helpers, fixtures, configs, generated code, models, and templates are explicitly out of scope — see Hard rules. If a failure cannot be fixed under that constraint, it is **deferred**, documented with a recommended fix location, and reported — not bypassed.

## Target environment
- `APP_URL=https://tatami-tests.judo.technology`
- All `playwright.config.ts` files already read this var. They append the per-actor path automatically (e.g. `${APP_URL}/ActionGroupTest/God`). No code changes needed.
- Confirmation page (lists every actor + health): https://tatami-tests.judo.technology/apps
- No Keycloak credentials required from you — anonymous actors work without auth, and authenticated actors will hit the deployed Keycloak with whatever the test specs already do for login. If a test fails purely because of missing creds, report it under root-cause class **AUTH** and skip.

## Models in scope (5)
Run only the actors that have spec files under `playwright/tests/`:

| Model | Actor | Test count | Path |
|---|---|---:|---|
| ActionGroupTest | God | 17 | `models/ActionGroupTest/application/e2e/action_group_test__god__god/playwright` |
| OperationParametersTest | Actor | 7 | `models/OperationParametersTest/application/e2e/operation_parameters_test__actor/playwright` |
| RelationTest | Actor | 6 | `models/RelationTest/application/e2e/relation_test__actor/playwright` |
| CRUDActionsTest | Actor | 3 | `models/CRUDActionsTest/application/e2e/crudactions_test__actors__actor/playwright` |
| DebateTest | Actor | 2 | `models/DebateTest/application/e2e/debate_test__actor/playwright` |

Process them **one model at a time** in the order above (smallest blast-radius last is fine; pick ascending by test count or as listed — your call). Do not interleave models.

## Run flags (override config defaults)
For every Playwright invocation use:
```
APP_URL=https://tatami-tests.judo.technology \
  npx playwright test \
    --workers=3 \
    --retries=0 \
    --trace=on \
    --reporter=list,html
```
- `--retries=0` overrides the config's `retries: 4` so flakiness is exposed on the first attempt — this is the gate, not a debug aid
- `--workers=3` is the cap
- `--trace=on` so we get a trace zip for every test (not just retries)
- `--reporter=list,html` for live console + browseable report

## Per-model loop
For each model in scope:

1. **Pre-flight cleanup (deployed-side data)**
   - Before the first run of this model, navigate to the actor's deployed URL and delete any obvious leftover test entities you can identify (records with names matching test fixtures, `e2e-*`, `test-*`, or whatever conventions the specs use). If no UI affordance for cleanup exists, skip and note it in the report.
   - This is a one-shot best-effort step; do not block on it.

2. **Local artifact cleanup**
   - In the model's `playwright/` directory, delete `test-results/`, `playwright-report/`, and any `traces/` folder. We want clean per-iteration artifacts.

3. **Full-suite run**
   - Run the whole suite for this model with the flags above.
   - Capture pass/fail/skip counts.

4. **Failure triage**
   - For each failing test, open its trace zip (`test-results/<test-name>/trace.zip`) and read:
     - Final error message
     - Last action before failure
     - Network errors (4xx/5xx)
     - Console errors
   - Group failures by **root cause** (see categories below).
   - For each root-cause group, decide: **fixable test-side?** Yes / No.

5. **Apply fixes (spec-only)**
   - Edit **only** `playwright/tests/**/*.spec.ts` files in the model's `playwright/` directory.
   - Do **not** edit:
     - any file under `playwright/helpers/**` (utils, fixture wrappers, helper utilities)
     - `playwright/playwright.config.ts`
     - any file under `playwright/fixtures/**`, `playwright/setup/**`, `playwright/global-setup.*`, `playwright/global-teardown.*`
     - generated React frontends or any generated source
     - generator templates (`generator-template/`)
     - generated POMs / workflows
     - model files (`*.model`, `*.judo`)
     - judo framework source
   - If a fix requires any of the above, mark the failure as **"deferred — needs helper / config / template / app change"**, name the fix location, and move on. Do **not** work around it by inlining helper logic into the spec just to satisfy the gate.

6. **Targeted re-run**
   - Run only the tests you just fixed:
     ```
     APP_URL=… npx playwright test path/to/spec.ts:lineNumber --workers=3 --retries=2 --trace=on
     ```
     or use `-g "<test name>"`.
   - Repeat steps 4–6 up to **3 fix-iterations** per model. Stop iterating earlier if no progress between iterations (same failures, same root cause).

7. **Post-model cleanup (deployed-side data)**
   - After the last iteration of this model, do another best-effort UI cleanup of leftover test records on the deployed site, same approach as step 1.

8. **Write per-model report** — see Reporting section below.

Then move to the next model.

## Root-cause categories (use these labels)
Apply consistently across all models so the final summary can aggregate:

- **AUTH** — login/session/Keycloak issue (e.g. credentials missing, redirect loop, 401)
- **DATA** — leftover or missing test data on the deployed DB (cleanup didn't run, fixture collision, unique constraint)
- **TIMING** — race condition, debounce, missing `await`, element appears/disappears between actions
- **LOCATOR** — selector no longer matches the deployed DOM (testid drift, label change, MUI version difference)
- **NETWORK** — API 4xx/5xx, timeout, intermittent connectivity to deployed backend
- **RENDERING** — visual element never appears or appears in wrong position (likely deployed-app bug, not fixable test-side)
- **APP-BUG** — deployed app behaves wrong (operation fails, validation skipped, etc.) — **not fixable test-side**, report only
- **TEST-BUG** — spec itself is wrong (bad assertion, wrong field name, etc.) — fixable test-side
- **UNKNOWN** — couldn't determine root cause from trace; needs human

If a failure spans categories (e.g. TIMING + LOCATOR), pick the *primary* one and mention the secondary in the description.

## Reporting

Write one markdown file per model at:
```
models/<Model>/application/e2e/<actor>/playwright/test-reports/deployed-run-<YYYY-MM-DD-HHMM>.md
```

Each report contains:

```markdown
# <Model> — Deployed E2E Run — <timestamp>

**APP_URL:** https://tatami-tests.judo.technology
**Deployed build:** <read from /apps page if possible, else "unknown">
**Iterations:** <N>

## Summary
| Iteration | Passed | Failed | Skipped | Duration |
|---|---:|---:|---:|---:|
| 1 (full suite) | … | … | … | … |
| 2 (re-run fixed) | … | … | … | … |
| … | | | | |

Final state: **X passed / Y failed / Z skipped**

## Failures grouped by root cause

### <CATEGORY> — <N> failures
**Shared root cause:** <one-paragraph description of what's actually wrong>

**Affected tests:**
- `path/to/spec.ts > test name` — <one-line specifics>
- …

**Trace highlights:** <key error message, last action, network status>

**Fix applied:** <description of test-side change, or "deferred — needs app/template change">

**Verification:** <pass/still failing/not retried>

---

(repeat per category)

## Deferred / out-of-scope
List failures that need non-test changes (template, model, framework). For each:
- Test name
- Root-cause hypothesis
- Recommended fix location (template path, generator hook, etc.)
- Whether it reproduces locally too (if known)
```

After all 5 models are done, also write a **top-level rollup** at:
```
e2e-deployed-rollup-<YYYY-MM-DD-HHMM>.md
```
with one section per model linking to the per-model report, plus a global root-cause-frequency table so we can see if e.g. "LOCATOR — testid drift" dominates across all models.

## Hard rules
- **Spec-only edit surface.** The only files you may modify are
  `models/<Model>/application/e2e/<actor>/playwright/tests/**/*.spec.ts`
  and the per-model / rollup report markdown files. Forbidden:
  - `playwright/helpers/**`
  - `playwright.config.ts`
  - `playwright/fixtures/**`, `playwright/setup/**`, `playwright/global-setup.*`, `playwright/global-teardown.*`
  - generator templates, generated code, model files, framework source
  Helper / config / template-level fixes are **deferred** to follow-up openspec changes.
- **No template edits.** No `generator-template/`, no `regenerate-project.sh`, no model `.judo` files.
- **No commits.** Leave changes uncommitted; the user will review and stage manually.
- **No `git push`.** Ever.
- **Don't re-run the full suite for a model after the first iteration during fixing** — only re-run specs you actually changed. The **final** verification IS a full-suite re-run at `--retries=0`.
- **Max 3 fix-iterations per model.** If still failing, document and move on.
- **Don't disable / skip / `.fixme` failing tests** to make them "pass". If you genuinely think a test is invalid, document it in the report and leave it failing.
- If a model's suite fails to even start (config error, missing dep), `npm install` inside the model's `playwright/` dir, then retry once. If still broken, report and skip the model.
- Before the first run of any model, check whether its `playwright/node_modules` exists; if missing, run `npm install` in that directory first. Do this for all 5 models up front so iterations aren't delayed.

## Context discipline (keep this session under 200k tokens)
E2E runs produce huge output (per-test traces, html reports, network logs). To stay lean:

- **Always redirect Playwright output to a log file**, then read only the tail / grep for failures:
  ```
  APP_URL=… npx playwright test … 2>&1 | tee playwright-run.log
  ```
  Then inspect with `tail -200 playwright-run.log` or `grep -E '✘|FAIL|Error:' playwright-run.log`. Never paste the full log into context.
- **Don't read full trace zips.** Extract only what you need:
  - `unzip -p trace.zip trace.network` → grep for non-2xx
  - `unzip -p trace.zip trace.stacks` → top frames
  - `unzip -l trace.zip` to see what's inside before pulling anything
  Avoid loading screenshots / video into context unless absolutely necessary for diagnosis.
- **Read spec files once.** When fixing, prefer `Edit` with small `oldText` matches over re-reading the whole file. If you must re-read, use `offset` + `limit`.
- **Treat earlier models as done-on-disk.** Once a model's report is written, do not re-read it or its specs unless the rollup needs it. The rollup can be assembled by `grep`/`head` on the per-model report files, not by reading them in full.
- **Don't `cat` anything > 200 lines.** Use `head`, `tail`, `grep`, `wc -l` first; targeted `Read` with `offset`/`limit` second.
- **Suppress noisy install output.** `npm install 2>&1 | tail -5` is enough; failures will surface in the tail.
- **Don't keep raw run output in messages back to the user.** Summarize: "X passed, Y failed, top failures: A, B, C". User can open `playwright-run.log` or the html report locally.
- If you find context filling up mid-loop, **write a short hand-off note to disk** (e.g. `models/<X>/.../playwright/test-reports/in-progress.md`) capturing what you've decided so far, then continue — you can re-orient from disk rather than carrying everything in memory.

## Soft conventions
- Prefer minimal diffs. If a locator drift can be fixed with a one-line testid swap, do that — don't refactor the spec.
- Reuse existing helpers in the model's `playwright/` dir before adding new ones.
- When in doubt about whether something is APP-BUG vs TEST-BUG, default to APP-BUG and let the user re-classify.

## Done criteria
- All 5 models have a per-model report.
- Top-level rollup exists.
- For each model, the **final** full-suite run at `--retries=0` against the deployed environment reports **0 failed / 0 flaky / 0 retried**.
- Any failure that could not be fixed under the spec-only edit constraint is documented as deferred, with root cause + recommended fix location named, and clustered into one proposed follow-up openspec change per cluster in the rollup.
- No edits outside the spec-only surface (see Hard rules).
- No commits / pushes.
