## ADDED Requirements

### Requirement: Cancel action has data-testid when editing
The Galaxy view page SHALL render a cancel button with `data-testid` matching `ViewGalaxyView.actions.cancel.id` when a field has been modified.

#### Scenario: Cancel button appears after modifying a field
- **WHEN** the user navigates to a Galaxy view page and modifies a field value
- **THEN** the cancel button SHALL have exactly one DOM element with its declared `data-testid`

### Requirement: Form visual element container has data-testid
The Galaxy create form SHALL render a container with `data-testid` matching `ViewGalaxyForm.form._id`.

#### Scenario: Form container testid is present on create page
- **WHEN** the user opens the Galaxy create form
- **THEN** the form visual element container SHALL have exactly one DOM element with its declared `data-testid`
