## ADDED Requirements

### Requirement: Collection-relation AddSelector/SetSelector commit

The deployed frontend-runtime actor SHALL commit a relation selector selection when the selector's
canonical `Add` (`AddActionDefinition`) or `Set` (`SetActionDefinition`) action is invoked: the
selected transfers SHALL reach the add/set action handler, and the corresponding relation mutation
SHALL be performed. Persisted owners SHALL use the relation REST API; unsaved eager create-form
owners SHALL update their draft relation in `DataStore`. The selector dialog SHALL close and return
control to the owning form with the relation updated. A selection made through the canonical row-selection checkbox
(`table::<id>::row::<transfer>::cell::__check__`) SHALL be sufficient to commit, and the commit
SHALL NOT require a glyph, label, or DOM-shape fallback interaction.

#### Scenario: Add commits a selected candidate for an unsaved eager owner
- **GIVEN** a many-relation `Add` selector dialog is open from an unsaved eager create form
- **AND** a candidate row is selected via the canonical selection checkbox (row shows `aria-selected="true"`)
- **WHEN** the selector's canonical `Add` action is invoked
- **THEN** the selected transfer reaches the add handler as a non-empty selection
- **AND** the selected transfer is added to the owner draft relation in `DataStore` without a REST request
- **AND** the selector dialog closes and returns to the owning form with the relation containing the added row

#### Scenario: Set commits a selected candidate for an unsaved eager owner
- **GIVEN** a single-relation `Set` selector dialog is open from an unsaved eager create form
- **AND** a candidate row is selected via the canonical selection checkbox
- **WHEN** the selector's canonical `Set` action is invoked
- **THEN** the selected transfer reaches the set handler as a non-empty selection
- **AND** the owner draft's single relation is set to the selected transfer without a REST request
- **AND** the selector dialog closes and returns to the owning form

#### Scenario: Add without a selection does not silently no-op
- **GIVEN** a relation selector dialog is open with no candidate row selected
- **WHEN** the selector's `Add` action is invoked
- **THEN** the runtime does not perform a relation mutation
- **AND** the empty-selection condition is surfaced (the dialog stays open with the action inert or reports the missing selection) rather than being indistinguishable from a failed commit of an actual selection

#### Scenario: prepareOwner-dependent RelationTest scenarios run after the fix
- **GIVEN** the fixed frontend-runtime actor is packed into the homogeneous local `@judo/*@0.33.0` set and redeployed
- **WHEN** the migrated `CrudActionsOnSingleAndManyRelationsTest.spec.ts` `prepareOwner` runs against the runtime
- **THEN** its collection-relation `Add` and single-relation `Set` steps commit through the canonical selectors
- **AND** the prepareOwner-dependent scenarios reach their behavior assertions instead of blocking at the selector commit step
