# Frontend Runtime E2E

This work targets the Tatami test suite running against `judo-frontend-runtime`.
React-template acceptance is handled separately and is not part of this run.

## Source branches

| Repository | Branch / commit |
| --- | --- |
| `judo-ng` | `feature/JNG-6411_Unify_data_testId_contract` |
| `judo-tatami-tests` | `feature/JNG-6411_Unify_data_testId_contract` |
| `judo-esm-fullstack-project-template` | PR #163, `feature/wire-in-frontend-runtime`, `18723c4417bce106b3d6fb729063c15aaffef58e` |
| `judo-frontend-runtime` | `feature/unify-data-testid-contract`, `70fd331798e8778e7ff91453e9d5caaab3c7900e` |

Only `build-frontend-runtime.sh` and the fullstack-template dependency pin were
ported from `judo-tatami-tests`'s `feature/wire-in-frontend-runtime` reference
branch. Its stale platform dependency set was not ported.

## Migration baseline

- 30 maintained Playwright specs: RelationTest 5, CRUDActionsTest 2,
  OperationParametersTest 6, ActionGroupTest 16, DebateTest 1.
- 9 pre-existing `test.skip` cases; JNG-5777 remains present in RelationTest
  and CRUDActionsTest.
- 9 specs import generated `VisualElementIds` values.
- The legacy `TableHelper` still uses row roles, positional `nth()`, and
  `div[data-field]`; its migration requires a real transfer identity per test.
- Generated `ApiHelper.gotoWithWait(page)` preserves `PLAYWRIGHT_BASE_URL` by
  passing an empty URL to Playwright. It does not navigate to the origin root.

## Runtime build

Java 21 is required. The script defaults to the RelationTest pilot:

```bash
./build-frontend-runtime.sh
./build-frontend-runtime.sh OperationParametersTest
```

The selected-model build generates the application, installs the model, and
builds only the frontend-runtime model and actor. Maven and TypeScript failures
stop the script immediately.

### Local RelationTest runtime

The fullstack template artifacts must first be installed with the same snapshot
coordinate that Tatami uses. The Tatami root POM currently pins
`judo-esm-fullstack-project-template-version` to `1.0.0-SNAPSHOT`.

```bash
export JAVA_HOME=/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home
export PATH=/opt/homebrew/opt/openjdk@21/bin:$PATH

cd /Users/dunaibence/Documents/projektek/judo-ng/template/judo-esm-fullstack-project-template
./mvnw install

cd /Users/dunaibence/Documents/projektek/judo-ng/runtime/judo-tatami-tests
export JUDO_FRONTEND_RUNTIME_DIR=/Users/dunaibence/Documents/projektek/blackbelt/judo-frontend-runtime
./pack-frontend-runtime.sh 0.33.0 "$PWD/target/frontend-runtime-packs/0.33.0-local"
export JUDO_RUNTIME_PACK_DIR="$PWD/target/frontend-runtime-packs/0.33.0-local"
./build-frontend-runtime.sh RelationTest
```

Build the Karaf features and offline distribution after the actor build:

```bash
./mvnw --fail-fast --no-transfer-progress -DvalidateChecksum=false \
  -f models/RelationTest/application/pom.xml clean install \
  -DskipBackendModels=true -DskipSchema=true -DskipSDK=true \
  -DskipFrontendReact=true -DskipFrontendRuntime=true -DskipE2E=true \
  -DskipDocker=true -DskipSchemaCli=true -DskipSchemaDocker=true

cd models/RelationTest/application/karaf-offline/target/assembly
./bin/karaf
```

The actor is available at `http://localhost:8181/RelationTest_runtime/Actor/`.
The generated Karaf feature retains the legacy React actor bundle and adds the
runtime actor bundle; React remains the default legacy target.

`judo.sh build -f` is currently a React-only shortcut: it invokes
`application/frontend-react`. A dedicated runtime `judo.sh` option does not yet
exist. Use the Maven flow above until the fullstack `judo.sh.hbs` template gains
an explicit runtime build flag.

### Local Karaf runbook

The offline assembly serves both frontends from one Karaf process:

```text
http://localhost:8181/RelationTest/Actor/          # legacy React
http://localhost:8181/RelationTest_runtime/Actor/  # frontend-runtime
```

Start Karaf from the assembly after the build:

```bash
cd models/RelationTest/application/karaf-offline/target/assembly
./bin/karaf
```

An actor root returning HTTP 200 only proves that its static bundle is served.
Before opening either UI or running Playwright, wait for the backend list API:

```bash
curl -sS -X POST \
  -H 'Content-Type: application/json' \
  -d '{"_seek":{"limit":1,"offset":0}}' \
  -o /dev/null -w '%{http_code}\n' \
  http://localhost:8181/api/RelationTest/Actor/Actor/transferObjectA/~list
```

The expected result is `200`. A `404` response with `No service was found`
means Karaf has served the frontends before RelationTest REST services finished
starting; it is not a frontend route error. Inspect `data/log/karaf.log` and
wait for the database/Liquibase initialization to finish.

Stop Karaf before rebuilding `target/assembly`, otherwise its mutable
`data/cache` files can make the Karaf archive step fail. To reset a disposable
local dataset and reinstall the boot features, use the guarded reset command:

```bash
./reset-karaf-test-data.sh RelationTest --yes
```

The command prints a destructive warning before it runs. It deletes all local
RelationTest test data, including manually created records, by replacing the
assembly's `data` and `hsqldb` directories. It does not delete source code,
models, or project configuration. Wait for the backend API readiness probe
after every reset; Karaf startup recreates the database, installs the boot
features, and seeds the model baseline.

Build both engines with one command:

```bash
./build-frontend-runtime.sh RelationTest react,runtime
```

Run the same generated spec tree against each actor only after the API readiness
probe succeeds. Keep mutating runs sequential and reset the disposable dataset
before each engine:

```bash
cd models/RelationTest/application/e2e/relation_test__actor/playwright
mkdir -p .auth
printf '{"cookies":[],"origins":[]}' > .auth/react.json
PLAYWRIGHT_BASE_URL=http://localhost:8181/RelationTest/Actor/ \
PLAYWRIGHT_STORAGE_STATE=.auth/react.json \
  pnpm exec playwright test --retries=0

cd ../../../../../..
./reset-karaf-test-data.sh RelationTest --yes
cd models/RelationTest/application/e2e/relation_test__actor/playwright
printf '{"cookies":[],"origins":[]}' > .auth/runtime.json
PLAYWRIGHT_BASE_URL=http://localhost:8181/RelationTest_runtime/Actor/ \
PLAYWRIGHT_STORAGE_STATE=.auth/runtime.json \
  pnpm exec playwright test --retries=0
```

Do not add engine-specific specs, engine conditionals, dual-shape locators, or
fallback selectors. A selector that resolves on only one engine is a contract
gap owned by the engine that emits the missing or different identifier. A
selector that resolves on both while behavior differs is an engine behavior
defect. Fix the owning implementation, rebuild that engine, reset the dataset,
and rerun the unchanged spec.

Two known divergences are repair work, not accepted exceptions: React emits
inline-edit `edit`/`save`/`cancel` row controls while runtime does not, and
unsaved-row IDs differ between `temp::<ms>::<hex>` and `inline-<n>`. Align the
owning implementation before counting dependent specs as cross-engine passes.

### Cross-engine lifecycle suite

`tests/TransferObjectALifecycle.spec.ts` is the engine-neutral RelationTest
lifecycle: create, read, open, delete and toolbar addressability through
canonical selectors only. It passes unchanged on both engines and leaves the
dataset as it found it.

### Canonical relation selector

`tests/InlineSingleAssociationRelation.spec.ts` drives relation setting through
the selector overlay, which both engines address through the owning field:

| Selector | Meaning |
| --- | --- |
| `field::<fieldId>::button::set` | opens the overlay |
| `field::<fieldId>::selector` | the overlay root, scoping its rows |
| `field::<fieldId>::selector::title` | the overlay title |
| `field::<fieldId>::selector::cancel` | dismisses without choosing |
| `field::<fieldId>::selector::confirm` | commits the chosen row |
| `table::<fieldId>::row::<signed>` | a selectable row inside the overlay |
| `table::<fieldId>::row::<signed>::cell::<column>` | a column of an offered row |

The overlay grid was missing canonical cell identities in the runtime engine
even though its own list pages emit them; that inconsistency is fixed, so a row
is now chosen through its column value rather than by position. React also
renders a `::cell::__check__` selection column in the overlay, which runtime
does not: runtime selects by row click. That is an interaction-model difference,
not a naming gap, so the shared spec stays on the row identity it resolves from
the data column.

A create that leaves a required relation unset is rejected with HTTP 400, so a
spec that sets only the optional relation is testing its own mistake, not a
product defect.

Once a relation holds a value, both engines collapse its actions behind
`field::<fieldId>::dropdown` and expose `::button::set` and `::button::unset`
as menu items. Two defects had to be fixed before that was addressable:
the React overflow trigger claimed `::button::set`, the very role its own menu
item carries, and the runtime menu opened at `z-index: 1` beneath the page
dialog's modal layer, leaving it visible but unclickable.

Unset clears the relation immediately when the model does not request
confirmation. The RelationTest model declares no `confirmationType`, so its
default is `NONE`; an explicit model value may still require confirmation. Both
engines now follow that rule, and the shared spec tests the action menu without
branching.

### Which relations may be picked

`tests/RelationSelectorAvailability.spec.ts` asserts a model property rather than
a rendering: an association relation offers `field::<id>::button::set`, while a
derived or composition relation offers none, because it computes or owns its
target. Both engines already agreed on that. They disagreed on the surrounding
action bar: React mounted an empty `field::<id>::actions` container for relations
with no actions at all, which the runtime engine omits. An addressable landmark
that can never hold a control is a false affordance, so the React template now
mounts it only when it holds something.

This is the engine-neutral replacement for the legacy `SelectedTargetTest`
"no selector list for …" cases. Its "already-selected target is disabled" cases
are not migrated yet: they need a saved record, and the two engines express the
restriction differently — React disables a checkbox in a `::cell::__check__`
selection column, runtime marks the row unselectable and renders no checkbox.

### Collection relations

`tests/ManyRelationTable.spec.ts` covers a collection relation rendered as a
table inside a form. Its selector is owned by a table rather than a field, so it
is not addressed through a `field::…::selector` root: it opens the target's own
table page, whose modeled add and back buttons both engines emit identically.
Scope those buttons to the target table's id — the form underneath has a back
button of its own.

Count rows through their canonical cells, not their row roots. A row's action
buttons share the row prefix, so a root-only locator counts controls as rows.

The clear action was offered by the runtime engine even on an empty collection,
where it can do nothing; it is now gated on the collection having content, as in
the React template.

### Confirmation rules

Settled, and asserted by the shared suite:

- **Clearing a collection always asks.** One click removes every element, so both
  engines open the canonical `dialog::confirmation` first.
- **Unsetting a single relation never asks by default.** It breaks one link and
  is reversible before saving. Confirmation for it is a modelling decision,
  expressed by the action's `confirmationType`, whose EMF default is `NONE`.
- **Removing an item from a collection never asks by default.** It dissociates
  the target without deleting it. `RemoveActionDefinition` and
  `BulkRemoveActionDefinition` follow the same model-driven `confirmationType`
  rule as unset.
- **Deleting several selected rows always asks.** The React template previously
  dropped the selection from an eager draft without asking, which contradicted
  the delete rule above.
- Clearing an eager collection on an unsaved form empties the draft in the data
  store; the runtime engine previously took the REST path, which bailed out
  without a persisted identity and left the user with a control that did nothing.
  Bulk row actions on an eager collection had the same defect: the selected rows
  are draft entries, so the runtime engine now removes them from the draft.

### Bulk row actions

Bulk controls act on the canonical `::cell::__check__` selection cells, so they
need more than one row to mean anything, and they are only offered once rows are
selected. Click the selection cell rather than its input: the input is a visually
hidden MUI element. Each selection re-renders the grid and re-signs every row
identity, so re-resolve the identity per row instead of reusing an earlier one.

Bulk remove on a lazy collection asks first, and that confirmation is the shared
`dialog::confirmation` identity like every other confirmation, even though both
engines render it through their own progress dialog. Removing dissociates the
targets, so the collection empties while the targets survive.

### Tag relations

A tag relation renders chips rather than a grid: its rows carry no cells, and a
chip's remove control shares the row prefix, so count rows by excluding the
`::action::` suffixes. A composition tag offers create; an association tag
offers an add selector plus clear, and that selector opens the target's own
table page, so its rows and add button carry that table's identity.

On a saved record the same relations behave by kind. Linking an association tag
puts the view into edit mode, so it is a draft until the view is saved, while
creating a composition tag persists immediately and never enters edit mode. A
transient tag offers only linking, through its own autocomplete rather than a
selector page. A derived tag offers refresh alone, since it owns nothing.

### Inline collection editing

An inline draft row's identity is generated per creation and differs by engine,
so read it back from the rendered row instead of assuming a fixed temp ID.
Four inline-editing behaviours still diverge and are therefore out of scope for
the shared suite: React exposes `::action::save` and `::action::cancel` on the
draft row while runtime exposes only `::action::remove`; React renders a boolean
cell through its own `bool-editor` widget while runtime uses a plain grid
checkbox; runtime allows several open inline rows while React hides the inline
create control while one is open; and discarding a draft row works differently
on each engine.

### Tabbed relations

`tests/SingleRelationTabs.spec.ts` covers the single relations that a saved
record keeps behind a modeled tab, addressed through the canonical
`tabs::<controller>::<tab>` grammar. Only the selected tab's content is
rendered, so a relation on another tab is absent rather than hidden.

Two engines disagreed here and both were fixed rather than branched on. The
React template emitted the tab wrapper's model path instead of the modeled
element's canonical id, and the runtime engine labelled a tab from its internal
`name` when the tab itself declared no label, showing `group` and `group_2` to
the user instead of `Many` and `Single`. A tab now falls back to the label of
the element it holds.

### Open: the row action set

Row actions still differ in *which* actions exist, not only in how many are
shown: the runtime engine offers a row-level `view` that the React template does
not generate. Capping how many stay inline (the model's `crudOperationsDisplayed`
and `transferOperationsDisplayed`) was tried and reverted, because with differing
sets a cap only changes which action gets hidden — on the runtime engine it
pushed `delete` behind the overflow trigger and broke the shared delete flow. The
sets have to be reconciled first.

The legacy `InlineAssociationTableTest.spec.ts` covers the same ground through
icon-glyph accessible names (`getByRole('button', { name: '󱪝 Create' })`).
Those locators are neither canonical nor engine-neutral, and the spec fails
identically on both engines; it is superseded by the spec above and is being
replaced rather than repaired.

Three properties of the platform shape how such a spec must be written:

- **Row identities are signed per list response.** An identity taken from one
  response does not address a rendering produced by a later response. Resolve
  the row from the current rendering with `TableHelper.resolveRenderedRowId`
  before acting on it.
- **Text input commits on a debounce timer.** Neither engine flushes the
  pending value on blur or on Tab, so a value typed immediately before an
  action is not in the payload. `FormHelper.setValue` owns that wait.
- **The reloaded collection is only eventually consistent** with a create or
  delete that has already been acknowledged. Reload until the expected count is
  observed rather than asserting on a single reload.

The suite requires the reset baseline. Without it, records accumulate, the
created row falls off the first page, and row lookups fail intermittently on
both engines.

Filtering is deliberately excluded. The runtime mounts the canonical
`table::<id>::filter-panel` with debounce-committed inputs, while the React
template opens a custom confirm-based filter dialog that never mounts that
panel. That is an open selector-contract gap, not an accepted exception.

React additionally renders row identities from a stale list response often
enough to break API-identity addressing that is stable on runtime, and it does
not render a `view` row action where runtime does; both engines open a record
by clicking a data cell.

For interactive Playwright UI mode:

```bash
PLAYWRIGHT_BASE_URL=http://localhost:8181/RelationTest_runtime/Actor/ \
  pnpm exec playwright test --ui --ui-host 127.0.0.1 --ui-port 9323
```

Open `http://127.0.0.1:9323` and select a test. The actor applications are
single-page apps: open their root URL first; direct browser requests to a
client-side `/actor/...` route currently return Karaf's static 404 page.

### Release-state workflow

After all `@judo/*@0.33.0` packages are published as one version set, no local
tarball packing or temporary E2E dependency edits are needed. Build both Maven
frontend modules by omitting both `skipFrontendReact` and
`skipFrontendRuntime`, start the assembled Karaf, then run the same E2E suite
once per engine with the corresponding `PLAYWRIGHT_BASE_URL` and isolated
`PLAYWRIGHT_STORAGE_STATE`. The existing `judo.sh build -f` remains React-only;
use `build-frontend-runtime.sh <model> react,runtime` for dual-engine acceptance.

The generated E2E package is ESM (`"type": "module"`). All Playwright-only
types use TypeScript `type` imports so an ESM test run does not try to load a
runtime `Locator` or `Page` export.

Until `0.33.0` is published, create one internally consistent local package set
after any Tatami root `clean`, then inject it into the selected actor build:

```bash
export JUDO_FRONTEND_RUNTIME_DIR=/path/to/judo-frontend-runtime
./pack-frontend-runtime.sh 0.33.0
export JUDO_RUNTIME_PACK_DIR="$PWD/target/frontend-runtime-packs/0.33.0"
./build-frontend-runtime.sh RelationTest
```

For a pre-release RelationTest E2E acceptance run, temporarily install both the
contract and its direct runtime peer from the same local directory. pnpm 11
does not apply `package.json#pnpm.overrides`, so the peer must be explicit:

```bash
cd models/RelationTest/application/e2e/relation_test__actor/playwright
CI=true pnpm add --save-dev --save-exact \
  "@judo/model-api@file:${JUDO_RUNTIME_PACK_DIR}/judo-model-api-0.33.0.tgz" \
  "@judo/test-ids@file:${JUDO_RUNTIME_PACK_DIR}/judo-test-ids-0.33.0.tgz"
CI=true pnpm install --no-frozen-lockfile
```

The release coordinate remains exactly `@judo/test-ids@0.33.0`; file coordinates
are only pre-publication transport. After acceptance, remove
`@judo/model-api` from the generated manifest, restore the exact public
`@judo/test-ids` pin, and delete the ignored local `pnpm-lock.yaml`. pnpm cannot
generate the public `0.33.0` lockfile until that package exists in the registry;
retaining a local `file:` lock alongside the public manifest would mix package
sets. The official runtime `publish.yml` workflow must publish all packages
together with input version `0.33.0`, then `pnpm install` recreates the public
lockfile.

### RelationTest backend generator note

RelationTest retains manual changes in these REST generator outputs:

- `ActorApplicationConfigImpl.java`
- `ActorApplicationConfigComponent.java`

Before an application build that regenerates REST sources, add their package
relative paths to
`models/RelationTest/application/rest/target/generated-sources/.generator-ignore`.
The file is below the generator destination and is removed by `clean`; recreate
it before a clean build until the changes have an upstream template or source
home.

## RelationTest live audit

The RelationTest offline Karaf distribution serves the runtime actor at:

```text
http://localhost:8181/RelationTest_runtime/Actor/
```

### AddSelector eager draft acceptance

The `0.33.0-addselector-commit` local runtime pack set was deployed to the
RelationTest actor on 2026-07-15. Before the fix, selecting a canonical
`__check__` row and invoking Add left the selector open, emitted no request,
and logged `Missing owner transfer identifier for add` because the owner form
was unsaved.

After the fix, the same canonical checkbox selected `Giga C`; Add closed the
selector and the unsaved TransferObject A form displayed `Giga C` in its
manyAggregationAssociation table. No XHR/fetch request was emitted and the
browser reported no error, which is correct for an eager draft mutation.

The migrated `prepareOwner` acceptance advances past its Add step. It currently
blocks before Set at the separate single-composition Create response wait; the
link-based Set selector remains unverified by this change.

Verified responses:

- actor root, JavaScript assets, and `models/RelationTest-ui.model`: HTTP 200;
- `POST /api/RelationTest/Actor/Actor/transferObjectA/~list`: HTTP 200;
- `POST /api/RelationTest/Actor/TransferObjectA/~get`: HTTP 200.

Observed post-render tokens:

| Element | `data-testid` shape | Status |
| --- | --- | --- |
| navigation item | `nav::item::Actor/(esm/...)/AccessMenuNavigationItemTable` | present |
| field root | `field::_Nic04M7yEe27c5LD4UmIwA` | present, unique |
| field input | `field::_Nic04M7yEe27c5LD4UmIwA::input` | present, unique |
| table | `table::_WfaFoM7uEe27c5LD4UmIwA` | present, unique |
| row | `table::_WfaFoM7uEe27c5LD4UmIwA::row::<signed-JWT>` | present, unique |
| field cell | `...::cell::field` | present, unique |
| action cell | `...::cell::__actions__` | present, unique |
| selection cell | `...::cell::__check__` | present, unique |

The signed row identity is treated as one opaque exact string. No visible
`row::unknown` or duplicate row identity was observed in the pilot table.

### Field and table coverage

The following tokens were recorded from the live runtime UI. They are the
post-sanitization values used by the canonical locator helpers; none of these
RelationTest field or column names changed during sanitization.

| Field type and renderer | Concrete runtime token | Stable descendant | Contract result |
| --- | --- | --- | --- |
| primitive form field | `field::_3AvooISbEe-FwPSSWSnNlQ` | `field::_3AvooISbEe-FwPSSWSnNlQ::input` (text input) | field root and input are unique |
| single relation field | `field::_UqHSgM-fEe27c5LD4UmIwA` | `::autocomplete`, `::input` (combobox), `::actions`, `::button::set`, `::button::create` | relation control and actions are scoped to the field |
| inline boolean | `table::_3A8c8ISbEe-FwPSSWSnNlQ::row::inline-0::cell::booleanAttr` | native checkbox, checked by default | canonical cell is stable; native input has no test ID |
| inline date | `table::_3A8c8ISbEe-FwPSSWSnNlQ::row::inline-0::cell::dateAttr` | native `input[type=date]`, value `2024-11-04` | canonical cell is stable; native input has no test ID |
| inline primitive | `table::_3A8c8ISbEe-FwPSSWSnNlQ::row::inline-0::cell::emailAttr` | native text input, value `judo@esm.com` | canonical cell is stable |
| inline enum | `table::_3A8c8ISbEe-FwPSSWSnNlQ::row::inline-0::cell::grade` | `role=combobox`, native text input, value `A` | canonical cell is stable; combobox has no test ID |

The same attribute names occur in separate inline relation tables. Their table
source IDs differ, so the full `table::<table-id>::row::<transfer>::cell::<column>`
hierarchy scopes the otherwise duplicate `booleanAttr`, `dateAttr`, and `grade`
columns. Tests must target the canonical cell, not the native input or a global
column name.

RelationTest contains no binary, PDF, file, attachment, or document field. This
does not prevent the PDF section 2.5 contract proof: that section describes the
three-way collision between a relation field frame, autocomplete, inner input,
and action button. The live `SingleAggregationAssociation` relation field
exposes exactly one of each distinct token:

```text
field::_UqHSgM-fEe27c5LD4UmIwA
field::_UqHSgM-fEe27c5LD4UmIwA::autocomplete
field::_UqHSgM-fEe27c5LD4UmIwA::input
field::_UqHSgM-fEe27c5LD4UmIwA::button::set
```

`TestIdHelper.spec.ts` also proves primitive root/input uniqueness and the
region-scoped rule with two deliberate `field::shared-field` instances. A
page-global lookup has count two; each owning `form` or `dialog` container has
exactly one. No legacy UI locator substitutes for either assertion.

### Transfer identity contract smoke

The canonical helper smoke tests cover these exact row identities under
`table::_WfaFoM7uEe27c5LD4UmIwA`:

| Transfer data | Expected row segment |
| --- | --- |
| `__signedIdentifier` with all lower-priority values present | `signed-row` |
| `__identifier` | `persisted-row` |
| `__tempId` | `inline-0` |
| generic `id` | `generic-row` |
| no identity with supplied index `2` | `idx-2` |

An empty generic ID and a transfer with no identity and no index throw before a
selector is built. Two elements with the same resolved identity produce a
locator count of two, explicitly proving the contract violation rather than
silently selecting a first or positional match.

### Canonical table helper

`TableHelper` accepts a generated model table identity plus canonical transfer
data. It delegates table, row, and cell ID construction to `TestIdHelper` and
uses exact `getByTestId` lookups. It has no positional row API, `nth()` call,
`div[data-field]` query, hardcoded port, or MUI class selector.

The helper waits for a table-scoped progress indicator to settle before
asserting an empty table. For virtualized data it performs a bounded search on
the table's semantic `role=grid`, discovers native scrollable descendants from
their scroll dimensions, and moves the required axis or both axes. The helper
fails when the exact selector is duplicated, when the table has no unique grid,
or when the bounded scroll budget expires.

Synthetic Playwright smoke tests cover empty/loading state, model and opaque
column tokens, duplicate columns, opaque and duplicate navigation paths,
responsive region scoping, a post-sanitization transfer token, filtered
off-screen rows, horizontal columns, doubly-virtualized cells, and the bounded
failure path. The combined RelationTest helper gate passes 19 tests.

The generated catalog exports XMI paths such as
`Actor/(esm/_WfaFoM7uEe27c5LD4UmIwA)/TransferObjectTablePageContainer`; the
selector helper adapts this input to the UI model's `sourceId` before delegating
to `@judo/test-ids`. The resulting selector is
`table::_WfaFoM7uEe27c5LD4UmIwA`. It does not retain the XMI path or construct
the test-ID grammar itself.

The current offline archive was rebuilt successfully with the local `0.33.0`
runtime graph, and a new Karaf instance served the audit endpoints. RelationTest
Playwright discovery loads 45 tests against
`PLAYWRIGHT_BASE_URL=http://localhost:8181/RelationTest_runtime/Actor/`.
`TestIdHelper.spec.ts` passes and verifies generated XMI identity adaptation and
empty-identity rejection without driving a legacy UI flow.

### Canonical inline draft pilot

The fresh local `0.33.0` runtime distribution was rebuilt after the inline
draft-row and toolbar action changes. The runtime actor now exposes model-driven
toolbar IDs, including:

```text
button::Actor/(esm/_VXrnUISbEe-FwPSSWSnNlQ)/TransferObjectTableCreateButton::opencreateform
button::Actor/(esm/_3A8c8ISbEe-FwPSSWSnNlQ)/TabularReferenceTableInlineCreateButton::inlinecreaterow
```

The RelationTest runtime pilot starts at the configured actor root, navigates
through the canonical opaque navigation ID, creates the form draft, and then
creates an inline row. The observed row and cell contract is:

```text
table::_3A8c8ISbEe-FwPSSWSnNlQ::row::inline-0
table::_3A8c8ISbEe-FwPSSWSnNlQ::row::inline-0::cell::dateAttr
table::_3A8c8ISbEe-FwPSSWSnNlQ::row::inline-0::cell::emailAttr
```

The row is editable and carries template defaults, including `dateAttr`
`2024-11-04`, `emailAttr` `judo@esm.com`, `intAttr` `1`, and the other modeled
primitive values. The focused checks are:

```bash
export CI=true
export PLAYWRIGHT_BASE_URL=http://localhost:8181/RelationTest_runtime/Actor/
pnpm exec playwright test tests/TestIdHelper.spec.ts --workers=1 --retries=0
pnpm exec playwright test tests/InlineEditTest.spec.ts \
  --grep 'Runtime inline create exposes default values' --workers=1 --retries=0
```

The helper suite verifies field, table, row, cell, generated-button, opaque-nav
path, and configured-base-URL behavior. The draft acceptance uses no glyph,
raw `data-testid`, `nth()`, or `div[data-field]` locator.

Two gaps remain explicit:

- `VisualElementIds` does not yet generate menu navigation identities. The
  pilot uses a model identity input marked with a `ponytail` comment until that
  catalog entry is generated.
- The runtime implements draft-row creation and row editing only. It does not
  yet implement the legacy inline `Save`/`validate`/persist lifecycle, so the
  existing persistence coverage remains unchanged and is not a runtime pass.

## Release gate

The npm registry's `@judo/test-ids@0.32.0` does not export the complete unified
contract: `resolveTransferId` and `getFieldTestId` are absent. The other
published `@judo/*@0.32.0` packages also do not contain all source changes from
`feature/unify-data-testid-contract`. RelationTest row/cell IDs were therefore
verified with a complete set of locally packed runtime packages from the
current `feature/unify-data-testid-contract` workspace.

The next internally consistent package set is `0.33.0`. The existing runtime
publish workflow sets every `packages/*` version from one workflow input and
publishes them together. Until that release exists, local acceptance must pack
the whole runtime workspace as `0.33.0`; mixing local and registry packages or
reusing the published `0.32.0` coordinate is forbidden.

### Filtering

Filtering is a dialog on both engines, carrying the canonical
`table::<id>::filter-panel` identity with `::title`, `::add`, `::cancel` and
`::confirm` roles plus `::column`, `::operator` and `::value` on an added row.
It is add-based: no editable row exists until `::add` is used. The runtime
previously anchored MUI's own filter panel to the toolbar button; it now uses
the dialog so one engine-neutral spec drives both engines.

Adding a row is column-driven: `::add` opens a menu of the modeled columns,
each offered as `::column::<attributeName>`, and picking one creates the
editable row, appended after the existing ones.

Filter rows are addressable by index, because several rows may filter the
*same* attribute (`name like <prefix>` AND `name notEqual <x>`), so the
attribute name cannot disambiguate them:

- `table::<id>::filter-panel::row::<n>` — the row
- `table::<id>::filter-panel::row::<n>::operator` — its operator select
- `table::<id>::filter-panel::row::<n>::value` — its focusable value input
- `table::<id>::filter-panel::row::<n>::remove` — drops that row

Removing a row re-indexes the survivors, so the roles stay dense: after
removing row 0 of two, the remaining row answers to `row::0`. There is no
unindexed alias; a one-row panel is addressed as `row::0`.

Both engines offer the same *backend* operator vocabulary (`like`, `equal`,
`notEqual`, `matches`, `lessThan`, `lessOrEqual`, `greaterThan`,
`greaterOrEqual`), and every option carries
`::operator::<operation>`. The visible labels still differ by design —
React translates them ('Not equal'), the runtime shows the raw operator —
so a spec must pick an operator by that role and never by label. The runtime
formerly offered MUI DataGrid tokens (`contains`/`equals`/`startsWith`) and
then briefly the EMF enum names (`LIKE`/`NOT_EQUAL`); only the backend
vocabulary is shared by both engines, so it is the canonical one. `like`
synthesizes the `%value%` wildcard.

One runtime trap is worth recording: MUI DataGrid community supports a
single filter item, so right after the dialog commits several conditions the
grid echoes back a model holding only the first one. Accepting that echo
dropped the extra conditions and refetched with a weaker filter, and the
second response overwrote the correctly filtered rows — the filter silently
appeared not to apply. `reconcileFilterModel` in `use-table-data.ts` now
keeps the committed model when the incoming one is a strict prefix of it,
while still passing genuine changes (including clearing) through.
