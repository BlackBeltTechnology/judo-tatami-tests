## Context

Cross-model audit revealed that many VisualElementIds exports are neither tested in `DataTestIdValidation.spec.ts` nor documented in `testreport.md`. The root cause is twofold: (1) specs were written Galaxy-/entity-focused rather than exhaustively enumerating all sidebar menu items, and (2) test reports documented aggregation gaps at the entity level (e.g., "Planet is asserted") without enumerating the individual constant variants (e.g., `PlanetForm`, `PlanetTable`, `ViewPlanetForm`, `ViewPlanetTable`).

Model file analysis (`.model` XML — `<menuItems>` and `<accesses>` elements) reveals the ground truth for sidebar accessibility. Several report inaccuracies stem from labeling sidebar-accessible entities as `AGGREGATION`-suppressed.

## Goals / Non-Goals

**Goals:**
- Every VisualElementIds exported constant is either tested or documented with a root-cause label
- Test reports enumerate constants individually, not just entity types
- Report inaccuracies (e.g., sidebar-accessible entities mislabeled as AGGREGATION) are corrected
- New tests follow existing patterns (table/form/view coverage per sidebar entry)

**Non-Goals:**
- Testing hidden menu items (`hidden="true"` in model)
- Testing Dashboard constants (these represent the app shell, not a testid-bearing page element)
- Changing VisualElementIds generation or the generator
- Adding tests for entities that require complex precondition setup (e.g., InlineSingleAssociations requiring pre-existing TransferObjectB records) — document instead

## Decisions

### Decision 1: Use model `<menuItems>` as the source of truth for sidebar accessibility

**Rationale:** The `.model` XML file's `<menuItems>` elements definitively show which entities appear in the sidebar. This resolves ambiguity about whether an entity is "reachable" without running the app.

**Sidebar entries per model (from model analysis):**

**ActionGroupTest (God actor) — 12 menu items:**

| # | Menu Label | Access | VisualElementIds Prefix | Tested? |
|---|---|---|---|---|
| 1 | Galaxies | galaxies | `ViewGalaxy*` | All 3 (Form/Table/View) |
| 2 | Matters | matter | `ViewMatter*` | Form only |
| 3 | Planet | earth (single, derived) | `ViewPlanet*` | View only (no table for single-entity access) |
| 4 | Creatures | creatures (createable=false) | `ViewCreature*` | Table partial only |
| 5 | Documents of Galaxies | galaxyDocuments | `BinaryTypeTestGalaxyDocumentTransfer*` | Form only |
| 6 | Color Info | starsEntity (hidden=true) | `Star*` | Skip (hidden) |
| 7 | Star Systems | professionals | `CreatePageTestStarSystemTransfer*` | None |
| 8 | Space Probes | spaceProbes | `EntitiesOnFrontendSpaceProbe*` | None |
| 9 | Spaceships | spaceShips | `ReadOnlyTestSpaceShipTransfer*` | Form only |
| 10 | Crews | Crews | `ReadOnlyTestCrewTransfer*` | None (mislabeled AGGREGATION) |
| 11 | Missions | missions | `ReadOnlyTestMissionTransfer*` | None (mislabeled AGGREGATION) |
| 12 | Engines | Engines | `ReadOnlyTestEngineTransfer*` | None (mislabeled AGGREGATION) |

**CRUDActionsTest (Actor) — 2 menu items:**

| # | Menu Label | VisualElementIds Prefix | Tested? |
|---|---|---|---|
| 1 | Single | `BoxSingleRelations*` | All 3 |
| 2 | Many | `BoxManyRelations*` | All 3 |

**DebateTest (Actor) — 1 menu item:**

| # | Menu Label | VisualElementIds Prefix | Tested? |
|---|---|---|---|
| 1 | DebateTO | `DebateTOTransferObject_*` | All 3 |

**OperationParametersTest (Actor) — 4 menu items + 4 menu operations:**

| # | Menu Label | VisualElementIds Prefix | Tested? |
|---|---|---|---|
| 1 | Gardeners | `GardenerInfo*` | All 3 |
| 2 | Florists | `FloristInfo*` | All 3 |
| 3 | Gardens | `GardenInfo*` | Table only (createable=true in model, Form/View untested) |
| 4 | Flowers | `FlowerInfo*` | Table only (createable=false, Form/View unreachable) |

**RelationTest (Actor) — 10 menu items:**

| # | Menu Label | VisualElementIds Prefix | Tested? |
|---|---|---|---|
| 1 | TransferObjectA | `TransferObjectATransferObject_*` | All 3 |
| 2 | TransferObjectB | `TransferObjectBTransferObject_*` | None |
| 3 | TransferObjectC | `TransferObjectCTransferObject_*` | None (mislabeled AGGREGATION) |
| 4 | TransferObjectD | `TransferObjectDTransferObject_*` | None |
| 5 | TransferObjectE | `TransferObjectETransferObject_*` | None (mislabeled AGGREGATION) |
| 6 | TransferObjectF | `TransferObjectFTransferObject_*` | None |
| 7 | InlineSingleAssociations | `InlineSingleAssociations*` | None (requires TransferObjectB setup) |
| 8 | TagContainerTransfer | `TagContainerTransfer*` | All 3 |
| 9 | InlineEditTransfer | `InlineEditTransfer*` | All 3 |
| 10 | TransferObjectH | `TransferObjectH*` | All 3 |

### Decision 2: Report inaccuracies to fix

**ActionGroupTest:** Crews, Missions, and Engines are labeled `AGGREGATION` in the report, but the model has explicit sidebar menu items for all three. They are aggregation targets of SpaceShip relations AND independently sidebar-accessible. The testids may or may not render on access pages (this needs runtime verification), but the report should not claim they're "not surfaced as a sidebar-reachable page."

**RelationTest:** TransferObjectC and TransferObjectE are labeled `AGGREGATION` in the report, but both have their own sidebar menu items. They are aggregation targets of TransferObjectA's relations AND independently sidebar-accessible.

**OperationParametersTest:** `GardenInfo*` and `FlowerInfo*` listed as "companion types with no sidebar link" despite GardenInfoTable and FlowerInfoTable being tested in the spec via sidebar navigation. The report should distinguish between tested variants and untested Form/View variants.

### Decision 3: Classify untested constants into "needs test" vs "needs documentation"

**Needs new tests (sidebar-accessible, no complex prerequisites):**

| Model | Entity | Constants | Note |
|---|---|---|---|
| ActionGroupTest | Star Systems | Table/Form/View (3) | Fully untested sidebar entry |
| ActionGroupTest | Space Probes | Table/Form/View (3) | Fully untested sidebar entry |
| ActionGroupTest | Spaceships | Table/View_Edit (2) | Form tested, Table/View missing |
| ActionGroupTest | Documents | Table/View_Edit (2) | Form tested, Table/View missing |
| ActionGroupTest | Matters | Table/View (2) | Form tested, Table/View missing |
| ActionGroupTest | Crews | Table/Form/View (3) | Sidebar-accessible, needs runtime check |
| ActionGroupTest | Missions | Table/Form/View (3) | Sidebar-accessible, needs runtime check |
| ActionGroupTest | Engines | Table/Form/View (3) | Sidebar-accessible, needs runtime check |
| OperationParametersTest | Gardens | Form/View (2) | Table tested, createable=true, can test Form+View |
| RelationTest | TransferObjectB | Table/Form/View (3) | Sidebar-accessible, simple entity |
| RelationTest | TransferObjectD | Table/Form/View (3) | Sidebar-accessible, simple entity |
| RelationTest | TransferObjectF | Table/Form/View (3) | Sidebar-accessible, simple entity |
| RelationTest | TransferObjectC | Table/Form/View (3) | Sidebar-accessible (verify at runtime) |
| RelationTest | TransferObjectE | Table/Form/View (3) | Sidebar-accessible (verify at runtime) |

**Needs documentation only (not sidebar-accessible or requires complex setup):**

| Model | Constants | Root-cause label |
|---|---|---|
| All models | `*Dashboard` | `dashboard-shell` — app shell, not a testid-bearing page element |
| ActionGroupTest | `PlanetForm`, `PlanetTable` | `single-entity-access` — Planet is a derived single-entity access, no table/form page |
| ActionGroupTest | `StarForm`/`StarTable`/`StarView` | `unreachable-via-sidebar` — no sidebar entry for Stars |
| ActionGroupTest | `CreatureTable` (base variant) | `unreachable-via-sidebar` — sidebar routes to ViewCreature* |
| ActionGroupTest | `ViewAstronomerTransferObject_Table`/`_View` | `unreachable-via-sidebar` — reachable only through Galaxy view embedded relation |
| ActionGroupTest | `ViewCreatureForm`/`ViewCreatureView` | `unreachable-via-sidebar` — Creature table is sidebar-accessible but createable=false; no form. View only reachable via row click |
| ActionGroupTest | Various others (Entropy, MagicWand, MatterCreator, DivisionByZero, StackOverflow, etc.) | `unreachable-via-sidebar` — no sidebar entry |
| CRUDActionsTest | `ThingInfo*` (3) | `unreachable-via-sidebar` — reachable only through BoxManyRelations embedded relations |
| CRUDActionsTest | `ItemInfoItemInfo`/`ItemInfoView` | `unreachable-via-sidebar` — ItemInfoForm tested via embedded table, but Table/View not reachable independently |
| DebateTest | `ConTO_Form`/`_Table`, `ProTO_Form`/`_Table` | `AGGREGATION` — aggregated entities with no sidebar entry |
| DebateTest | `CreateArgumentInput_Table`/`_View` | `unreachable-via-sidebar` — operation-input form only |
| OperationParametersTest | Base entity variants (`Flower*`, `Garden*`, etc.) | `unreachable-via-sidebar` — sidebar routes to `*Info*` transfer variants |
| OperationParametersTest | All companion entities | Already documented, needs accuracy fix |
| RelationTest | `InlineSingleAssociations*` | `complex-prerequisites` — requires TransferObjectB records pre-created |

### Decision 4: Test structure for new test blocks

Follow the existing pattern established per model:
1. **Table test**: container + toolbar (filter, refresh, create) + columns
2. **Form test**: container + field inputs + action buttons (back, create)
3. **View test**: container + fields + action buttons (back, refresh, delete)
4. **Row actions** (if entity has enough data): delete inline + view in dropdown
5. **Filter dialog**: dialog title + apply button

For entities where `createable=false` in the model access, skip form and view tests (no create → can't seed a record → can't navigate to view).

### Decision 5: Approach for Crews/Missions/Engines and TransferObjectC/E

These entities are sidebar-accessible but were labeled AGGREGATION. The generator may or may not suppress their access-page testids. The approach:
1. Navigate to the sidebar entry at runtime
2. If testids render → write tests
3. If testids are suppressed → document as `AGGREGATION` with note "sidebar-accessible but testids suppressed by generator due to aggregation relation"

This is a runtime verification task per entity.

## Risks / Trade-offs

**[Risk] Crews/Missions/Engines/TransferObjectC/E testids may be suppressed despite having sidebar entries** → Mitigation: Runtime verification before writing tests. If suppressed, document with accurate label rather than assuming.

**[Risk] New tests increase total E2E runtime** → Mitigation: New test blocks use the same parallel worker model. Table-only tests (no data creation) add ~2-3s each. Full table+form+view adds ~5-8s per entity. Total estimated increase: ~60-90s across all models.

**[Risk] Stability regressions in existing tests when adding new test blocks** → Mitigation: Run 20x stability for each model after changes. Existing tests should not be affected since new test blocks are independent `test.describe` blocks.
