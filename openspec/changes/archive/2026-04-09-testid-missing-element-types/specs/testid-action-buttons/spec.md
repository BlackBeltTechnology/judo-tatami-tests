## ADDED Requirements

### Requirement: ActionButtonVisualElement fields have data-testid attributes
The system SHALL render a `data-testid` attribute on standalone `ActionButtonVisualElement` fields (action buttons that appear directly inside a form group, not inside a `ButtonGroupVisualElement` dropdown) matching the ID declared in `VisualElementIds`.

#### Scenario: Creature form standalone action buttons have testids
- **WHEN** the user opens the Creature create form (`ViewCreatureForm`)
- **THEN** the `actionButton` ("create") button SHALL be locatable via `getByTestId(ViewCreatureForm.form.actionButton.id)`
- **THEN** the `actionButton_2` ("do not create") button SHALL be locatable via `getByTestId(ViewCreatureForm.form.actionButton_2.id)`

### Requirement: OperationFormMappedInputCallOperationSelectorCallOperationButton has a data-testid attribute
The system SHALL render a `data-testid` attribute on the call/submit button inside an operation selector form (the button that executes a mapped-input operation) matching the ID declared in `VisualElementIds`.

#### Scenario: Creature table selector submit button has testid
- **WHEN** the Creature table is opened in selector mode (e.g., via a Punish or Reward operation call from a Planet view)
- **THEN** the submit call button SHALL be locatable via `getByTestId(ViewCreatureTable.actions.viewPlanetViewGroup_2RightCreaturesPunishCreatureCallOperation.id)`
