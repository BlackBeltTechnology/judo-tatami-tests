# Feature: Cards and Labels (Rich Form Layouts)

## Overview

The Cards and Labels model tests **complex form layouts and rich widget configurations** in JUDO-generated UIs. It exercises advanced layout primitives (Groups, TabBars, Dividers, Placeholders), alternative widget modes (radio buttons for enums, read-only text display, multi-line text), conditional visibility (`enabledBy`/`hiddenBy` on tabs), and icon-annotated menu items.

## Behaviors

### Layout Primitives

#### Groups
- **Framed groups**: Bordered panels with a title label, containing form fields.
- **Unframed groups**: Logical groupings without visible borders.
- **Nested groups**: Groups can contain other groups for multi-level layout.
- **Column layout**: Groups support `col` width specification (e.g., `col=7` for left side, `col=5` for right side).

#### TabBars
- Multiple tabs organized in a horizontal tab strip.
- Each tab contains its own content (fields, tables, relation widgets).
- **Scrollable tabs**: When there are many tabs (e.g., 11 tabs), the tab bar becomes scrollable/overflowing.
- **Empty tabs**: Tabs can have no content, useful for placeholder/reserved UI slots.
- **Conditional tabs**:
  - `enabledBy`: A tab is disabled (not clickable) unless a boolean attribute is true.
  - `hiddenBy`: A tab is completely hidden when a boolean attribute is true.

#### Dividers
- Visual separator lines within a form group.
- Can have a label (e.g., "Birth data", "Description", "Hello Professional").
- Used to organize sections within a group.

#### Placeholders
- Reserved empty space in the layout.
- Rendered as blank areas that maintain the form's grid structure.

#### TextFields (Static Text)
- Static read-only text displayed in the form.
- Example: "You can check your data here."
- Not bound to any entity attribute — purely informational.

### Widget Modes

#### Text Widget (TEXT)
- Renders an attribute as read-only display text instead of an editable input.
- Used for computed/derived display values (e.g., full name, description preview).

#### Enum Radio Widget (RADIO)
- Renders an enum attribute as radio buttons instead of a dropdown/combobox.
- Each enum member is a labeled radio option.
- Only one option can be selected at a time.

#### Multi-Line Text
- Text attributes configured with `textMultiLine: true` render as a textarea instead of a single-line input.
- Used for descriptions and long-form content.

#### Boolean Checkbox
- Boolean attributes render as checkboxes.
- Toggle-switch icon variants may be used for boolean fields representing feature flags.

### Conditional Visibility

- **`enabledBy`**: A UI element (tab, field, group) is enabled only when a specific boolean attribute is `true`. When `false`, the element is rendered but disabled/grayed out.
- **`hiddenBy`**: A UI element is completely hidden when a specific boolean attribute is `true`. When `false`, the element is visible and interactive.

### Menu Item Icons

- Actor menu items can have icon annotations (e.g., `face-man` icon for "Professionals With Icon").
- Menu items without icons render as plain text buttons.

### Tested Form Layouts

#### ProfessionalInfo1 (Without Icon)
```
┌─────────────────────────────────────────────────────────────┐
│ ProfessionalInfo1 Table (name, qualification, rank, isActive, phone)
├─────────────────────────────────────────────────────────────┤
│                                                              │
│  ┌── col=7 ────────────────────┐  ┌── col=5 ──────────────┐│
│  │ "Name" group (framed)       │  │ "Status" group         ││
│  │  firstName, lastName        │  │  isActive (checkbox)   ││
│  │  ───── Birth data ─────    │  │  points (integer)      ││
│  │  placeOfBirth, dateOfBirth  │  │  enthusiasm (COMBO)    ││
│  │  ───── Description ─────   │  │  rank (RADIO)          ││
│  │  description (multi-line)   │  └────────────────────────┘│
│  │                             │                             │
│  │ "Contact details" group     │                             │
│  │  phone, email, website      │                             │
│  │                             │                             │
│  │ "Qualification" group       │                             │
│  │  qualification              │                             │
│  └─────────────────────────────┘                             │
│                                                              │
│  TabBar (11 tabs — "Skills", "Partners", + 9 empty tabs)    │
│  ┌──────────────────────────────────────────────────────────┐│
│  │ Skills: topSkill table + skills table                     ││
│  │ Partners: partners table + mentor table + 3 OperationForms││
│  │ Empty1..Empty9: no content                                ││
│  └──────────────────────────────────────────────────────────┘│
│                                                              │
│  TextField: "You can check your data here."                  │
│  Placeholder                                                 │
│                                                              │
└─────────────────────────────────────────────────────────────┘
```

#### ProfessionalInfo2 (With Icon)
```
┌──────────────────────────────────────────────────────────────┐
│  name (TEXT widget — read-only display)                       │
│  descriptionAsText (multi-line TEXT — read-only)             │
│  ───── Hello Professional ─────                              │
│  ┌── framed group ──────────────────────────────────────────┐│
│  │ points, rank, "Skills enabled" (boolean), "Partners      ││
│  │ hidden" (boolean)                                         ││
│  └──────────────────────────────────────────────────────────┘│
│  Placeholder                                                 │
│  TabBar (4 tabs):                                            │
│    "Skills" [enabledBy: isSkillsEnabled]                     │
│    "Partners" [hiddenBy: isPartnerHidden]                    │
│    "Cases"                                                   │
│    "Something"                                               │
└──────────────────────────────────────────────────────────────┘
```

### Data Model

- **Professional**: Rich entity with ~25 attributes covering all primitive types, enums, derived fields, and relations.
- **Skill**: Composed entity with derived name (from competence), level, importance, and description.
- **Competence**, **SkillLevel**: Reference entities for skills.
- **Case**: Associated entity with name and number.
- **Enums**: `Rank` (gold, silver, bronze), `Level` (nonexistent, extreme, high).
- **Seed data**: 4 professionals, 4 competences, 4 skill levels pre-populated via `init` operation.

## Relation to Domain Model

- **ESM View Definition**: The transfer object's view configuration specifies groups, tabs, dividers, widgets, and conditional visibility.
- **Widget mode**: Set via attributes like `textWidget`, `enumWidget`, `booleanWidget`, `textMultiLine` on the view field definition.
- **enabledBy/hiddenBy**: Boolean expressions on view elements that control runtime visibility/interactivity.
- **Icon**: Menu items can have an `icon` attribute referencing Material Design Icons.

## Test Coverage

| Test File | Model | Tests | What's Verified |
|---|---|---|---|
| *No E2E tests* | CardsAndLabelsTest | 0 | **Model-only** — no Playwright tests exist for this model |

## Gaps & Notes

- **No E2E tests**: This model has no `playwrightTest: true` in test-models.yaml and no Playwright test suite. All layout and widget behaviors are defined only in the ESM model.
- **Rich layout testing gap**: This is the only model that exercises many advanced layout features (Dividers, Placeholders, TextFields, Radio widgets, enabledBy/hiddenBy on tabs, multi-line text, text-display widgets). Without E2E tests, none of these are verified.
- **Potential E2E coverage**: Tests could verify:
  - Groups render with correct framing and column widths
  - TabBar scrolling works with 11+ tabs
  - Empty tabs render without errors
  - enabledBy tab becomes clickable when boolean is toggled
  - hiddenBy tab disappears when boolean is toggled
  - Radio widget renders all enum options and allows selection
  - TEXT widget renders as read-only display text
  - Dividers render with labels
  - Multi-line text fields expand correctly
  - Menu item icons render
