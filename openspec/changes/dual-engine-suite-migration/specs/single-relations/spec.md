## ADDED Requirements

### Requirement: A link shows its full modeled representation
A single-relation link field SHALL show every display part the model declares for it, with temporal
parts formatted by their type, identically on both engines.

#### Scenario: Name and date parts
- **GIVEN** the Galaxy `astronomer` link, which models `name` and `born` as display parts
- **WHEN** the link has a value
- **THEN** its input shows `<name> <M/D/YYYY>` on both engines

### Requirement: Create stays available after unset
After the user unsets a single relation whose field is enabled, the relation's create action SHALL be
enabled on both engines, so a new target can be created without saving first.

#### Scenario: Unset then create
- **GIVEN** a saved Galaxy with an astronomer
- **WHEN** the user unsets the astronomer
- **THEN** `field::<id>::button::create` is enabled on both engines
- **AND** creating a new astronomer through it fills the field
