## ADDED Requirements

### Requirement: ThingInfo entity constants SHALL be documented in the report

CRUDActionsTest exports `ThingInfoThingInfo`, `ThingInfoForm`, and `ThingInfoView` but these are not sidebar-accessible (only 2 sidebar entries: "Single" and "Many"). ThingInfo is reachable only through the `things`/`bigThings` relations on BoxManyRelations view. These SHALL be documented.

#### Scenario: ThingInfo constants listed in Not Rendered
- **WHEN** `ThingInfoThingInfo`, `ThingInfoForm`, and `ThingInfoView` are exported but have no sidebar entry
- **THEN** each SHALL be listed in the "Not Rendered" section with label `unreachable-via-sidebar` and note explaining they are reachable only via BoxManyRelations embedded relations

### Requirement: ItemInfo Table and View constants SHALL be documented in the report

`ItemInfoItemInfo` (table page) and `ItemInfoView` (view page) are exported but not tested. `ItemInfoForm` IS tested via the embedded Items table create flow. The untested variants SHALL be documented.

#### Scenario: ItemInfo table and view constants listed in Not Rendered
- **WHEN** `ItemInfoItemInfo` and `ItemInfoView` are exported but only `ItemInfoForm` is tested
- **THEN** `ItemInfoItemInfo` and `ItemInfoView` SHALL be listed in "Not Rendered" with label `unreachable-via-sidebar` and note "ItemInfoForm tested via embedded Items table; Table and View pages not independently accessible"
