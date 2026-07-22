## ADDED Requirements

### Requirement: ProTO and ConTO Form/Table constants SHALL be documented in the report

DebateTest exports `ProTOTransferObject_Form`, `ProTOTransferObject_Table`, `ConTOTransferObject_Form`, and `ConTOTransferObject_Table`. Only the `_View` variants are tested (via parent-view/operation paths). The untested Form/Table variants SHALL be documented.

#### Scenario: ProTO Form and Table listed in Not Rendered
- **WHEN** `ProTOTransferObject_Form` and `ProTOTransferObject_Table` are exported but only `ProTOTransferObject_View` is tested
- **THEN** both SHALL be listed in "Not Rendered" with label `AGGREGATION` and note "ProTO is an aggregation target; Form and Table pages are not independently accessible. View is tested via DebateTO embedded pros table navigation."

#### Scenario: ConTO Form and Table listed in Not Rendered
- **WHEN** `ConTOTransferObject_Form` and `ConTOTransferObject_Table` are exported but only `ConTOTransferObject_View` is tested
- **THEN** both SHALL be listed in "Not Rendered" with label `AGGREGATION` and note "ConTO is an aggregation target; Form and Table pages are not independently accessible. View is tested via DebateTO embedded cons table navigation."

### Requirement: CreateArgumentInput Table and View constants SHALL be documented in the report

DebateTest exports `CreateArgumentInputCreateArgumentInput_Table` and `CreateArgumentInputCreateArgumentInput_View`. Only the `_Form` variant is tested (as an operation input dialog). The Table and View variants SHALL be documented.

#### Scenario: CreateArgumentInput Table and View listed in Not Rendered
- **WHEN** `CreateArgumentInputCreateArgumentInput_Table` and `CreateArgumentInputCreateArgumentInput_View` are exported but only `_Form` is tested
- **THEN** both SHALL be listed in "Not Rendered" with label `unreachable-via-sidebar` and note "CreateArgumentInput is an operation-input form; Table and View pages are generated but not rendered in the UI"
