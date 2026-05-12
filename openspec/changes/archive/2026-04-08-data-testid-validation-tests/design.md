## Context

The JUDO platform generates `data-testid` attributes on all React UI elements and corresponding `VisualElementIds.ts` constants for each e2e actor. Currently, only 3 out of 16 ActionGroupTest spec files use `getByTestId` at all, and only for a handful of assertions. There is no dedicated test coverage for testid presence or testid-based interaction patterns.

The ActionGroupTest model is the richest test model with forms, tables, views, embedded tables, action groups, and filters — making it the ideal target for comprehensive testid validation.

## Goals / Non-Goals

**Goals:**
- Validate that `data-testid` attributes are rendered on all major UI element types
- Demonstrate `getByTestId` + `VisualElementIds` as the standard selector strategy
- Cover Galaxy entity across all page types: table, form, view (including nested groups, embedded tables, action groups, filters)

**Non-Goals:**
- Migrating existing spec files to use testid selectors (future work)
- Testing testid presence across all models (ActionGroupTest only)
- Testing testid generation in the template engine itself (covered by template project)
- Performance benchmarking of testid vs role-based selectors

## Decisions

### 1. Single spec file, Galaxy entity only
**Decision:** One new file `DataTestIdValidation.spec.ts` focused on Galaxy.
**Rationale:** Galaxy has the richest UI surface (form with 8 fields, view with 4 groups, embedded Stars table, Matter action group, filters). Covering one entity deeply is more valuable than covering many entities shallowly. Other entities can be added later.
**Alternative considered:** Multiple spec files per entity — rejected as over-engineering for initial coverage.

### 2. Element location strategy
**Decision:** Use `page.getByTestId(constant.id)` to locate containers, then drill into inputs via `.locator('input')`, `.getByRole('textbox')`, or `.getByRole('checkbox')`.
**Rationale:** The `data-testid` is placed on the container div (e.g., a form field wrapper), not directly on the `<input>`. This two-step approach mirrors how the React components are structured. Container testids use `._id` (underscore prefix), leaf element testids use `.id`.
**Alternative considered:** Using `getByTestId` only for assertions, not interactions — rejected because the goal is to demonstrate testids as the primary selector strategy.

### 3. Reuse existing helpers for setup, testids for assertions
**Decision:** Use existing `utils.ts` helpers (`navigateToAccess`, `createOnAccesList`, `fillPrimitiveField`, etc.) for test data setup. Use `getByTestId` with `VisualElementIds` for the actual validation and interaction under test.
**Rationale:** Setup is not what we're testing — duplicating setup logic with testid selectors would make tests fragile and verbose. The tests should focus on validating testid presence and demonstrating testid-based interactions.

### 4. Test data isolation via faker prefix
**Decision:** Follow existing convention — `TEST_DATA_PREFIX + faker.string.alpha(10)` for unique names, filter tables to scope assertions.
**Rationale:** Consistent with all other spec files. No cleanup needed.

## Risks / Trade-offs

- **[Flaky tests from timing]** → Mitigate with `ApiHelper.triggerAndWaitWithRegex` for navigation and `waitForTimeout(200)` sparingly, following existing patterns.
- **[Generated testids may change on model regeneration]** → Mitigate by importing from `VisualElementIds.ts` (which is regenerated in sync with the UI). Tests break at compile time if constants change, not silently at runtime.
- **[Container vs leaf testid confusion]** → Document the `._id` vs `.id` convention in the spec file comments. Some elements (buttons) are the direct testid target; form fields require drilling into the container.

## Open Questions

- None — the approach is validated by existing usage in `SpaceShipReadonly.spec.ts` and `StarsAggregationTable.spec.ts`.
