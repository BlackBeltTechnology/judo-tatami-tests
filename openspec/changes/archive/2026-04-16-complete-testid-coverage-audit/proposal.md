## Why

A cross-model audit of DataTestIdValidation specs revealed that many VisualElementIds exports are neither tested in the spec files nor documented in the test reports. ActionGroupTest has ~35 undocumented constants, RelationTest ~13, OperationParametersTest ~9, CRUDActionsTest ~4, and DebateTest ~2. Additionally, some test reports contain inaccuracies (e.g., OperationParametersTest lists GardenInfoTable as "unreachable via sidebar" even though it IS tested). This change closes all gaps so every exported constant is either asserted or has a documented reason for exclusion.

## What Changes

- **Add missing DataTestIdValidation tests** for sidebar-reachable entities that have VisualElementIds exports but no coverage:
  - ActionGroupTest: Documents table/view, SpaceProbe table/form/view, StarSystem table/form/view, SpaceShip table/view, Matter table/view, and other sidebar-accessible entities
  - CRUDActionsTest: ThingInfo table/form/view, ItemInfo table/view
  - DebateTest: (minimal — primarily report documentation gaps)
  - OperationParametersTest: Flower base entity table, Garden base entity table
  - RelationTest: TransferObjectB/D/F table/form/view, InlineSingleAssociations table/form/view
- **Update all 5 test reports** (`testreport.md`) to document every remaining untested constant with a root-cause label (`AGGREGATION`, `unreachable-via-sidebar`, `createable=false`, `feature-gap`, `conditional`, `duplicate-variant`)
- **Fix report inaccuracies** in OperationParametersTest (GardenInfo*/FlowerInfo* listed as unreachable despite being tested)
- **Add Dashboard constant documentation** — `ActorDashboard`/`GodDashboard` is exported in every model but never documented

## Capabilities

### New Capabilities
- `complete-testid-coverage-audit`: Comprehensive audit ensuring every VisualElementIds export across ActionGroupTest, CRUDActionsTest, DebateTest, OperationParametersTest, and RelationTest is either E2E-tested or documented in the test report with a root-cause label

### Modified Capabilities
- `data-testid-validation`: ActionGroupTest spec gains tests for previously uncovered sidebar-reachable entities
- `crudactions-testid-validation`: CRUDActionsTest spec gains ThingInfo and remaining ItemInfo coverage
- `debatetest-testid-validation`: DebateTest report gains documentation for ProTO/ConTO Form/Table and CreateArgumentInput Table/View constants
- `relationtest-testid-validation`: RelationTest spec gains TransferObjectB/D/F and InlineSingleAssociations coverage or documentation

## Impact

- **5 DataTestIdValidation.spec.ts files** — new test blocks added for uncovered entities
- **5 testreport.md files** — "Not Rendered" sections updated with complete constant-level enumeration
- **No generator changes** — all gaps are in test/documentation layer
- **No breaking changes** — additive tests only
- **Stability runs required** after adding new tests (20x per model)
