## ADDED Requirements

### Requirement: Frontend-runtime actor build and deployment

For each Playwright-enabled model, the change SHALL build the generated `frontend-runtime` actor
(from `judo-esm-fullstack-project-template` PR #163) and deploy it into the Karaf distribution
under a `_runtime` context postfix, sharing the existing backend, authentication, and test data
with the React actor. The runtime build SHALL fail on Maven or TypeScript errors rather than
report partial success.

#### Scenario: Runtime actor built for an e2e model
- **WHEN** the runtime build runs for an e2e-enabled model
- **THEN** the model's `frontend-runtime/<actor>` app (wrapping `<JudoRuntime>`) is generated and built
- **AND** the build does not require the React frontend to be built
- **AND** any Maven or TypeScript error fails the build

#### Scenario: Runtime actor deployed under a runtime context
- **GIVEN** a built frontend-runtime actor for a model
- **WHEN** the generated Karaf feature is installed
- **THEN** the runtime actor is reachable at a `_runtime`-postfixed actor context
- **AND** the existing React actor bundle remains installed and reachable
- **AND** same-origin API calls from the runtime actor reach the shared backend

#### Scenario: Runtime context collision or partial install leaves React actor intact
- **GIVEN** the `_runtime` context postfix collides with an existing actor context, or the runtime bundle fails to install
- **WHEN** the generated Karaf feature installation is attempted
- **THEN** the installation fails loudly rather than reporting partial success
- **AND** the existing React actor bundle remains installed and reachable
- **AND** no runtime actor is registered under a context that shadows the React actor

### Requirement: Pinned runtime contract version

The generated E2E package and the generated runtime actor SHALL resolve the same exact pinned
`@judo/test-ids` version (>= 0.32.0) carrying the unified contract. The exact pin is the single
enforcement point; no floating range for the runtime acceptance run.

#### Scenario: Exact contract version resolved
- **WHEN** dependencies are installed for a model's E2E package and its runtime actor
- **THEN** both resolve the identical exact released `@judo/test-ids` version >= 0.32.0
- **AND** the resolved version exports `resolveTransferId`, `getFieldTestId`, `getRowTestId`, and `getCellTestId`

#### Scenario: Contract artifact is resolvable before the acceptance run
- **GIVEN** no public release of `@judo/test-ids` >= 0.32.0 is available to the acceptance run
- **WHEN** the acceptance precondition is established
- **THEN** the exact `@judo/test-ids` coordinates and the documented local publish command (the reproducible run flow) make the pinned artifact resolvable from the E2E package and runtime actor
- **AND** the acceptance run does not start against an unresolvable pin

### Requirement: Pre-port DOM audit gate

Before porting a model's specs, the change SHALL run a runtime DOM audit that verifies the runtime
emits a canonical testid for every element class the model's specs address (fields, inputs, field
buttons, standalone buttons, navigation items, dialog actions, options/chips, tabs, tables, rows,
cells). A missing testid SHALL be reported as an out-of-scope runtime gap and SHALL block that
element's spec rather than triggering a glyph fallback. The same audit SHALL record the concrete
`data-testid` token shape actually emitted (the runtime helper emits `sourceId || xmi:id` and may
sanitize it), and that recorded attribute value SHALL be used verbatim as the exact-string locator.

#### Scenario: Token shape captured from a live runtime DOM
- **GIVEN** a deployed runtime actor for a model
- **WHEN** the DOM audit inspects a rendered field and table
- **THEN** the exact emitted `data-testid` value is recorded for at least one field root, input, table, and row
- **AND** the recorded post-sanitization attribute value is used as the exact-string locator by the helpers

#### Scenario: Token shape recorded per field type in use
- **GIVEN** a model whose specs address more than one field type (for example primitive, date, enum, boolean, and relation)
- **WHEN** the DOM audit inspects the rendered fields
- **THEN** the exact emitted `data-testid` value is recorded for one field of each field type the model's specs address, not a single field sample
- **AND** a field type whose emitted token shape or sanitization differs from the sampled primitive field is recorded distinctly so the exact-string locator stays correct for that type

#### Scenario: Audit report produced per model
- **WHEN** the DOM audit runs for a model before porting
- **THEN** it produces a report listing each addressed element class and whether a canonical testid is present
- **AND** any missing testid is flagged as a runtime gap with a linked defect

#### Scenario: Missing testid blocks the affected spec, not the suite policy
- **GIVEN** the audit finds an element class with no canonical testid
- **WHEN** the affected spec is considered for porting
- **THEN** that spec is blocked pending the runtime gap
- **AND** no glyph or DOM-shape fallback is introduced to work around the gap

### Requirement: One target-neutral Playwright suite

The same checked-in spec files SHALL run against the complete actor URL supplied through
`PLAYWRIGHT_BASE_URL`; runtime execution SHALL NOT require copied, renamed, or conditionally
divergent runtime-only specs. `ApiHelper` SHALL derive same-origin API waits from the configured
actor origin and API path rather than a hardcoded React URL.

#### Scenario: Runtime target
- **GIVEN** `PLAYWRIGHT_BASE_URL` points at a generated `_runtime` actor context
- **WHEN** a model's Playwright command runs
- **THEN** all selected specs use the runtime actor base URL
- **AND** the API wait helpers observe requests against the same deployed application

#### Scenario: Missing or malformed target configuration
- **WHEN** a runtime acceptance run omits `PLAYWRIGHT_BASE_URL`, or sets it to an empty string or a malformed value (missing scheme, or not an absolute URL)
- **THEN** it fails before executing tests rather than silently targeting a legacy React URL

#### Scenario: ApiHelper derives waits from configured origin
- **GIVEN** a configured actor origin and API path
- **WHEN** a spec performs a CRUD action
- **THEN** `ApiHelper` waits on the same-origin API response
- **AND** it does not assume a hardcoded `:8181` React URL

### Requirement: Documented reproducible run flow

The change SHALL document a reproducible run flow — make the pinned `@judo/test-ids` artifact
resolvable (exact coordinates plus the local Maven/npm publish command to use until a public
release exists), build and deploy the runtime actor into Karaf, set `PLAYWRIGHT_BASE_URL`, run the
unified Playwright suite — and the RelationTest pilot SHALL be runnable end-to-end against the
runtime from that documentation.

#### Scenario: Contract artifact publish step is documented
- **WHEN** a developer follows the documented run flow with no public `@judo/test-ids` >= 0.32.0 release available
- **THEN** the documentation states the exact `@judo/test-ids` coordinates and the local publish command that makes the pinned artifact resolvable for both the E2E package and the runtime actor

#### Scenario: RelationTest pilot runs end-to-end against the runtime
- **WHEN** a developer follows the documented run flow for RelationTest
- **THEN** the RelationTest suite executes against the deployed runtime actor
- **AND** the unified `getByTestId` selectors resolve against the runtime-rendered DOM

### Requirement: Runtime migration acceptance

All 30 maintained Tatami specs across the five Playwright-enabled models SHALL be migrated to the
shared contract, and every non-skipped test SHALL be executed against the frontend runtime for
acceptance with retries disabled. Selector-contract failures SHALL be reported separately from
runtime behavior defects, and existing skips SHALL remain visible and unchanged.

#### Scenario: Existing behavior coverage preserved
- **WHEN** a spec is migrated
- **THEN** its behavior assertions are unchanged
- **AND** only the locator strategy changes to the unified grammar

#### Scenario: Existing skips remain explicit
- **GIVEN** a pre-existing JNG-5777 skip
- **WHEN** the runtime suite is executed
- **THEN** the skip remains with its explicit reason
- **AND** no additional runtime failure is silently converted into a skip

#### Scenario: Runtime acceptance evidence
- **WHEN** migration is complete
- **THEN** the five model suites run against the runtime with retries disabled
- **AND** the result records passed, failed, and pre-existing-skipped counts per model
- **AND** HTML reports and traces are retained for failures

#### Scenario: Shared-backend runs do not contend on mutable test data
- **GIVEN** the runtime and React actors share one backend, one Keycloak realm, and one test dataset (D2)
- **WHEN** acceptance suites that perform CRUD mutations are executed
- **THEN** the runtime and React acceptance runs are serialized rather than executed concurrently against the shared dataset
- **AND** mutating specs are isolated from each other so parallel CRUD cannot create cross-run data contention or ordering-dependent failures

#### Scenario: Mutating runs start from a known test-data state
- **GIVEN** the runtime and React actors share one mutable test dataset (D2) and a prior mutating run has left it modified
- **WHEN** a subsequent mutating acceptance run begins
- **THEN** the shared test data is reset or re-seeded to a known baseline (fixture or backend reseed) before the run
- **AND** serialization alone is not relied on to keep sequential mutating runs deterministic

#### Scenario: Runtime and React actors keep isolated auth/session state
- **GIVEN** the `_runtime` actor and the React actor share one origin and one Keycloak realm (D2)
- **WHEN** the runtime acceptance run authenticates and executes
- **THEN** it uses its own Playwright storage state / browser context so its session cookies and storage do not collide with the React actor's
- **AND** neither actor's login state is silently reused for or overwritten by the other
