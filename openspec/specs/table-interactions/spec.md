# Feature: Table Interactions

## Overview

Tables in JUDO-generated applications support three key interaction patterns: **filtering** (narrowing visible rows by attribute criteria), **sorting** (ordering rows by column values), and **pagination** (navigating through large datasets in pages). These interactions apply to both Access Table Pages and embedded relation tables.

## Behaviors

### Filtering

Filters are applied via a filter panel that can be opened on the table. Multiple filters can be combined (AND logic). Each filter consists of an attribute, an operator, and a value.

#### String Filter Operators

| Operator | Behavior | Example |
|---|---|---|
| **Like** | Substring match (contains) | `Like "foo"` matches "foobar", "bazfoo" |
| **Equal** | Exact match | `Equal "foo"` matches only "foo" |
| **Not equal** | Inverse exact match | `Not equal "foo"` matches everything except "foo" |
| **Matches** | Regex pattern match | `Matches "A{1,3}$"` matches "A", "AA", "AAA" |
| **Less than** | Lexicographic comparison | `Less than "C"` matches "A", "B" |
| **Greater than** | Lexicographic comparison | `Greater than "C"` matches "D", "E" |
| **Less or equal** | Lexicographic comparison | `Less or equal "C"` matches "A", "B", "C" |
| **Greater or equal** | Lexicographic comparison | `Greater or equal "C"` matches "C", "D", "E" |

#### Numeric Filter Operators

| Operator | Behavior |
|---|---|
| **Equal** | Exact numeric match |
| **Not equal** | Inverse numeric match |
| **Less than** | Strictly less than the value |
| **Less or equal** | Less than or equal to the value |
| **Greater than** | Strictly greater than the value |
| **Greater or equal** | Greater than or equal to the value |
| **Is empty** | Field is null (no value set) |
| **Is not empty** | Field has a non-null value |

#### Enum Filter Operators

| Operator | Behavior |
|---|---|
| **Equal** | Matches the selected enum value |
| **Not equal** | Matches everything except the selected enum value |

Enum values are presented as autocomplete/dropdown options in the filter panel.

#### Filter UX

- **Add filter**: Open the filter panel, select an attribute, select an operator, fill a value, apply.
- **Multiple filters**: Multiple filters are combined with AND logic. E.g., `Name Like "prefix" AND Magnitude > 4` returns only rows matching both.
- **Clear filters**: A clear button resets all active filters and shows the full dataset.
- **Filter persistence**: Filters remain active while navigating table pages (pagination).
- **Eager filtering**: On aggregation tables (in-memory data), filters may apply client-side without a network round-trip.

### Sorting

- **Click column header**: First click sorts ascending, second click sorts descending, third click resets to default order.
- **Sort indicator**: The column header displays an arrow indicating the current sort direction.
- **Single-column sort**: Only one column can be sorted at a time.
- **Sort with pagination**: Sorting applies to the entire dataset, not just the visible page.

### Pagination

- **Page size selector**: Users can choose from page sizes: 5, 10, 25, 50 rows per page.
- **Page navigation**: Next page and previous page buttons navigate between pages.
- **Row count display**: Shows the current range and total count (e.g., "1-10 / 26").
- **Last page**: Shows only the remaining rows (e.g., page 3 of 26 items at size 10 shows "21-26 / 26").
- **Disabled navigation**: The next button is disabled on the last page; the previous button is disabled on the first page.
- **Default page size**: 10 rows per page.

## Relation to Domain Model

- **Filterable attributes**: All primitive attributes on a transfer object are filterable. The available filter operators depend on the attribute's data type (String, Numeric, Enum, Boolean, Date, Timestamp).
- **Sortable columns**: All columns with primitive type attributes support sorting.
- **Pagination**: Applies to both server-side (access tables, association tables) and client-side (aggregation tables) data sources.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| `GodGalaxiesAccessTablePage.spec.ts` | ActionGroupTest | 4 | String filters (Like, Equal, Not equal, Matches, Less/Greater than/or equal), numeric filters (Equal, Not equal, Less/Greater than/or equal, Is empty, Is not empty), column sorting (Name, Magnitude) |
| `MatterAssociationRelationTablePage.spec.ts` | ActionGroupTest | 6 | Enum filter (Equals, Not equals), numeric filter on association table, sorting (mass ascending/descending), pagination (5/10/25/50 page sizes, next/prev navigation, row count display) |
| `StarsAggregationTable.spec.ts` | ActionGroupTest | 4 | Aggregation table eager filter (Equal), pagination (page sizes, next/prev), sorting (ascending/descending by name) |

## Gaps & Notes

- **Boolean filters**: No dedicated test for boolean-specific filter operators. Boolean columns are tested via Is empty / Is not empty on numeric fields.
- **Date/Timestamp filters**: No explicit tests for date-range or timestamp-range filtering.
- **Multi-column sort**: Not supported — only single-column sorting is tested.
- **Filter on relation tables vs access tables**: Filtering is verified on both access tables (Galaxies) and relation tables (Matter, Stars), confirming the behavior is consistent across contexts.
