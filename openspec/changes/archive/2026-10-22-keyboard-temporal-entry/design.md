# Design

## Context

See proposal.md, Why.

- `FormHelper.setValue(page, fieldId, value)` calls `input.fill(value)` on `field::<id>::input`, then waits `DEBOUNCED_INPUT_COMMIT_MS` (1200 ms).
- There are 5 identical model copies plus the `.hbs` in `generator-template`.
- `verify-no-legacy-locators.sh` forbids `getByRole`, `getByLabel`, `getByText` and `getByPlaceholder`.
- Neither config sets `locale` or `timezoneId`.
- All models use `defaultLanguage="en-US"`, so on both engines the display is `MM/dd/yyyy`, plus `HH:mm:ss` for datetime.

Probe (MUI X 8.23 and 9.11, Chromium, `en-US`, UTC). The results were the same on both versions:

| Sequence | Result |
|---|---|
| click on `field::<id>`, `ControlOrMeta+A`, digits, `Tab` | sets the date and the datetime correctly |
| the same sequence on a field that already has a value | overwrites the value |
| `ControlOrMeta+A`, `Backspace` | clears the value |
| click without select-all | lands in the clicked section and corrupts datetime entry |

## Goals / Non-Goals

**Goals:** one helper that works on both engines, and the smallest possible change to call sites.

**Non-Goals:**
- Reviving the legacy placeholder and `fillPrimitiveField` specs.
- DataGrid inline date cells.
- A per-section test id.

## Decisions

1. **The helper takes the display string, not ISO.**
   - Call sites keep their literals, for example `"11/05/2024 12:12:12"`. Their `toHaveValue` assertions keep comparing the same string.
   - The helper strips non-digits and types the rest. Under the pinned `en-US` locale the digit order equals the section order.
   - Rejected alternative: ISO input plus formatting inside the helper. It would duplicate the engines' format logic and change every literal, for no gain under a pinned locale.
2. **Select-all is mandatory.** A plain click puts the caret into whichever section is under the pointer, and the probe shows that corrupts entry. `ControlOrMeta+A` makes the start position independent of where the click lands.
3. **Commit by `Tab`, then the shared debounce wait.** Moving focus away commits the value, and the existing debounce constant covers the engines' commit timer, as in `setValue`.
4. **Pin `locale` and `timezoneId` in `use`.**
   - This is the Playwright-native way.
   - Rejected alternative: environment variables on the runner. They would leak host settings into CI and local runs.
5. **Separate method, not a `setValue` branch.**
   - Text fields keep `fill()`.
   - A spec states that a field is temporal by calling `setTemporalValue`, so the helper does not have to probe the DOM, which would pin MUI internals.

## Risks / Trade-offs

- [Display digit order depends on locale] → The locale is pinned to `en-US`, and the helper documents this with a `ponytail` note. A non-English model needs a locale-aware digit order, to be added when such a model gets specs.
- [The two engines land at different times] → Date specs fail on an engine until its `sectioned-date-fields` change is in. Run the dual-engine suite only on the combined branches (task 3.1).
- [Section DOM differs between v8 and v9] → The helper uses only the root, keyboard select-all and digits, which the probe showed behave the same on both versions.
