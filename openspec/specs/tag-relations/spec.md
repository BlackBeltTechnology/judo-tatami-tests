# Feature: Tag Relations

## Overview

Tag relations are an alternative UI representation for collection relations. Instead of a data grid table, the related entities are rendered as **tag chips** — small labeled badges that can be added, removed, and navigated. This is suitable for collections where each related entity is identified by a single label (typically its name).

## Behaviors

### Tag Chip Display

- Each related entity renders as a clickable tag/chip showing its name.
- Multiple tags are displayed inline, side by side.
- Tags can be clicked to navigate to the entity's view page.

### Relation Type Variants

#### Collection Aggregation Composition (Form Page)

- **Create tag**: A create action adds a new composed entity. The entity name appears as a tag immediately.
- **Remove individual tag**: Clicking the X button on a tag removes it. Since it's a composition, the entity is deleted.
- **No "Clear all" button**: Composition ownership prevents mass unlink — each removal is a deletion.
- **Persistence**: After saving the parent form, the tags persist on the view page.

#### Collection Aggregation Association (Form Page + View Page)

- **Add via selector dialog**: Opens a range picker to select existing entities. Selected entities appear as tags.
- **Add via autocomplete**: Type in an autocomplete input to search and select entities from a dropdown.
- **Clear all**: A "Clear all" button removes all tags at once (unlinks but doesn't delete).
- **Remove individual tag**: Click X on a tag to remove it (unlink).
- **Persistence**: Tags set on the Form Page persist after save and appear on the View Page.
- **Derived mirror**: On the View Page, a derived tag component mirrors the primary component, reflecting all add/remove changes in real-time.

#### Collection Transient (Form Page + View Page)

- **Add via selector dialog**: Select existing entities to display as tags.
- **Remove individual tag**: Click X to remove.
- **NOT persisted**: After saving (Form submit or View Page Update), all transient tags are cleared. They exist only during the current editing session.

#### Collection Association Composition (View Page)

- **Create tag**: Opens a create form. After submission, the new entity appears as a tag.
- **Remove tag**: Clicking X on a tag triggers a Yes/No confirmation dialog, then deletes the entity.
- **Derived mirror**: A derived component mirrors all changes.
- **Navigate**: Click a tag's button to navigate to the entity's view page.

#### Collection Association Association (View Page)

- **Add via autocomplete**: Type to search and select entities.
- **Create inline**: Create new entities that appear as tags.
- **Clear all**: Remove all tags at once.
- **Remove individual tag**: Click X to unlink.
- **Derived mirror**: A derived component mirrors changes.
- **Navigate**: Click a tag to navigate to the entity's view.

### Derived Tag Components

On View Pages, some tag components have a **derived mirror** — a second, read-only tag component that reflects the same collection. When the primary component is modified (add, remove, clear), the derived component updates in sync. This validates that derived collections correctly recompute.

### Operations Summary by Relation Type

| Relation Type | Context | Add Methods | Remove | Clear All | Navigate | Persists |
|---|---|---|---|---|---|---|
| Aggregation Composition | Form | Create | X (delete) | No | No | Yes |
| Aggregation Association | Form + View | Selector, Autocomplete | X (unlink) | Yes | Yes (View) | Yes |
| Transient | Form + View | Selector | X (unlink) | No | No | No |
| Association Composition | View | Create form | X + confirm (delete) | No | Yes | Yes |
| Association Association | View | Autocomplete, Create, Selector | X (unlink) | Yes | Yes | Yes |

## Relation to Domain Model

- **Transfer Object Representation**: The tag component is selected in the ESM model UI definition as an alternative to the default table widget for collection relations.
- **Composition vs. Association**: Same ownership semantics as table-based relations — composition means deletion on remove, association means unlink.
- **Transient**: Marked as transient on the transfer object. Changes are not sent to the backend on save.
- **Derived**: A derived collection defined by an expression. Mirrors the primary collection for validation purposes.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| `TagRepresantedRelationsTest.spec.ts` | RelationTest | 8 | Aggregation Composition on Form (create, remove), Aggregation Association on Form (selector, autocomplete, clear, remove), Transient on Form (add, remove — NOT persisted after save), Aggregation Composition on View Page (skipped - JNG-5969), Aggregation Association on View Page (autocomplete, selector, clear, remove, derived mirror, navigate), Transient on View Page (add, remove, NOT persisted after Update), Association Composition on View Page (create, remove with confirmation, derived mirror, navigate), Association Association on View Page (autocomplete, create, clear, remove, derived mirror, navigate) |

## Gaps & Notes

- **Skipped test**: Test 4 (Collection Aggregation Composition on View Page) is skipped due to JNG-5969 — this would have tested create, remove, and removeAll with derived component mirroring on the View Page.
- **No bulk operations**: Tag components don't support checkbox selection or bulk operations — removal is one-at-a-time (or Clear All).
- **Transient not persisted**: This is by design — transient relations are for temporary data during form editing (e.g., staging before an operation). Tests explicitly verify that transient tags disappear after save/update.
