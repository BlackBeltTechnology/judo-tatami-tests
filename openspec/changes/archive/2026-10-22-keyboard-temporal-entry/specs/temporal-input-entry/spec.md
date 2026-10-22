## Purpose

Defines how E2E specs enter, clear and assert date, datetime and time values, so that the same spec works unchanged on the runtime and the React template using canonical test ids only.

## ADDED Requirements

### Requirement: Temporal values are entered through the field root

A spec SHALL enter a date, datetime or time value by focusing `field::<id>`, selecting all sections and typing the value's digits in display order. A spec SHALL NOT `fill()` a temporal field, use role, label, placeholder or class locators for it, or use pointer coordinates.

#### Scenario: Enter a datetime on both engines
- **GIVEN** an empty datetime field `field::<id>` on either engine, with locale `en-US`
- **WHEN** the spec enters `11/05/2024 12:12:12`
- **THEN** `field::<id>::input` has the value `11/05/2024 12:12:12`

#### Scenario: Overwrite a value
- **GIVEN** a date field holding `05/12/2024`
- **WHEN** the spec enters `01/22/2025`
- **THEN** `field::<id>::input` has the value `01/22/2025`

#### Scenario: Clear a value
- **GIVEN** a date field holding a value
- **WHEN** the spec enters an empty string
- **THEN** `field::<id>::input` has an empty value

### Requirement: Temporal values are asserted on the value input

A spec SHALL assert a temporal field's value on `field::<id>::input`, comparing it with the display string for the pinned locale.

#### Scenario: Persisted value after save
- **GIVEN** a date entered as `01/22/1995` and saved
- **WHEN** the view page reloads
- **THEN** `field::<id>::input` has the value `01/22/1995`

### Requirement: Locale and timezone are pinned

Every Playwright run SHALL use browser locale `en-US` and timezone `UTC`, whatever the runner machine's settings.

#### Scenario: Runner in another timezone
- **GIVEN** a runner machine set to `Europe/Budapest` and `hu-HU`
- **WHEN** a spec enters `11/05/2024 12:12:12`
- **THEN** the field shows `11/05/2024 12:12:12` and the saved timestamp is `2024-11-05T12:12:12Z`
