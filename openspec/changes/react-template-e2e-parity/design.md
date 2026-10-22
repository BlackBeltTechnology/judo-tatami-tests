# Design

## Context

`unified-testid-e2e-runtime` made the tatami suite executable against `judo-frontend-runtime` and
deferred the React template. This change lifts that deferral so one spec tree proves both engines.
Verified facts on disk:

| Fact | Evidence |
| --- | --- |
| React template coordinate is a release pin | root `pom.xml:34` = `1.0.0.20260515_121203_563d6ab2_develop` |
| The coordinate is baked into generated output | `models/RelationTest/application/e2e/pom.xml:25` carries it literally |
| Sibling templates already use the snapshot pattern | root `pom.xml:33`/`:35` = `1.0.0-SNAPSHOT`, both installed in `~/.m2` |
| Local build excludes React by construction | `build-frontend-runtime.sh` passes `-DfrontendType=runtime` |
| `frontendType` is single-valued | `judo-ng@unify-frontend-selection` rejects `react,runtime`; the runtime must be declared alone |
| Karaf needs three distinct ports per instance | `etc/org.ops4j.pax.web.cfg` (HTTP), `etc/org.apache.karaf.shell.cfg` (shell), `etc/org.apache.karaf.management.cfg` (RMI registry/server) |
| Assemblies are relocatable directories | `models/<M>/application/karaf-offline/target/assembly` can be copied and started with its own `KARAF_DATA` |
| `ApiHelper` already derives origin dynamically | `ApiHelper.ts` compares `new URL(page.url()).origin` against the response origin; no hardcoded port |
| Config already rejects a missing target | `playwright.config.ts` throws unless `PLAYWRIGHT_BASE_URL` is set and http(s) |

## Goals / Non-Goals

**Goals.** Make the React template a consumable snapshot; build each engine as its own stack; run the
identical spec tree against each; classify and repair failures in the owning engine; migrate every
checked-in Tatami Playwright test and shared helper to the canonical engine-neutral format; prove
`RelationTest` first and then all five Playwright-enabled models.

**Non-Goals.** No engine-specific spec files. No compatibility locators or engine conditionals. No
removal of React as the default legacy target. Changes to `judo-frontend-runtime` and
`judo-ui-react-template` are explicitly allowed when the shared suite proves that either engine owns
a contract or behavior defect.

## Decisions

### D1. Separate change rather than a new section in `unified-testid-e2e-runtime`

That change is mid-flight (23/41) and its remaining runtime work is gated on task 3b.6, a runtime
behavior question (filter-panel overlay vs. row selection) with no bearing on the React engine.
Folding the React phase in would queue it behind an unrelated blocker and make "accepted" ambiguous
for a proposal that currently states the React phase is deferred.

Chosen: a separate change that references the deferral and supersedes it for the React engine only.
The runtime change's own acceptance criteria remain untouched.

*Rejected:* extend `unified-testid-e2e-runtime`. Reason: couples two independently completable bodies
of work and inflates an already large change.

*Rejected:* wait for the runtime change to close first. Reason: the React template currently has no
executable coverage under the new grammar at all, and the paired template change is ready to land —
delaying only widens the drift window.

### D2. The React template is consumed as `1.0.0-SNAPSHOT`, following the established pattern

Two sibling templates are already pinned this way and locally installed. Applying the same pattern to
`judo-ui-react-template` keeps one mechanism rather than introducing a profile or a property switch.

The non-obvious part is that the root POM is **not** sufficient: the coordinate is rendered into
generated POMs, so `regenerate-project.sh` plus model regeneration is mandatory. This is precisely the
failure mode that makes a build "succeed" against the old released template and produce inexplicable
selector misses.

*Rejected:* a dedicated Maven profile toggling the coordinate. Reason: the generated-POM propagation
problem is unchanged, so a profile adds a switch without removing the real hazard.

**Amended (JNG-6411 CI).** SNAPSHOT is the local mode only. CI cannot resolve it (`Build project`
failed on `judo-esm-fullstack-project-template-common:jar:1.0.0-SNAPSHOT`). CI passes the three
template versions as `-D` overrides with published coordinates (`1.0.0.<ts>_<sha>_<branch>` of the
matching template PR, or the `develop` build once it merges), and the generated POMs take the same
value through regeneration. The committed default stays SNAPSHOT. Still no profile: one property per
template, overridden from the command line.

### D3. Frontend target becomes an argument of the local build script, not a second script

`build-frontend-runtime.sh` hardcodes `-DfrontendType=runtime`. The smallest change consistent with
the repo's simplicity rule is to make the target a parameter defaulting to today's behavior, so
existing invocations keep working and the other engine is one argument away. The value stays
single-valued: `react` **or** `runtime`, never both.

*Rejected:* a parallel `build-frontend-react.sh`. Reason: duplicates the pack-injection and readiness
logic; the two engines differ only in a Maven property.

### D4. One stack per engine, rather than co-hosting with mitigations

**Revised.** The original decision co-hosted both engines in one Karaf on one origin and then
mitigated the consequences: per-engine Playwright storage state to stop sessions crossing, serialized
engine runs plus a dataset reset between them to stop data residue crossing, and origin-attribution
verification to stop API waits crossing.

Each mitigation existed only because of co-hosting. Since `frontendType` no longer accepts
`react,runtime`, co-hosting is not producible anyway, so the topology becomes one stack per engine and
every mitigation is replaced by an isolation that the platform gives for free:

| Concern | Co-hosted mitigation | Separate stacks |
| --- | --- | --- |
| Session crossing | per-engine storage state + application-level key namespacing | one engine served at a time; each run starts from an empty storage state |
| Data residue crossing | serialize runs, reset between engines | runs are sequential anyway; reset before each engine's run |
| API wait crossing | verify origin attribution under co-hosting | one actor served at a time; not representable |
| Bundle shadowing | fail loudly on context-path collision | one engine's bundles per assembly |

Per-engine Playwright storage state is **kept** — not as isolation between engines, but because each
run should start from a known authentication state. Dataset reset is **kept** per stack, for baseline
determinism within one engine's own run.

**Amended: one engine at a time, one URL.** The two engines are never served at the same time, and
both serve the actor at `/{model}/{actor}` on the default Karaf port. Switching is: stop the running
stack, rebuild with the other `frontendType`, reset the test data, start. In CI this is one job per
engine, each on its own runner and default port. A setup with two stacks on one machine (offset ports,
separate `KARAF_DATA`) is not supported; it would only exist to save a rebuild and would bring back the
same-host coordination the separate-stack design removed.

Because the URL is shared across the switch, browser state of the previous engine is on the same
origin. Each run therefore starts from an empty Playwright storage state (already the case: 5.1), and
the engines are not expected to read each other's persisted state.

*Rejected:* keeping a separate runtime context path (`/{model}_runtime/{actor}`). Reason: it made the
runtime's URL differ from every other frontend's for a collision that single-frontend selection makes
impossible; #173 `d713e65` removed it.

*Rejected:* keeping co-hosting and reintroducing storage namespacing to support it. Reason: that is
the path that produced the unannounced forced-logout defect in the React template, and it makes an
end-to-end convenience the reason for an application-behaviour change in a shipped product.

*Rejected:* one shared backend stack with two frontend-only stacks. Reason: cross-origin API calls
would require CORS configuration and absolute backend URLs in the frontend config, undoing the
served-path-derived configuration the runtime just gained.

### D5. One-sided failures are classified, never absorbed

The suite's value is precisely that it detects engine divergence. A helper that tolerates both DOM
shapes, or a spec conditional on the engine, destroys that value while appearing to fix the test.
Therefore a selector resolving on one engine and not the other is a hard failure, triaged as either a
contract gap (element absent or differently identified) or a behavior defect (correctly identified,
behaves differently) — with the owning engine named. The next action is a fix in that engine's repo,
followed by rebuild and rerun; the test is not weakened.

The known divergences are the initial repair backlog, not accepted exceptions: inline-edit row
controls (React emits, runtime does not), unsaved-row temp-ID formats (three formats across two
engines), and staged single-containment persistence (below). They must be aligned in the owning
implementation before a dependent spec can count toward cross-engine acceptance.

Staged single-containment persistence is a runtime contract gap found while migrating
`CrudActionsOnSingleRelationsTest`. Creating a stored single containment (`BoxSingleRelations.lining`)
from the owner's view stages it via `~validate` on both engines. React then exposes the owner view's
`update` ("Save") action, which persists the staged child and makes the field's `view`/`delete`
actions reachable. The runtime issues `lining/~validate` followed by `BoxSingleRelations/~get`, which
discards the staged value — the field returns empty — and its owner view emits no `update`/`cancel`
action at all, only `back`/`refresh`/`delete`. There is therefore no user-reachable path to persist a
staged single containment in the runtime. Per D5 this is a contract gap owned by
`judo-frontend-runtime`; the spec is not weakened to accommodate it. The sibling *collection*
containment (`BoxManyRelations.items`) does expose owner-level save on both engines and passes, which
localizes the gap to the single-containment field rather than to staging in general.

### D6. RelationTest first, then the complete five-model matrix

The runtime migration piloted on RelationTest before touching the other four models. Repeating that
sequence keeps the failure surface interpretable: a broad first run would mix template-grammar gaps,
model-specific spec debt, and infrastructure problems into one unreadable result. The pilot is only
a gate: after it passes on both engines, the same process is mandatory for `ActionGroupTest`,
`CRUDActionsTest`, `OperationParametersTest` and `DebateTest`. Acceptance requires all five
Playwright-enabled models (`playwrightTest: true` in `test-models.yaml`; SimpleOrderManagement has no
Playwright tree).

### D7. Full disposable test-data reset before each stack's own run

Each engine's CI job stops its Karaf, deletes its disposable Karaf test data directory, restarts,
reinstalls the features and re-seeds the known baseline before its run. With separate stacks this is
no longer about the other engine's residue — it is about starting from a determinate baseline so a
failure is attributable within one engine's own run. It is slower than targeted API cleanup but cannot
leave stale rows. CI contains no valuable persistent data, so correctness wins over optimization.

The same command is available locally, but it must print a destructive warning because it removes all
local test data, including manually created records. It never removes source code, models or project
configuration.

### D8. The migration unit is the complete Tatami Playwright corpus

The canonical RelationTest specs establish the migration pattern, but they do not reduce the final
scope. Every checked-in `.spec.ts` and shared Playwright helper under the five Playwright-enabled
models must be migrated. Pre-existing skipped tests are included because stale locator code hidden
behind `test.skip` would immediately restore engine coupling when the product issue is resolved.

Canonical specs obtain stable model metadata from generated visual-element metadata, normalize it
through the shared helper facade, and discover signed or temporary row identity from the rendered
canonical row/cell contract when response identity is not authoritative. They do not construct
selectors from nested `VisualElementIds.*._id` chains, icon-font glyph names, raw model paths,
positional indexes, engine branches, or fallback locator lists.

A legacy-locator inventory is an acceptance gate. It scans all migrated specs and helpers and must
return zero prohibited patterns.

**Amended: how the gate is enforced.** `verify-no-legacy-locators.sh` discovers the models from
`models/*/application/e2e/*/playwright` and scans every `.ts` under each actor's `playwright` tree
except `node_modules` (support modules such as `tests/extraUtils.ts` run too). The manually dispatched
E2E workflow cannot fail a pull request, so the gate is a job in `build.yml.hbs` (`pull_request`
trigger), on checked-in files, before generation. It enforces a list of models declared clean; a model
joins the list once it reaches 0 hits. The shared `TableHelper.ts.hbs` is rewritten once on canonical
ids; its five copies are `.generator-ignore`d, so they are copied from the template output rather than
regenerated. A structural selector is allowed only directly relative to a canonical id (the `input` of
a cell found by id, `aria-busy` of the grid found by id). A legacy test may be replaced rather than mechanically rewritten
when one canonical spec preserves the same behavioral contract; in that case the duplicate legacy
test is removed and the replacement is recorded. Product-level skips may remain only with their
documented reason and canonical locator implementation.

## Risks / Trade-offs

| Risk | Mitigation |
| --- | --- |
| A stale generated coordinate makes the run resolve the old released template, so contract-correct specs fail inexplicably. | Explicit verification task: after regeneration, assert no generated POM retains the previous timestamped coordinate. Elevated to a spec requirement ("A stale generated coordinate is detectable"). |
| A per-engine assembly install fails or an actor is half-served. | One engine's bundles per assembly, so there is no shadowing case; a failed bundle install is specified to fail loudly. Readiness is confirmed against the backend API, not the actor root. |
| ~~Cross-engine API leakage looks like a selector failure.~~ | Eliminated by topology: one actor per origin, so no other engine's traffic exists to satisfy a wait (D4). |
| Dataset residue produces flaky failures within one engine's run. | Reset to a known baseline before each stack's own run (D7). |
| Two engine runs double the total build time. | Accepted. Runs are sequential on one machine; in CI the per-engine jobs may run on separate runners. No co-running setup is offered to save time. |
| A switch leaves the previous engine answering on the shared URL. | The switch stops the previous stack and waits for the port to be free before starting (`stop_other_models` / `wait_for_free_port` in the runner); readiness is confirmed against the backend API of the new stack. |
| The legacy-locator gate counts lines per pattern, and overlapping patterns can count a line twice. | The figure is reported as "pattern hits", not locators. The gate only has to reach 0, where the overcount does not matter. |
| The paired React change lands partially, so some table primitives resolve and others do not. | The dependency is stated as mandatory sequencing; the pilot's first task is a React-side DOM audit that enumerates which element classes actually emit, before any spec is run. |
| Regeneration churns files unrelated to the coordinate change. | Idempotency check (second regeneration is a no-op) and confirmation that no `models/Sandbox` output becomes tracked, per the existing `generator-template` spec. |

## Migration Plan

1. Land and locally install `judo-ui-react-template@emit-canonical-table-testids` as `1.0.0-SNAPSHOT`
   (local mode; CI overrides with published builds, D2).
2. Pin the coordinate in the tatami root POM; regenerate; verify no stale coordinate survives.
3. Parameterize the frontend target in the local build script; build RelationTest once per engine.
4. Assemble and start each engine's stack; confirm its actor root and backend readiness.
5. Run the React-side DOM audit for RelationTest and record per-element-class coverage.
6. Reset/re-seed each stack, then run the RelationTest pilot against each engine, retries disabled.
7. Repair every one-sided failure in the owning runtime or React-template repo; rebuild and repeat
   until RelationTest passes on both engines.
8. Finish migrating every remaining RelationTest spec and helper; remove superseded legacy copies and
   pass the zero-result legacy-locator inventory, including pre-existing skipped tests.
9. Repeat the migration, inventory, reset, run and repair loop for the remaining four
   Playwright-enabled models.
10. Extend the generated CI workflow with a second, independent per-engine job; regenerate and
    validate.
11. Document the engine switch (stop, rebuild with the other `frontendType`, reset, start, same URL), the
    full-reset warning, the full-suite migration rule and resolved differences.

## Resolved Decisions

- CI runs `RelationTest` first and then all five Playwright-enabled models (D6).
- CI uses a full disposable Karaf test-data reset and re-seed before each stack's own run (D7).
- Each engine is deployed as its own stack; co-hosting is not used and is not producible (D4). The
  engines run one at a time, on the same port and the same `/{model}/{actor}` URL (D4, amended).
- CI resolves the templates from published builds; SNAPSHOT is local only (D2, amended).
- The legacy-locator gate is a pull-request job in `build.yml` over the declared-clean models (D8, amended).
- Acceptance requires migration of the complete Tatami Playwright corpus and a zero-result
  legacy-locator inventory, including locator code in skipped tests (D8).
- Inline-edit and temp-ID differences are implementation defects to align, not permanent
  engine-specific exceptions (D5).
