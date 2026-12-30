## ADDED Requirements

### Requirement: Backend validation faults are shown per field on both engines
When the backend rejects a save or create with `validation-failed` faults (for example
`MISSING_REQUIRED_ATTRIBUTE`, `MISSING_REQUIRED_RELATION`), each engine SHALL show each fault on the
field it names, with the same message, and the form SHALL stay open.

#### Scenario: Missing required attribute
- **GIVEN** a form with an empty required attribute
- **WHEN** the user saves and the backend answers with a `MISSING_REQUIRED_ATTRIBUTE` fault
- **THEN** the field shows "Missing required attribute." on both engines
- **AND** the form remains open with the entered values

#### Scenario: Several faults at once
- **WHEN** the backend returns faults for two fields
- **THEN** each of the two fields shows its own message on both engines

### Requirement: Attribute-referenced bounds are enforced on both engines
A numeric or temporal input whose model declares `minValueBy` or `maxValueBy` SHALL use the current
value of the referenced attribute as its bound, and SHALL report and refuse an out-of-range value
the same way on both engines.

#### Scenario: Value below the referenced minimum
- **GIVEN** a SpaceShip whose diameter minimum is taken from another attribute
- **WHEN** the user enters a value below that attribute's current value and saves
- **THEN** the field reports the bound on both engines and the value is not saved

#### Scenario: Value above the referenced maximum
- **WHEN** the user enters a value above the referenced maximum
- **THEN** the field reports the bound on both engines and the value is not saved
