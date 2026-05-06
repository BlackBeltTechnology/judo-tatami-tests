## Approach

Follow the same pattern established by `CRUDActionsTest/DataTestIdValidation.spec.ts` and `ActionGroupTest/DataTestIdValidation.spec.ts`: import VisualElementIds constants, navigate to pages, and assert `data-testid` attributes are rendered in the DOM using `getByTestId`.

## Scope

The RelationTest model has 31 VisualElementIds constants across 10 transfer object groups. To avoid an excessively large test file while still covering all unique UI patterns, test a **representative subset** of 5 groups:

| Group | Constants | UI Pattern | Why |
|-------|-----------|------------|-----|
| TransferObjectA | Table, Form, View | Standard many-relation CRUD with tabs | Representative of A–F (structurally identical) |
| TransferObjectH | Table, Form, View_Edit | View+Edit combined page | Unique `View_Edit` pattern |
| InlineEditTransfer | Table, Form, View_Edit | Inline row editing | Unique inline edit pattern |
| InlineSingleAssociations | Table, Form, View_Edit | Single association inline editing | Unique single-association pattern |
| TagContainerTransfer | Table, Form, View_Edit | Tag-represented relations | Unique tag relation pattern |

This covers 15 of 31 constants (plus `ActorDashboard`). The untested B–F constants are structurally identical to A and don't warrant separate tests.

## Key Patterns from Existing Tests

### Navigation
- RelationTest uses `/.*~list$/` regex (WITH tilde) — confirmed in existing `CrudActionsOnSingleAndManyRelationsTest.spec.ts`
- Sidebar buttons use names like `'TransferObjectA'`, `'InlineEditTransfer'`, `'TagContainerTransfer'`
- Helper: `apiHelper.gotoWithWait(page)` then `apiHelper.triggerAndWaitWithRegex(page, button, /.*~list$/)`

### Element types to validate per page type

**Table page:** page container (`_id`), table visual element (`*_Table._id`), inner table (`*_Table.*_Table._id`), toolbar actions (filter, refresh, create/inlineCreate, add, clear, bulkRemove, bulkDelete), table columns, row actions

**Form page:** page container (`_id`), form visual element (`*_Form._id`), form fields (`field.id`), embedded relation tables (manyAggregation/manyAssociation), single relation links/buttons, action buttons (back, create)

**View/View_Edit page:** page container (`_id`), view visual element, fields, tab bar with groups, relation buttons/links, action buttons (back, refresh, delete, cancel, update — noting cancel/update are conditional)

### Conditional elements (lessons from CRUDActionsTest)
- `update` and `cancel` buttons: only visible when form is dirty — skip from static assertions
- `bulkRemove`/`bulkDelete`: only visible when rows selected — test separately with row selection
- `export` button: may not be rendered on all tables
- Embedded table `refresh` button: may not be rendered (`TabularReferenceTableRefreshButton`)

### Filter dialog
- Use `${toolbar.filter.id}-dialog-title` pattern for filter dialog testids
- Filter attribute names are typically UPPERCASE in the menu

### Row actions
- `rowDelete`/`remove` may be inline
- `view` is typically inside a dropdown (click `[data-testid$="/RelationType"]` or similar)

## File Structure

```
models/RelationTest/application/e2e/relation_test__actor/playwright/
├── helpers/
│   ├── visualElementIds/VisualElementIds.ts  (generated, 31 constants)
│   ├── ApiHelper.ts
│   ├── TableHelper.ts
│   └── utils.ts
└── tests/
    ├── DataTestIdValidation.spec.ts  ← NEW
    └── test-reports/
        └── testreport.md             ← NEW
```

## Test Organization

One `test.describe` block per transfer object group, each containing tests for Table, Form, and View pages. Helper functions at the top for navigation and record creation.

## Dependencies

- Existing helpers: `ApiHelper`, `TableHelper`, `utils.ts` (openAddAndApplyFilters, TEST_DATA_PREFIX)
- VisualElementIds imports: 15 constants from 5 groups
- `@faker-js/faker` for test data generation
