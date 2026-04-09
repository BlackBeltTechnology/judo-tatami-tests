## Context

`DataTestIdValidation.spec.ts` currently contains one `test.describe` block covering the Galaxy entity. It tests 13 of the 26 distinct element types the JUDO UI generator emits. The remaining 13 types appear on other pages of the same ActionGroupTest model and are already catalogued in `VisualElementIds.ts` — no generator work is needed, only new test code.

The four capabilities map to four new `test.describe` blocks added to the existing spec file, each targeting the page(s) where those element types naturally appear.

## Goals / Non-Goals

**Goals:**
- Cover every distinct UI element type suffix in `VisualElementIds.ts` with at least one testid assertion
- All new tests live in the existing `DataTestIdValidation.spec.ts` to keep testid validation co-located
- Each new test navigates to the relevant page, asserts the testid is visible, and exits — no data mutation where avoidable

**Non-Goals:**
- Functional correctness of those elements (covered by other spec files)
- Covering every page/entity that has these element types — one representative page per type is sufficient
- Any changes to generator templates or `VisualElementIds.ts`

## Decisions

### One spec file, four new `test.describe` blocks
All four capabilities are added to `DataTestIdValidation.spec.ts` rather than creating new spec files. Rationale: testid validation is a single cross-cutting concern; splitting across files would require duplicating the `prepareGalaxy` setup helpers and the `apiHelper`/`tableHelper` imports.

### Page selection per element type
Each element type is tested on the simplest page where it naturally appears:

| Element type(s) | Page used | Reason |
|---|---|---|
| `DateTypeInput`, `EnumerationTypeToggleButtonbar` | `ViewAstronomerTransferObject_Form` | Both appear together on the Astronomer create form; form is reachable via Galaxy → Astronomer selector |
| `TimeTypeTypeTimeInput` | SpaceShip view/form (or equivalent page that has a time field) | Single page with `TimeTypeTypeTimeInput` in the model |
| `EnumerationTypeCombo`, `ActionButtonVisualElement` | `ViewMagicWandMagicWand_Form` | Both appear on the MagicWand operation input form; `ActionButtonVisualElement` represents OK/Cancel buttons |
| `StringTypeFormatted` | `ViewMessageView` | Only page with `StringTypeFormatted` in `VisualElementIds.ts` |
| `BinaryTypeInput` (+ sub-actions) | `BinaryTypeTestGalaxyDocumentTransfer_Form` | 11 binary fields of varied MIME types; tests one representative field for the container testid, then all 4 sub-action testids |
| `OperationFormMappedInputCallOperationSelectorCallOperationButton` | MagicWand or Creature operation form | These pages have a mapped-input form with a call button |
| Association table actions (`AddSelectorOpenButton`, `BulkRemoveButton`, `RowRemoveButton`, `InlineCreateButton`, `AddSelectorButton`, `SetSelectorButton`) | First relation table that exposes add/set/remove in `VisualElementIds.ts` | These buttons only appear on association (not aggregation) tables |

### Navigation strategy
New tests use the same `apiHelper.gotoWithWait(page)` + `navigateToAccess` helpers already used by existing tests. Where a page requires navigating through a parent entity, the test reuses the `prepareGalaxy` or equivalent helper.

### No data prerequisites for read-only assertions
For pages that only need visibility assertions (not data creation), tests navigate directly without creating records. For association table actions that only appear after a row is selected, a minimal pre-created record is used.

## Risks / Trade-offs

- **SpaceShip / Message page navigation path unclear** → Mitigation: read `VisualElementIds.ts` to find the access point for those pages before writing tests; document the navigation path in test comments.
- **Association table `add` and `set` buttons may require a non-empty selector dialog to be visible** → Mitigation: assert the toolbar button testid only (no need to open the dialog); these buttons render unconditionally when the relation supports add/set.
- **BinaryTypeInput sub-action buttons (`view`, `download`) may be hidden until a file is uploaded** → Mitigation: test only the `upload` button visibility unconditionally; note the conditional nature of the others in a comment, or test with a pre-uploaded file if the page supports it.

## Open Questions

- Which specific page/access point navigates to the SpaceShip view that has `TimeTypeTypeTimeInput`? Needs verification against `VisualElementIds.ts` before implementing.
- Do the MagicWand and Creature operation forms require an existing parent record to navigate to, or are they standalone access table operations?
