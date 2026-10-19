## ADDED Requirements

### Requirement: A relation view of a persisted row shows persisted state

When a relation view is opened for a row that already exists on the server, the deployed
frontend-runtime actor SHALL present that row's persisted state, including the contents of the
collections the view renders. The view SHALL NOT be limited to the fields the parent page happened
to request, and persisted children SHALL NOT be presented as absent.

This holds regardless of how the row was reached (a row action on an embedded relation table, or a
navigation to the relation's own page) and regardless of whether the parent page has been refreshed
since the row was last written.

#### Scenario: Persisted children remain visible after the parent page is refreshed

- **GIVEN** a Galaxy holding a Star that holds two persisted Planets
- **AND** the Galaxy view's own query returns only the Star's `name`
- **WHEN** the Galaxy view is refreshed and the Star is opened again
- **THEN** the Star's `planets` table shows both persisted Planets
- **AND** no user action beyond opening the row is required to see them

#### Scenario: Server-side changes made outside the page become visible

- **GIVEN** a persisted row of a relation collection is displayed
- **AND** that row's data is changed on the server
- **WHEN** the relation view for the owner is opened again
- **THEN** the view shows the changed values rather than the values cached from an earlier read

### Requirement: An unsaved relation row keeps its staged content

When a relation view is opened for a row that has not been persisted yet, the actor SHALL present
the locally staged content of that row and SHALL NOT discard, overwrite or fail it by attempting to
read it from the server. Work in progress on a composition that is only committed when its owner is
saved SHALL survive being viewed.

#### Scenario: A staged child created into a collection still shows its staged values

- **GIVEN** a child has been created into an eager relation collection and its owner has not been saved
- **WHEN** that child's view is opened
- **THEN** the staged values entered for it are shown
- **AND** no read of that child is attempted against the server
- **AND** the owner is still reported as having unsaved changes
