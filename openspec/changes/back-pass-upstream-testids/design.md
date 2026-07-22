## Context

This change is the downstream half of the Wave 1 + Wave 2 upstream
testid program tracked in
`/home/balazs/Asztal/prompts/reports/canonize-e2e-locators-to-testid.md`
§8 and itemized in
`/home/balazs/Asztal/prompts/reports/back-pass-handoff-2026-06-10.md`.
The upstream half (catalogue + DOM emission) shipped on 2026-06-10.
The downstream half — converting the previously `// F<n>` exempt
spec sites to `getByTestId(...)` against the new catalogue surface —
is what this change executes.

The methodology is identical to the parent `canonize-e2e-locators-to-testid`
change (Pass 1 substitute → Pass 2 classify remainder → Pass 3 verify
at `--retries=0`). The differences are:

- The label patterns to convert are **finite and enumerated** by the
  hand-off doc (one pattern per finding × known site list per spec),
  not a free-form grep over every non-testid locator.
- The catalogue paths to convert TO are **named in the catalogue's
  new top-level exports** (`Sidebar`, `ActorMenu`, `PlatformTestIds`)
  or in new per-table leaves (`selectActions`, `fieldActions`,
  `editActions`, `addNewFilter`), each documented below as a
  back-pass heuristic.

## Decisions

### D1 — Conversion is finding-driven, not grep-driven

Each spec's back-pass operates on the closed set of label patterns
listed in `proposal.md`. The agent SHALL NOT attempt to opportunistically
convert other label-based locators in the same spec; those were
already triaged by the parent change as permanent-exempt or as
still-open findings (F7, F13, F14) and are out of scope here.

### D2 — Catalogue resolution rules per finding

#### B1 — Sidebar nav (F1) and actor-menu ops (F5)

Pattern: `getByRole('button', { name: '<icon> <Label>' })` clicking
the drawer to navigate to a page, or clicking an actor menu/dashboard
static op button.

Catalogue: top-level `Sidebar.navItems.<key>.id` for nav,
`ActorMenu.operations.<key>.id` for ops. Each entry carries a
`label` field that matches the rendered text after stripping the
nerd-font icon glyph.

Resolution: read `<catalogue>.label` for each key under
`Sidebar.navItems` / `ActorMenu.operations` in the actor's
`VisualElementIds.ts`; pick the key whose label equals the rendered
text. ActionGroupTest god has 9 disambiguated `accessTablePage`
entries — read `label` to pick the right one (`Galaxies`, `Matters`, …).

Import addition:
```ts
import { ..., Sidebar, ActorMenu } from '../helpers/visualElementIds/VisualElementIds';
```

#### B2 — DataGrid row/header select (F3)

Pattern: `getByLabel('Select row')` for a row checkbox;
`getByRole('checkbox', { name: 'Select all rows' })` for the
header checkbox.

Catalogue:
- Header: `<Table>.selectActions.selectAll.id`.
- Per-row: composed at runtime as
  `` `${<Table>.selectActions.selectRow.idPrefix}${rowIdentifier}` ``
  where `rowIdentifier` is `row.__identifier` (or another stable
  per-row data key).

Resolution: if the spec already exposes the row identifier (most
do, via `prepareTest` returning data), substitute directly. If not,
the spec MAY refactor minimally to capture it before the click. As
a last resort, `page.locator('[data-testid^="..."]')` on the
prefix is acceptable but discouraged.

#### B3 — TabularReferenceField inline actions (F6)

Pattern: `<fieldTestId>.getByRole('button', { name: '<glyph>' })`
where `<glyph>` is one of `'󱪪'` (inline create), `'󰈈'` (view),
`'󰌷'` (open selector), `'󰠷'` (add / clear).

Catalogue: `<Table>.fieldActions.{inlineCreate, openSelector, clearAll}.id`.

Resolution: read the field-action ids directly off the field's
parent Table entry. NOTE: `fieldActions` is emitted on EVERY Table
catalogue node (unconditional-emission policy from
`expose-tabular-reference-field-actions-catalogue`). Conversions
on non-relation-field tables will fail Pass 3 — that's a finding
signal (`missing-dom-testid`), not a conversion bug.

#### B4 — Filter dialog opener (F9) and operator MenuItems (F15)

Patterns:
- `getByRole('button', { name: 'Add new filter' })`.
- `getByRole('option', { name: 'Not equals'|'Less than'|… })`.

Catalogue:
- `<Filter>.addNewFilter` (per-filter leaf, derived from the owning
  table's `<Table>.filters.<col>.addNewFilter`).
- `PlatformTestIds.filterDialog.operators.{equal, notEqual,
  lessThan, lessOrEqual, greaterThan, greaterOrEqual, like,
  isEmpty, isNotEmpty, equals, notEquals}.id` — platform-fixed
  constants exposed as a global namespace.

Resolution: `equal` (numeric/string column) vs `equals`
(boolean/enum column) have different testids. The conversion
SHALL select based on the rendered column type. The hand-off doc
lists the `MatterAssociationRelationTablePage.spec.ts` line numbers
(184, 213, 226, 237, 248, 260) and `GodGalaxiesAccessTablePage.spec.ts`
as the two known sites; cross-check by grep for `getByRole('option',`
in case more surfaced after regeneration.

Import addition:
```ts
import { ..., PlatformTestIds } from '../helpers/visualElementIds/VisualElementIds';
```

#### B5 — MUI DataGrid inline-edit row controls (F11)

Pattern: `<rowLocator>.getByLabel('Save'|'Edit'|'Undo / Cancel')`
inside inline-edit row contexts.

Catalogue: `<Table>.editActions.{save, edit, cancel}.id`. DOM
emission was already in place (custom `TableRowAction` entries,
not MUI built-ins) — the catalogue caught up in Wave 1.

Resolution: substitute by direct lookup. F11 sites are concentrated
in `RelationTest/InlineEditTest.spec.ts` at lines confirmed by the
hand-off (70, 117, 169, 184, 187, 197, 250, 265, 268, 278, +
similar). Re-grep before substituting in case post-archival edits
moved lines.

#### B6 — F10 reversion re-conversion

Pattern: sites in `CrudActionsOnSingleAndManyRelationsTest.spec.ts`
that were reverted from `getByTestId(<Table>.toolbarActions.create.id)`
to `getByRole('button', { name: '<glyph> Create' })` because of the
duplicate `TransferObjectTableCreateButton` render.

Catalogue: same `<Table>.toolbarActions.create.id`.

Resolution: re-substitute. Verify the JNG-6393-commit-upstream-of-F10
(removed `data-testid` from some Stack/Grid wrappers) doesn't affect
the targeted Create buttons — only the toolbar Create matters for F10.

### D3 — Findings handling

If a converted `getByTestId(<id>)` fails Pass 3:

- **`missing-dom-testid`**: catalogue has the id, DOM doesn't emit
  it. Record in §8 of the parent canonization report under a new
  "Wave 1+2 back-pass findings" subsection. Keep the
  `getByTestId(...)` call in place per the parent's contract; the
  failing test acts as an enforcement probe.
- **`duplicate-dom-testid`**: same, with N count noted.
- **Spec-mapping error**: if the wrong catalogue key was chosen
  (e.g. wrong `accessTablePage<N>` for F1, wrong operator for F15),
  revert that specific substitution, re-pick, re-run. Not a finding.

### D4 — Commit cadence

Operator-driven, same as parent change. No auto-commits. The
existing uncommitted `pom.xml` version bump is folded into the
back-pass commit set (it's the precondition for the catalogue paths
to exist; without it, Pass 3 would fail on the absence of the new
exports).

## Out-of-scope (deferred)

- **F7**: legacy finding largely absorbed by H8 in canonization. Any
  residual F7 sites stay as `// F7`-annotated label exemptions.
- **F13**: `partial-rescind`, parked. Requires catalogue-team to
  confirm the in-dialog confirm button gap separately from the
  toolbar opener (the toolbar opener is already catalogued).
- **F14**: `getByTestId().click()` no-op in stacked dialogs. Tracked
  as `judo-ui-react-template` DebouncedTextField onBlur race (JNG-6391
  family). Sites stay label-based with `// F14` annotation. Yield
  ~15 conv if fixed.
- **Permanent-exempt categories**: `mui-menu-option`,
  `content-assertion`, `mui-icon-caret`, `keycloak-login`. ~730 sites
  by design.

## Risks and mitigations

| Risk | Mitigation |
|---|---|
| F3 row-identifier absent in spec | Minimal refactor to capture from `prepareTest` return, OR fallback to `[data-testid^="…"]` prefix locator |
| F6 fail-fast on non-relation Tables | Treat as `missing-dom-testid` finding signal, not a bug |
| F1 wrong numeric-suffix key | Use catalogue `label` lookup (not key name) to disambiguate |
| F15 `equal` vs `equals` confusion | Pick by column type (numeric/string → `equal`; boolean/enum → `equals`) |
| F10 react-template JNG-6393 commit | Verify toolbar Create still has its data-testid before re-substituting; only Stack/Grid wrappers lost theirs |
| Regeneration drift between commit time and back-pass start | If a fresh `./regenerate-project.sh` was run, re-verify the catalogue exports are still present (Wave 1+2 tags are pinned in pom.xml so should be stable) |
| Other Wave 1+2 sites not in hand-off | Once each finding's known sites are converted, re-grep the spec for the same label pattern; if more matches surface, convert them too |
