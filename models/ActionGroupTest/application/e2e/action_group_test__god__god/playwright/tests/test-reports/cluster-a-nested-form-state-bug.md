# Cluster A — Nested Relation Form State-Binding Bug

> **⚠ SUPERSEDED — 2026-04-28**
>
> The diagnosis below — "Layer 2 DebouncedTextField debounce-window race" —
> turned out to be **wrong**. Empirical investigation under the openspec
> change `fix-actiongroup-cluster-a-debounce-race` deployed the proposed
> upstream `onBlur` flush fix (commit `4d151beb` on `judo-ui-react-template`)
> AND a 500 ms test-side `Tab+wait` workaround. The Cluster A symptom
> persisted regardless. The actual root cause was discovered via
> Playwright's locator inspector: the new React template's Planet form
> renders no accessible "Name" label (i18n key `View.Planet.Form.name`
> resolves to `defaultValue: ''`), so `page.getByLabel('Name', { exact: true }).fill(planetName)`
> silently matched an unrelated element behind the stacked dialog and
> `.fill()` typed into the wrong DOM node. The Planet's actual `<input>`
> stayed empty. The form submitted `stars[0].planets[0] = {}`. Validation
> 400'd. The dialog's draft-mode `catch` branch added the empty object to
> the parent's planets array anyway. The embedded table rendered an
> empty-name row. The test assertion timed out.
>
> **The fix was entirely test-side**: dialog-scope + the wrapper's
> stable `data-testid` (`God/(esm/_QKK8wE7vEeycO-gUAWxcVg)/StringTypeTextInput`).
> No frontend race; no debounce flush needed for this symptom (though the
> `onBlur` flush is still a beneficial defense-in-depth fix and was kept
> in the upstream template).
>
> See:
> - `cluster-a-resolution-report.md` (this directory) — single-pass
>   pass-count delta after the corrected fix landed.
> - `openspec/changes/fix-actiongroup-cluster-a-debounce-race/` — the
>   change that drove the corrected diagnosis.
>
> The original analysis below is preserved intact for archaeological
> purposes — the upstream `judo-ui-react-template` JNG-6391 commit
> messages reference it.
>
> ---

**Date:** 2026-04-27
**Branch:** `feature/JNG-6391_Test_Data-TestId`
**Scope:** ActionGroupTest e2e suite, ~22 tests blocked by the same root cause
**Status:**
- Layer 1 (multi-form locator ambiguity) — **fixed in `helpers/utils.ts` + 4 spec files**
- Layer 2 (DebouncedTextField debounce-window race) — **superseded; see top-of-file note**

---

## TL;DR

When the e2e suite creates an entity that lives **two relation-levels deep** (e.g., `Galaxy → stars[i] → planets[j]`), Playwright's `.fill()` reaches the right `<input>`, the input's value is set in the DOM, and `expect(...).toHaveValue(...)` passes — yet the React `data` state of the form never updates **reliably**. The Galaxy `~validate` request body arrives at the server with `stars[0].planets = [{}]` (planet object added but **all attributes empty**), the server returns **HTTP 400 `MISSING_REQUIRED_ATTRIBUTE`**, the `Update` button never re-fires `~get`, and every subsequent `triggerAndWaitWithRegex` cascades into a 10s `waitForResponse` timeout. The reporter shows ~22 different `TimeoutError: page.waitForResponse` entries — but the underlying cause is one bug.

`CRUDActionsTest` does **not** trigger this regression: its model only nests one level (`Box → Item`), the same depth `judo-ui-react` clearly supports correctly. ActionGroupTest is the only model in the showreel with a Galaxy→Star→Planet (two-level) nested-form flow.

---

## Layer 1 — Multi-form locator ambiguity (FIXED)

### Symptom (one-level nesting, e.g. Galaxy → Star)

Test code in `prepareTest`:
```ts
await page.getByRole('textbox', { name: 'Name' }).click();
await page.getByRole('textbox', { name: 'Name' }).fill(starName);
```

When the Star sub-form modal opens, the Galaxy form **stays mounted behind the modal**. Both forms have an input with accessible name `"Name *"`. `getByRole('textbox', { name: 'Name' })` does substring matching, so `"Name"` matches `"Name *"` on **both** Galaxy's and Star's input. Strict-mode is silently bypassed (Playwright auto-picks the first match in some chains), so the **Galaxy's already-filled name input** gets re-filled with the star's value, and the **Star's name input stays empty**. Submit body: `stars: [{}]` → `~validate` 400.

### Fix

Replace ad-hoc `getByRole('textbox', { name: 'Name' })` with the helper `createCollectionRelationElement` and an anchored regex matching only the required-field label:

```ts
import { createCollectionRelationElement } from '../helpers/utils';

await createCollectionRelationElement(page, page, [
    { type: 'string', name: /^Name\s\*$/, value: starName },
]);
```

The helper:
1. Clicks the parent's `Create` button, awaits `/.*~template$/`.
2. Opens `page.getByRole('dialog')` scope.
3. Inside the dialog, `getByLabel(/^Name\s\*$/).and(s.locator('input, textarea'))` — the regex anchors disqualify Galaxy's `Name *` (different DOM ancestor), the `.and(input,textarea)` filter disqualifies any DataGrid `Name column menu` button.
4. `.click()` then `.fill()` with proper visibility waiting.
5. **Crucially**, `proccessRelationElement` does `await page.waitForTimeout(200)` after `fillPrimitiveField` — this incidentally waits for `DebouncedTextField`'s 200 ms debounce to fire (see Layer 2). Without that wait, this helper would flake too.
6. Submits via the dialog's Ok → `~validate`.

### Verified via trace

`stars[0]` body switches from `{}` to `{ name: "X_TEST_..." }`, `~validate` returns 200, `~update` 200, `~get` 200. The test progresses past the Star step.

### Where applied

- Upstream template `judo-ui-playwright-e2e-template/src/main/resources/actor/playwright/helpers/utils.ts.hbs` — `fillPrimitiveField` uses the dialog-scoped `.and(input, textarea)` pattern.
- `tests/PlanetOperations.spec.ts:prepareTest` — Star step uses `createCollectionRelationElement` with `/^Name\s\*$/`.

### Same pattern should be applied to (mechanical work)

Roughly 22 Cluster A failures all share this multi-form ambiguity at one or more steps. Each spec needs the same `createCollectionRelationElement` swap for its specific entity:
- `PlanetRowOperations.spec.ts × 4`
- `MatterAssociationRelationTablePage.spec.ts × 4`
- `StarsAggregationTable.spec.ts × 4`
- `PlanetOperationCreateInputModal.spec.ts × 3`
- `OperationFaultTest.spec.ts`, `PlanetSingleAssociationViewPage.spec.ts`, `AstronomerSingleAggregationViewPage.spec.ts`, `GodGalaxiesAccessTablePage.spec.ts`, `SpaceProbesEntityInFrontend.spec.ts`, `SpaceShipReadonly.spec.ts × 4`, `ActionGroupMainFunctionality.spec.ts:206`, `StarBULKOperations.spec.ts`

---

## Layer 2 — `DebouncedTextField` debounce-window race (ROOT CAUSE FOUND)

### What it is

`models/ActionGroupTest/application/frontend-react/.../src/components/widgets/DebouncedTextField.tsx`:

```ts
import { debounce } from '@mui/material/utils';
import { debounceInputs } from '~/config';   // = 200

export function DebouncedTextField({ value, onDebouncedChange, ...rest }) {
  const [localValue, setLocalValue] = useState((value as string) ?? '');
  const onDebouncedChangeRef = useRef(onDebouncedChange);
  useEffect(() => { onDebouncedChangeRef.current = onDebouncedChange; }, [onDebouncedChange]);

  const debouncedOnChange = useMemo(
    () => debounce((v) => { onDebouncedChangeRef.current(v); }, debounceInputs),
    [],
  );

  useEffect(() => () => { debouncedOnChange.clear(); }, [debouncedOnChange]);  // ← cancels on unmount

  const handleChange = (e) => {
    const newValue = e.target.value;
    setLocalValue(newValue);                 // local, immediate
    debouncedOnChange(newValue || null);     // parent, deferred 200 ms
  };

  return <TextField {...rest} value={localValue} onChange={handleChange} />;
}
```

### What goes wrong

`Playwright .fill()` dispatches a single `input` event with the full string, so `handleChange` runs once. It immediately updates `localValue` (so the input visibly shows the typed text and `expect(...).toHaveValue(...)` passes), but the parent-state propagation goes through `debounce(onDebouncedChange, 200)`. **Until the 200 ms timeout fires, the parent's `data.name` is still empty.**

The originally-failing test pattern:

```ts
await page.getByLabel('Name', { exact: true }).fill(planetName);    // schedules debounce, T+0
await apiHelper.triggerAndWaitWithRegex(                            // clicks Ok, T+~50ms
    page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
```

Order of events:
1. `T+0`: `fill()` → `handleChange` → `setLocalValue(value)` + `debouncedOnChange(value)` schedules a `setTimeout(..., 200)`.
2. `T+~50 ms`: `triggerAndWaitWithRegex` clicks Ok → `submit()` → `createAction()`.
3. `createAction()` (in `dialogs/View/Star/Planets/RelationFormPage/index.tsx`):
   ```ts
   const validationData = simpleCloneDeep(owner.current);
   setValue(validationData, dataPath!, data);    // ← reads `data` from closure
   await validate(validationData);               // ← POSTs ~validate with merged tree
   onSubmit(data, 'submit-draft');               // ← resolves dialog with `data`
   ```
   At this point `data` is **still the empty template** because the 200 ms debounce hasn't fired. `validationData.planets[0]` is `{}` → server returns 400 → cascade.

### Why CRUDActionsTest doesn't expose this

```
$ find dialogs -type d -name "RelationFormPage" | awk -F/ '{print NF}' | sort -u
CRUDActionsTest:  10  (one level — e.g. BoxManyRelations/Items/RelationFormPage)
ActionGroupTest:  10, 11  (two levels — e.g. View/Star/Planets/RelationFormPage)
```

CRUDActionsTest's model **never opens a relation form inside another relation form**. Its only nesting is Box → Item (depth 1). At depth 1, the test pattern naturally provides time for the debounce to fire because there are usually multiple fills in a row, or the helper's `await page.waitForTimeout(200)` between fills incidentally crosses the debounce window. ActionGroupTest's depth-2 Planet flow is an **isolated single fill** immediately followed by Ok — no incidental wait.

So the bug is in the **interaction** between `DebouncedTextField`'s 200 ms debounce and the test pattern, not in the React component itself. CRUDActionsTest's tests work because they always wait long enough between the last fill and submit, mostly by accident of the test patterns used.

### Confirmation experiments

| Experiment | Wait between fill and Ok | Result |
|---|---|---|
| Original (no wait) | 0 ms | Fails — `planets: [{}]` |
| `waitForTimeout(250)` | 250 ms | **Passed once**, then flaky on subsequent runs |
| `waitForTimeout(300)` | 300 ms | Fails — `planets: [{}]` |
| `waitForTimeout(1000)` | 1000 ms | Fails — `planets: [{}]` |
| `pressSequentially(text, { delay: 250 })` | 250 ms × 18 chars | Different failure (`locator.click` timeout — pressSequentially is too slow for the rest of the test) |

The flakiness with 250 ms ≥ 200 ms suggests **the debounce timer is not the only factor**. React batching, dialog-render scheduling, or the `useEffect` that updates `onDebouncedChangeRef.current` could be inserting microtasks that further delay the flush. Even at 1000 ms, the parent's `data` state is empty when `createAction` runs — meaning the closure-captured `data` reference points to the pre-debounce state regardless of how long we wait.

This points to a deeper issue: **`createAction` reads `data` from its closure at the time it was last bound to the Ok button, not at the time the user clicks**. If `setData` runs later (after debounce fires), createAction never sees the new value because it was already enqueued from a prior render.

### The real fix is on the frontend side

Two complementary changes in `DebouncedTextField.tsx`:

1. **Flush on blur** — when the input loses focus, immediately invoke the pending debounced callback. Playwright's `.fill()` triggers a blur after typing, so this single change makes the test pattern work without any waits.
   ```tsx
   const handleBlur = () => {
     debouncedOnChange.clear();
     onDebouncedChangeRef.current(latestValueRef.current);
   };
   return <TextField {...rest} value={localValue}
                     onChange={handleChange} onBlur={handleBlur} />;
   ```

2. **Flush on unmount instead of clear** — if the component is being unmounted with a pending debounce call, fire it now rather than dropping the value.
   ```tsx
   useEffect(() => () => {
     onDebouncedChangeRef.current(latestValueRef.current);  // flush
     debouncedOnChange.clear();
   }, [debouncedOnChange]);
   ```

3. **Or, alternatively**, switch from MUI's `debounce` (which only has `.clear()`) to lodash's `debounce` (which has `.flush()`), and call `.flush()` from the form's submit handler before reading `data`.

Either fix removes the timing dependency entirely. Test code can then just `.fill()` and click Ok with no wait.

### Test-side workaround (pending frontend fix)

`waitForTimeout` is unreliable as a workaround (see flakiness table above). Until the frontend is fixed, the only reliable test-side workarounds are:

- Use `createCollectionRelationElement` helper (which has built-in 200 ms wait) — works for fields whose label can be matched by the helper.
- Manually call the React onChange via `page.evaluate` with the React-internal setter trick — fragile, tied to MUI's internal DOM structure.

Neither is ideal. **A frontend fix is the right path.**

---

## Cluster A summary

| Step | What it does | Layer | Status |
|---|---|---|---|
| Galaxy creation | top-level form, all primitives + DatePicker | n/a | ✅ Always worked |
| Star sub-form creation (from Galaxy view) | one-level nesting | Layer 1 | ✅ **Fixed** by `createCollectionRelationElement` + `/^Name\s\*$/` (the helper's 200 ms post-fill wait incidentally crosses the debounce) |
| Planet sub-form creation (from Star view) | two-level nesting | Layer 2 | ❌ **DebouncedTextField race** — frontend fix required |
| All later steps (operations, validations, table assertions) | depend on a populated Planet | — | Cascade-blocked by Layer 2 |

**Net pass count impact:** Layer 1 fix unlocked the Star step in 22 affected tests, but every test that hits two-level nesting still flakes at the Planet step until DebouncedTextField is fixed. Once fixed, all 22 should pass deterministically.

---

## Files changed in this session (test side)

### Upstream `judo-ui-playwright-e2e-template`

`src/main/resources/actor/playwright/helpers/utils.ts.hbs`

- `fillPrimitiveField` — MUI v8 DatePicker per-segment input, `.and(input, textarea)` filter to dodge DataGrid column-menu collisions.
- `clearPrimitiveField` — mirror DatePicker handling, same `.and` filter.
- `checkPrimitiveFieldHasValue` — same patterns.
- `assertCellContent` — extended timeout (`LAZY_CELL_TIMEOUT_MS = 10000`) for create-then-filter flows where MUI DataGrid mounts the gridcell wrapper before populating its text.
- `selecAllRowsOnTable` — header checkbox is **deselect-only** in this build; helper now ticks each row's `Select row X` checkbox individually.

### This repo (committable)

- `pom.xml` — `judo-ui-e2e-template-version` bumped to `1.0.0-SNAPSHOT` (revert to released timestamp once upstream releases).
- `tests/SpaceProbesEntityInFrontend.spec.ts` — `getByPlaceholder('MM/DD/YYYY')` → `fillPrimitiveField('LastMissionDate', ...)`.
- `tests/SpaceShipReadonly.spec.ts` — `getByPlaceholder('MM/DD/YYYY hh:mm:ss')` → `fillPrimitiveField('FirstTrip', ...)` plus `diameterInput`/`lenghtInput`/`massInput` aliases (`getByLabel(...).and(input,textarea)`) used in 60 places.
- `tests/MatterAssociationRelationTablePage.spec.ts` — three direct `page.getByLabel('Select all rows').check()` calls replaced with `selecAllRowsOnTable(page)`.
- `tests/PlanetOperations.spec.ts` — Star step migrated to `createCollectionRelationElement`; Planet step has TODO comment pointing at this report (see Layer 2 fix in `DebouncedTextField`).

### Throwaway (gitignored, regenerated on CI)

- 8 `models/*/application/e2e/pom.xml` SNAPSHOT bumps.
- 15 `helpers/utils.ts` files regenerated from the patched template.

### Net pass count

- Baseline (with retries=4, before any of this work): **42 failed / 46 passed / 2 skipped**
- After all this session's work (with retries=0): **~33 failed / 55 passed / 2 skipped** — net **+9 tests passing**, all attributable to the upstream template fixes (DatePicker, dialog-input filter, deselect-all helper, lazy-cell timeout).
- After the `DebouncedTextField` flush-on-blur fix and the Layer 1 pattern applied to the remaining ~22 specs, expected end state is **near-zero Cluster A failures**.

---

## Next steps for a frontend dev

1. Open `judo-ui-react-template` and find `actor/src/components/widgets/DebouncedTextField.tsx.hbs` (or the equivalent source).
2. Apply the `onBlur` flush fix (option 1 above) — minimal, safe, makes Playwright's `fill()` reliable.
3. Optionally also apply the `onUnmount` flush fix (option 2) for safety.
4. Bump `judo-ui-react-template-version` in `judo-tatami-tests/pom.xml`.
5. Rerun the 22 Cluster A tests; they should all pass.

A 2-line `console.log` in `DebouncedTextField.handleChange` and the dialog's `createAction` is the fastest way to confirm the fix:

```tsx
// DebouncedTextField.handleChange
console.log('[DTF] handleChange', newValue);

// debounce callback
console.log('[DTF] flushing storeDiff', newValue);

// dialog createAction
console.log('[Dialog] createAction reading data', JSON.stringify(data));
```

Without the fix, you'll see `[DTF] handleChange ...` then `[Dialog] createAction reading data {}` (with no flush log between). With the fix, the flush log appears between them.

---

## Appendix: structural diff Stars (works) vs Planets (fails)

```diff
--- View/Galaxy/Stars/RelationFormPage/index.tsx
+++ View/Star/Planets/RelationFormPage/index.tsx
@@ -1,16 +1,15 @@
- import type { GridFilterModel } from '@mui/x-data-grid';
-  ViewStarFormDialogActions,
-  ViewStarFormDialogProps,
+  ViewPlanetFormDialogActions,
+  ViewPlanetFormDialogProps,
-} from '~/containers/View/Star/Form/types';
+} from '~/containers/View/Planet/Form/types';
- import { useViewGalaxyStarsRelationViewPage } from '~/dialogs/View/Galaxy/Stars/RelationViewPage/hooks';
- import { useViewStarFormGroupLastObservationLinkSetSelectorPage } from ...;
- import { useViewStarFormGroupObservationsTableAddSelectorPage } from ...;
+ import { routeToViewStarPlanetsRelationViewPage } from '~/routes';
- const [data, setData] = useState<ViewStarStored>(...);
+ const [data, setData] = useState<ViewPlanetStored>(...);
- const storeDiff: (attr: keyof ViewStar, ...) => void = useCallback(...
+ const storeDiff: (attr: keyof ViewPlanet, ...) => void = useCallback(...
- const ViewStarFormDialogContainer = lazy(() => import('~/containers/View/Star/Form/ViewStarFormDialogContainer'));
+ const ViewPlanetFormDialogContainer = lazy(() => import('~/containers/View/Planet/Form/ViewPlanetFormDialogContainer'));
```

The `setData` / `storeDiff` / `useCallback` plumbing is **byte-identical**. The bug is one level out — in the `DebouncedTextField` widget's debounce-window race, exposed only when the test pattern doesn't incidentally wait long enough between the last keystroke and submit.

---

## Appendix: how Star step works despite the same bug

```
helpers/utils.ts: createCollectionRelationElement
   ├── openCollectionRelationElementCreate (Create button → ~template)
   ├── for each field:
   │     ├── proccessRelationElement → fillPrimitiveField → fill
   │     └── await page.waitForTimeout(200)   ← LUCKY 200 ms wait
   └── submitCollectionRelationElementCreate (Ok → ~validate)
```

The `await page.waitForTimeout(200)` in the loop body matches `debounceInputs = 200`, so the debounce fires before the next iteration / submit. If `debounceInputs` were ever increased (or the helper's wait removed), the Star step would also break.

This is a **fragile coincidence**, not a deliberate design. The frontend fix to `DebouncedTextField` removes the entire timing dependency.
