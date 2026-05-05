## ADDED Requirements

### Requirement: Every VisualElementIds export SHALL be tested or documented

For each of the 5 models with DataTestIdValidation specs (ActionGroupTest, CRUDActionsTest, DebateTest, OperationParametersTest, RelationTest), every `export const` in `VisualElementIds.ts` SHALL either be imported and asserted in `DataTestIdValidation.spec.ts` OR listed in the "Not Rendered" section of `testreport.md` with a root-cause label.

#### Scenario: No undocumented constants remain
- **WHEN** a reviewer lists all `export const` names from a model's `VisualElementIds.ts`
- **THEN** every constant name SHALL appear in at least one of: (a) an `import` statement in `DataTestIdValidation.spec.ts`, or (b) the "Not Rendered" table in `testreport.md`

### Requirement: Test reports SHALL enumerate constants individually

The "Not Rendered" section of each `testreport.md` SHALL list individual constant names (e.g., `ViewStarTable`, `ViewStarView`), not just entity types (e.g., "Star"). Each entry SHALL have a root-cause label from the standard set.

#### Scenario: Constant-level enumeration in reports
- **WHEN** an entity type has multiple exported constants (e.g., Form, Table, View variants)
- **THEN** each untested variant SHALL be listed separately with its own root-cause label
- **THEN** tested variants of the same entity SHALL NOT appear in the "Not Rendered" section

### Requirement: Root-cause labels SHALL use a standard taxonomy

Each entry in the "Not Rendered" section SHALL use exactly one label from: `AGGREGATION`, `unreachable-via-sidebar`, `createable=false`, `feature-gap`, `conditional`, `single-entity-access`, `complex-prerequisites`, `hidden-menu-item`, `dashboard-shell`.

#### Scenario: Valid root-cause label used
- **WHEN** a constant is listed in "Not Rendered"
- **THEN** the label SHALL be one of the standard taxonomy values
- **THEN** the label SHALL accurately reflect the model's `<menuItems>` and `<accesses>` declarations

### Requirement: Dashboard constants SHALL be documented

Each model's `*Dashboard` export (`ActorDashboard` or `GodDashboard`) SHALL be listed in the "Not Rendered" section with the `dashboard-shell` label.

#### Scenario: Dashboard constant documented
- **WHEN** a model's `VisualElementIds.ts` exports a `*Dashboard` constant
- **THEN** the `testreport.md` SHALL list it in "Not Rendered" with label `dashboard-shell` and note "App shell container, not a testid-bearing page element"

### Requirement: Sidebar-accessible entities mislabeled as AGGREGATION SHALL be corrected

If an entity has both an `AGGREGATION` relation targeting it AND its own `<menuItems>` sidebar entry, the test report SHALL NOT label it as `AGGREGATION`-inaccessible. It SHALL either be tested via its sidebar entry or documented with a more specific label.

#### Scenario: ActionGroupTest Crews/Missions/Engines reclassified
- **WHEN** the model declares sidebar menu items for "Crews", "Missions", and "Engines"
- **THEN** their constants SHALL NOT be labeled `AGGREGATION` in the test report
- **THEN** they SHALL either be tested via their sidebar entries or labeled with their actual access constraint

#### Scenario: RelationTest TransferObjectC/E reclassified
- **WHEN** the model declares sidebar menu items for "TransferObjectC" and "TransferObjectE"
- **THEN** their constants SHALL NOT be labeled `AGGREGATION` in the test report
- **THEN** they SHALL be tested via their sidebar entries

### Requirement: OperationParametersTest Gardens Form and View SHALL be tested

The Gardens sidebar entry has `createable="true"` in the model. The spec SHALL test `GardenInfoForm` (create form) and `GardenInfoView` (view page) in addition to the already-tested `GardenInfoTable`.

#### Scenario: Gardens create form testids are present
- **WHEN** the user navigates to the Gardens table and opens the create form
- **THEN** the form container (`GardenInfoForm._id`), form visual element, and field inputs SHALL be locatable via `getByTestId`
- **THEN** action buttons (back, create) SHALL be locatable via their testids

#### Scenario: Gardens view page testids are present
- **WHEN** the user creates a Garden record and navigates to its view page
- **THEN** the view container (`GardenInfoView._id`), view visual element, and field values SHALL be locatable via `getByTestId`
- **THEN** action buttons (back, refresh, delete) SHALL be locatable via their testids

### Requirement: OperationParametersTest report SHALL fix companion-type inaccuracy

The report currently lists `GardenInfo*` and `FlowerInfo*` as "companion types with no sidebar link", but `GardenInfoTable` and `FlowerInfoTable` are tested via sidebar navigation. The report SHALL distinguish between tested and untested variants.

#### Scenario: Report correctly reflects tested GardenInfo/FlowerInfo variants
- **WHEN** `GardenInfoTable` and `FlowerInfoTable` are tested in the spec
- **THEN** the report SHALL NOT list them as "unreachable via sidebar"
- **THEN** only untested variants (`FlowerInfoForm`, `FlowerInfoView`) SHALL be listed with accurate labels (`createable=false` for FlowerInfoForm/View; tested variants omitted)

### Requirement: OperationParametersTest base-entity variants SHALL be documented

The `Flower*` (FlowerForm, FlowerTable, FlowerView) and `Garden*` (GardenTable, GardenView) base-entity constants are distinct from the `*Info*` transfer-object variants that the sidebar routes to. These SHALL be documented as `unreachable-via-sidebar`.

#### Scenario: Base-entity constants documented separately from Info variants
- **WHEN** the VisualElementIds exports both `FlowerForm` and `FlowerInfoForm`
- **THEN** the report SHALL list `FlowerForm`, `FlowerTable`, `FlowerView` as `unreachable-via-sidebar` (sidebar routes to `FlowerInfo*`)
- **THEN** the report SHALL list `GardenTable`, `GardenView` as `unreachable-via-sidebar` (sidebar routes to `GardenInfo*`; note: `GardenForm` does not exist as an export)
