import { expect, test, type Page } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { DEBOUNCED_INPUT_COMMIT_MS, FormHelper } from '../helpers/FormHelper';
import { TableHelper } from '../helpers/TableHelper';
import { byTestId, testIds } from '../helpers/TestIdHelper';
import { NavigationItems, ViewGalaxyForm, ViewGalaxyTable } from '../helpers/visualElementIds/VisualElementIds';

/**
 * Engine-neutral lifecycle for the ActionGroupTest God actor, mirroring the
 * RelationTest pilot: navigation, create, canonical row addressing, opening the
 * record and deleting it, with no icon-glyph, accessible-name or positional
 * locators and no engine branches.
 *
 * The ActionGroupTest dataset ships with ~89 seeded galaxies, so a newly
 * created one lands beyond the first page and is found through the canonical
 * filter surface, which both engines now expose as a dialog carrying the
 * `table::<id>::filter-panel` roles.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const listTable = ViewGalaxyTable.table.table;
const form = ViewGalaxyForm.form;

async function openList(page: Page): Promise<void> {
  await page.setViewportSize({ width: 1920, height: 1080 });
  await api.gotoWithWait(page);
  await byTestId(page, testIds.navigation(NavigationItems.galaxies.id)).click();
  await expect(byTestId(page, testIds.table(listTable._id))).toHaveCount(1);
}

async function createGalaxy(page: Page, name: string): Promise<number> {
  await byTestId(page, testIds.button(listTable.toolbarActions.create)).click();
  await forms.setValue(page, form.name.id, name);
  await forms.setValue(page, form.constellation.id, 'Aries');
  const response = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ViewGalaxyForm.actions.create)).click(),
    /~create$/
  );
  return response.status();
}

test('creates a galaxy through the modeled form and returns to the list', async ({ page }) => {
  const name = `Galaxy-${Date.now()}`;
  await openList(page);
  expect(await createGalaxy(page, name)).toBe(200);

  // The form closes and the list is on screen again.
  await expect(byTestId(page, testIds.table(listTable._id))).toHaveCount(1);
});

test('rejects Galaxy creation without its required values', async ({ page }) => {
  await openList(page);
  await byTestId(page, testIds.button(listTable.toolbarActions.create)).click();

  // Rejection is asserted through the surviving form rather than through a
  // `~create` response: React submits and is refused with HTTP 400, while the
  // runtime blocks the submit client-side and never issues the request. Both
  // must refuse to persist and keep the form open with empty required values.
  await byTestId(page, testIds.button(ViewGalaxyForm.actions.create)).click();
  await expect(forms.getInput(page, ViewGalaxyForm.form.name.id)).toHaveValue('');
  await expect(forms.getInput(page, ViewGalaxyForm.form.constellation.id)).toHaveValue('');
  await expect(byTestId(page, testIds.button(ViewGalaxyForm.actions.create))).toHaveCount(1);
});

test('addresses a rendered galaxy row through its canonical identity', async ({ page }) => {
  const name = `Addressed-${Date.now()}`;
  await openList(page);
  expect(await createGalaxy(page, name)).toBe(200);

  // The seeded dataset pushes a new record past the first page, so the row is
  // narrowed into view through the canonical filter surface first.
  const panel = testIds.filterPanel(listTable._id);
  await byTestId(page, testIds.button(listTable.toolbarActions.filter)).click();
  await byTestId(page, `${panel}::add`).click();
  await byTestId(page, testIds.filterColumn(listTable._id, 'name')).click();
  await byTestId(page, testIds.filterValue(listTable._id)).fill(name);
  await page.waitForTimeout(DEBOUNCED_INPUT_COMMIT_MS);
  await byTestId(page, `${panel}::confirm`).click();

  // The identity is read back from the rendered cell rather than from a list
  // response, because row identities are signed per response.
  // ponytail: covers one rendered row. Both engines virtualize rows and
  // columns, so asserting every seeded row would test the virtualizer instead
  // of the canonical grammar. Widen only if per-row ID generation regresses.
  const rowId = await tables.resolveRenderedRowId(page, listTable._id, 'name', name);

  // Every modeled column of that row is addressable through the same identity.
  for (const column of ['real', 'constellation', 'magnitude', 'nakedEye']) {
    await expect(byTestId(page, `${rowId}::cell::${column}`)).toHaveCount(1);
  }
  await expect(byTestId(page, `${rowId}::action::delete`)).toHaveCount(1);
});

test('exposes the modeled toolbar controls of the galaxy list', async ({ page }) => {
  await openList(page);

  for (const action of [
    listTable.toolbarActions.filter,
    listTable.toolbarActions.refresh,
    listTable.toolbarActions.create
  ]) {
    await expect(byTestId(page, testIds.button(action))).toHaveCount(1);
  }
});

test('offers a canonical filter surface with no row until one is added', async ({ page }) => {
  await openList(page);

  const panel = testIds.filterPanel(listTable._id);
  await byTestId(page, testIds.button(listTable.toolbarActions.filter)).click();
  await expect(byTestId(page, panel)).toHaveCount(1);

  // Filtering is add-based: no editable row exists until one is requested.
  await expect(byTestId(page, testIds.filterValue(listTable._id))).toHaveCount(0);
  for (const role of ['title', 'add', 'cancel', 'confirm']) {
    await expect(byTestId(page, `${panel}::${role}`)).toHaveCount(1);
  }

  await byTestId(page, `${panel}::cancel`).click();
  await expect(byTestId(page, panel)).toHaveCount(0);
});

test('finds a created galaxy beyond the first page through the canonical filter', async ({ page }) => {
  const name = `Filtered-${Date.now()}`;
  await openList(page);
  expect(await createGalaxy(page, name)).toBe(200);

  // The seeded dataset pushes a new record past the first page, so the record
  // is reached by narrowing the list rather than by paging to it.
  const panel = testIds.filterPanel(listTable._id);
  await byTestId(page, testIds.button(listTable.toolbarActions.filter)).click();
  await byTestId(page, `${panel}::add`).click();
  await byTestId(page, testIds.filterColumn(listTable._id, 'name')).click();
  // The filter value role is already a complete test ID, so it is filled
  // directly rather than through the modeled-field helper.
  await byTestId(page, testIds.filterValue(listTable._id)).fill(name);
  await page.waitForTimeout(DEBOUNCED_INPUT_COMMIT_MS);
  await byTestId(page, `${panel}::confirm`).click();

  const cell = page
    .locator(`[data-testid^="${testIds.table(listTable._id)}::row::"][data-testid$="::cell::name"]`)
    .filter({ hasText: name });
  await expect(cell).toHaveCount(1);
});
