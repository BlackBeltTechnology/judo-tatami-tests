# Run the unified E2E suite against the React template as a second engine

## Why

`unified-testid-e2e-runtime` established the canonical `data-testid` grammar and made the tatami
Playwright suite executable against `judo-frontend-runtime`. It explicitly deferred the React
template ("The React template is explicitly deferred (PDF §5)").

That deferral is now the blocking gap. The platform's requirement is that **both engines render the
same page with the same identifiers**, so one spec tree proves both. A suite that only runs against
the runtime cannot detect React-side drift, and the React template — which is still the production
frontend for every existing deployment — has no executable E2E coverage under the new grammar at all.

The React side of the contract is being closed in the paired change
`judo-ui-react-template@emit-canonical-table-testids`, which adds the missing table-interior emission
(grid rows, cells, selection cells, filter-panel inputs) and resolves the row-action grammar to
`::action::<role>`. This change makes that work **provable**: it wires the React template in as a
consumable snapshot, builds each engine into its own deployment, and runs the identical checked-in
spec files against each.

### Revised execution topology (supersedes the co-hosted version of this change)

This change originally built both engines into **one Karaf assembly**, served them from one origin on
distinct context paths (`/RelationTest/Actor/` and `/RelationTest_runtime/Actor/`), and dealt with the
consequences: shared `localStorage`, a shared backend dataset, cross-engine API-wait attribution, and
mandatory serialization with a full dataset reset between engine runs.

That is replaced by **one deployment per engine**. The `judo-ng` change `unify-frontend-selection`
no longer supports declaring `react,runtime` together, so each engine is built with its own
`-DfrontendType=<engine>` and started as its own stack with its own dataset.

The co-hosting problems disappear rather than being mitigated:

| Co-hosted design | Separate stacks |
| --- | --- |
| Shared origin ⇒ shared `oidc.user:{authority}:{client_id}` ⇒ application-level storage namespacing required | Only one engine is served at a time, so two live sessions cannot collide; **no namespacing anywhere**. Tests start each run from an empty storage state |
| Shared dataset ⇒ engine runs must be serialized with a reset between them | Each engine's run starts from its own reset dataset; the run order does not matter |
| Both actors expose the same API from one origin ⇒ API waits can cross-satisfy | One actor per origin; cross-satisfaction is not representable |
| One assembly carrying both engines' bundles | One assembly per engine, single frontend bundle set each |

**The two engines never run at the same time, and they have the same URL.** A project selects one
frontend; after the migration the goal is that switching between the two modes is a rebuild with the
other `frontendType`, nothing else. Both engines serve the actor at `/{model}/{actor}` (the runtime's
`_runtime` context path was removed by `judo-esm-fullstack-project-template` `d713e65`), on the
default Karaf port. Bookmarks, `PLAYWRIGHT_BASE_URL`, Keycloak redirect URIs and documentation are
therefore engine-independent. A two-engine run is: build engine 1, reset, test, stop; build engine 2
on the same port and URL, reset, test, stop. In CI the same sequence is one job per engine; the jobs
may be scheduled on separate runners, but no setup runs both stacks on one machine.

Two concrete obstacles remain and drive the scope:

1. **The React template version is pinned to a release timestamp and baked into generated POMs.**
   The root `pom.xml` pins `judo-ui-react-template-version` to
   `1.0.0.20260515_121203_563d6ab2_develop`, and that value is rendered into generated files —
   `models/RelationTest/application/e2e/pom.xml:25` carries it literally. Changing only the root POM
   is insufficient; regeneration is required or the actor build silently resolves the old release.
   The sibling templates (`judo-ui-e2e-template`, `judo-esm-fullstack-project-template`) are already
   pinned to `1.0.0-SNAPSHOT` and installed locally, so the pattern is established.

2. **The local runtime build script hardcodes one engine.** `build-frontend-runtime.sh` passes
   `-DfrontendType=runtime`, so only the runtime frontend is generated and built, and the React
   engine cannot be produced by the same flow. The target must become an explicit caller-supplied
   argument so the same script produces either engine's stack. `frontendType` remains single-valued;
   `react,runtime` is rejected by the generator.

## What Changes

- **MODIFIED** `runtime-e2e-execution`: the target boundary generalizes from "the runtime actor" to
  "either engine's actor, selected by `PLAYWRIGHT_BASE_URL`". The same checked-in spec files run
  against both; no engine-specific spec tree, no engine-conditional branching inside specs.
- **NEW** `cross-engine-parity`: the requirement that a spec's outcome depends only on the model and
  the data, not on the rendering engine; that a selector resolving on one engine and not the other is
  a contract failure attributable to a named engine; and that documented divergences are enumerated
  rather than silently worked around.
- **MODIFIED** `generator-template`: the React template version becomes a build-configurable
  coordinate consistently across root and generated POMs, and the generated CI workflow gains a
  React-target job alongside the runtime job.
- **MODIFIED** `distribution`: a model's Karaf feature carries exactly the declared engine's actor
  bundles, and the assembly is reproducible per engine, so two engine stacks can be produced from one
  source tree without either engine's install failing silently.
- Acceptance runs in two stages: `RelationTest` proves the wiring first, then the same process is
  mandatory for all five Playwright-enabled models (`ActionGroupTest`, `CRUDActionsTest`,
  `OperationParametersTest`, `RelationTest`, `DebateTest`). The change is not complete
  after the pilot alone.
- **All checked-in Tatami Playwright tests are migration scope, not only the pilot subset.** Every
  existing spec and shared helper in all five Playwright-enabled models must use the canonical,
  engine-neutral selector and interaction contract. This includes locator code inside pre-existing
  skipped tests: a skip may continue only for its documented product issue, never because its
  implementation still depends on the legacy React DOM.
- Migration is complete only when an automated inventory reports zero legacy icon-font/glyph
  locators, zero direct generated nested `VisualElementIds.*._id` selector construction, zero raw
  model-path `data-testid` selectors, and zero positional or accessible-name fallback used to bridge
  engine DOM differences. Generated visual-element metadata may remain as typed source metadata, but
  selectors must be built through the canonical helper facade and rendered transfer identities.
- Any selector or behavior difference found by the shared suite is fixed in the owning
  implementation (`judo-frontend-runtime` or `judo-ui-react-template`). Engine conditionals,
  fallback locators and permanent divergence skips are not acceptable substitutes.
- Local tooling: `build-frontend-runtime.sh` gains an explicit frontend-target selection instead of a
  hardcoded `runtime`, and the two-engine run flow is documented reproducibly.

## Capabilities

### New Capabilities

- `cross-engine-parity`: engine-independence of spec outcomes, per-engine failure attribution,
  enumerated divergences, and the requirement that both engines are exercised from one spec tree.

### Modified Capabilities

- `runtime-e2e-execution`: engine-neutral target selection and per-engine deployment isolation.
- `generator-template`: consistent template-version propagation and the React CI job.
- `distribution`: per-engine Karaf assembly production from one source tree.

## Impact

### Kapcsolódó implementációs repók

Az elfogadási futásban talált hibákat az alábbi helyi repókban kell kivizsgálni és javítani:

| Terület | Helyi repó |
| --- | --- |
| Model-driven frontend runtime és `@judo/test-ids` | `/Users/dunaibence/Documents/projektek/blackbelt/judo-frontend-runtime` |
| Fullstack projektgenerálás, frontend-target és Karaf-huzalozás | `/Users/dunaibence/Documents/projektek/judo-ng/template/judo-esm-fullstack-project-template` |
| Klasszikus React frontend generátor | `/Users/dunaibence/Documents/projektek/judo-ng/template/judo-ui-react-template` |

Ezek munkapéldányok és fejlesztési helyek, nem hordozható buildkonfigurációk: abszolút elérési
útjuk nem kerülhet generált POM-ba, workflow-ba vagy kiadott artifactba.

- **Depends on the paired change.** `judo-ui-react-template@emit-canonical-table-testids` must land
  and be installed as `1.0.0-SNAPSHOT` first; until then five `TableHelper` primitives (`getRow`,
  `getCell`, `getSelectionCheckbox`, `getFilterValueInput`, `expectEmpty`) match zero elements on the
  React engine and no table-driven spec can pass. Sequencing is mandatory, not preferential. **Only
  the test-id emission half of that change is depended on** — its browser-state namespacing is
  withdrawn by `judo-ng@unify-frontend-selection` and must not be relied on here.
- **Archive order.** The `runtime-e2e-execution` delta MODIFIES requirements that
  `unified-testid-e2e-runtime` ADDS ("One target-neutral Playwright suite", "Documented reproducible
  run flow"). `unified-testid-e2e-runtime` must be archived first; until then `openspec validate`
  reports that archive would refuse this delta, which is expected.
- **Depends on single-frontend selection.** `judo-ng@unify-frontend-selection` owns the
  `frontendType` contract this change consumes. Because it rejects `react,runtime`, a co-hosted
  assembly is not producible and the separate-stack topology is the only supported one.
- **Regeneration surface.** Changing the React template coordinate touches every generated model and
  application POM. Regeneration must be idempotent and must not track `models/Sandbox` output, per
  the existing `generator-template` spec.
- **Per-engine dataset.** Each engine stack owns its own backend and its own disposable dataset, so
  engine runs no longer contend. A run still begins from a known baseline: the stack's disposable test
  data directory is deleted and re-seeded before its own run, which is what makes a failure
  attributable. This loses only disposable test data; source code, models and configuration are
  unaffected. A local run must warn before deleting its local test data.
- **Build cost doubles.** Two engine stacks mean two full application builds and two Karaf
  assemblies, each with its own JVM, Liquibase run and embedded database. In CI the two jobs run
  independently, so wall-clock time is unchanged where runners are available, but total consumed
  runner capacity roughly doubles. Where only one runner is available the jobs serialize.
- **Engines are switched, not co-run.** Same port, same URL, one stack at a time. Concurrent local
  stacks with offset Karaf ports are out of scope; the switch must stop the previous stack first so the
  new one never answers on a half-replaced deployment. Because the URL is shared, a browser profile or
  Playwright storage state from the previous engine is discarded at the switch.
- **The generated E2E workflow still targets `/{model}_runtime/{actor}`**
  (`github/workflows/playwright-e2e.yml.hbs:123`). Once #173 merges that path no longer exists, so
  every runtime job would hit a 404. It moves to `/{model}/{actor}`, the same path the React job uses.
- **Template versions: SNAPSHOT locally, published builds in CI.** The `1.0.0-SNAPSHOT` pins (D2) work
  only with templates installed from local working copies. The branch's `Build project` run fails on
  `Could not find artifact …:1.0.0-SNAPSHOT`. CI therefore overrides the three template versions with
  published coordinates (a `develop` build, or the feature build of the matching template PR), while
  the committed default stays SNAPSHOT for local work.
- **Legacy-locator gate.** `verify-no-legacy-locators.sh` (task 6.13) exits 2 with no arguments because
  its built-in list contains `SimpleOrderManagement` (no Playwright tree) and lacks `DebateTest`. It
  is also untracked. Measured per model it reports 1282 pattern hits in 31 files: ActionGroupTest 1051,
  DebateTest 132, OperationParametersTest 72, RelationTest 21, CRUDActionsTest 6. The shared
  `TableHelper.ts` (6 hits, identical in all five models) is a large part of the "done" models' residue.
- **Known divergences carried in from the runtime side.** Two are already documented in the paired
  change and constrain what can be asserted identically:
  - Inline-edit row controls (`edit`/`save`/`cancel`) exist in the React template but have no runtime
    counterpart — the runtime drives inline editing through `rowModesModel`/`processRowUpdate` with
    no per-control test ID.
  - Unsaved-row `__tempId` formats differ (`temp::<ms>::<hex>` in the template and the runtime CRUD
    path, but `inline-<n>` in the runtime inline-create path), so an unsaved row's canonical selector
    is not cross-engine constructible and must be discovered from the DOM.
- **Runtime-side blocker is independent.** `unified-testid-e2e-runtime` task 3b.6 (filter-panel
  overlay vs. row selection) is a runtime behavior question and does not gate the React engine, which
  is the reason this is a separate change rather than a new section in that one.
- **Cross-repository repair is in scope.** Contract and behavior defects exposed by the comparison
  are fixed in `judo-frontend-runtime` or `judo-ui-react-template`, whichever owns the defect, and the
  affected engine is rebuilt before the suite continues.
- **Full-suite migration is in scope.** The migration inventory covers every `.spec.ts` and shared
  Playwright helper generated or checked in under the five test models. Superseding a legacy test is
  acceptable only when the canonical replacement preserves its behavioral contract and the obsolete
  duplicate is removed; silently leaving the old test outside the executed set is not acceptance.
- **Out of scope**: new engine-specific spec files, test-side compatibility fallbacks, and removal of
  the React actor as the default legacy target.

## Resolved Decisions

- Run `RelationTest` first, then require the complete five-model matrix before acceptance.
- Migrate every Tatami Playwright test and helper to the canonical engine-neutral format; the
  RelationTest canonical pilot is a migration pattern, not a reduced final scope.
- Require a zero-result automated legacy-locator inventory before acceptance, including skipped
  tests, while allowing documented product skips to remain after their locator code is migrated.
- Deploy one engine per stack; do not co-host. The engines run one after the other on the same port and
  the same `/{model}/{actor}` URL; switching is a rebuild with the other `frontendType`. Reset and
  re-seed the disposable Karaf test data directory before each engine's run.
- The five Playwright-enabled models are those with `playwrightTest: true` in `test-models.yaml`:
  ActionGroupTest, CRUDActionsTest, OperationParametersTest, RelationTest, DebateTest.
  SimpleOrderManagement has no Playwright tree and is not part of the matrix.
- The legacy-locator gate runs on every pull request (`build.yml`), not only in the manually dispatched
  E2E workflow; a model is gated once it reaches zero hits and may not regress.
- Fix every discovered contract or behavior defect in the owning runtime or React-template repo;
  do not preserve known divergences as test exceptions.
- ~~Verify `ApiHelper` origin attribution under co-hosting~~ — moot: one actor per origin, so a
  cross-engine API wait is not representable. `ApiHelper` keeps deriving the origin from the page
  under test, which remains correct and is no longer a risk to verify.
