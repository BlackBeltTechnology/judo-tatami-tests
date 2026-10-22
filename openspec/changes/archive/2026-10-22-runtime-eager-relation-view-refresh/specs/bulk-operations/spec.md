## ADDED Requirements

### Requirement: The effect of a bulk operation is observable in the table it was invoked from

When a modeled bulk operation is invoked over a selection in a relation table and the operation
succeeds, the deployed frontend-runtime actor SHALL make the resulting change visible in that table.
The user SHALL NOT have to close and re-open the containing view, navigate away, or reload the
application to see the result.

Rows that were not part of the selection SHALL be left unchanged.

#### Scenario: An operation over a selection updates the selected rows in place

- **GIVEN** a relation table showing two persisted rows with an unset boolean attribute
- **AND** one of the two rows is selected
- **WHEN** a modeled bulk operation that sets that attribute is invoked and succeeds
- **THEN** the selected row shows the new value in the same table
- **AND** the row that was not selected still shows its previous value

#### Scenario: A second operation over a multi-row selection updates every selected row

- **GIVEN** a relation table showing two persisted rows whose boolean attribute is set
- **AND** both rows are selected
- **WHEN** a modeled bulk operation that clears that attribute is invoked and succeeds
- **THEN** both rows show the cleared value in the same table
