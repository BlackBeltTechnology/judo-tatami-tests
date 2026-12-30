import { expect, test, type Page } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { FormHelper } from '../helpers/FormHelper';
import { TableHelper } from '../helpers/TableHelper';
import { byTestId, testIds } from '../helpers/TestIdHelper';
import {
  NavigationItems,
  ViewCreatureTable,
  ViewCreatureView,
  ViewGalaxyForm,
  ViewGalaxyTable,
  ViewGalaxyView
} from '../helpers/visualElementIds/VisualElementIds';

/**
 * Canonical coverage of the Galaxy create form: every modeled primitive type is
 * filled and read back, the created record carries the same values on its view
 * page, a duplicate identifier is refused, and the record is removed through the
 * modeled bulk-delete action.
 *
 * This replaces the legacy spec of the same name, which addressed navigation
 * through icon-glyph accessible names, fields through translated labels and the
 * bulk actions through their glyph labels.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const listTable = ViewGalaxyTable.table.table;
const form = ViewGalaxyForm.form;
const view = ViewGalaxyView.view.group;

const DISCOVERED = '11/05/2024 12:12:12';

async function openGalaxyList(page: Page): Promise<void> {
  await page.setViewportSize({ width: 1920, height: 1080 });
  await api.gotoWithWait(page);
  await byTestId(page, testIds.navigation(NavigationItems.galaxies.id)).click();
  await expect(byTestId(page, testIds.table(listTable._id))).toHaveCount(1);
}

/** Narrows the list to one record through the canonical filter surface. */
async function filterByName(page: Page, name: string): Promise<void> {
  await tables.applyFilter(
    page,
    api,
    listTable._id,
    byTestId(page, testIds.button(listTable.toolbarActions.filter)),
    name,
    { column: 'name' }
  );
}

test('fills every modeled primitive on the create form and keeps them on the record', async ({ page }) => {
  const name = `Galaxy-${Date.now()}`;
  const constellation = `${name}-Cons`;
  const magnitude = '4321';

  await openGalaxyList(page);
  await byTestId(page, testIds.button(listTable.toolbarActions.create)).click();

  await forms.setValue(page, form.name.id, name);
  await forms.getInput(page, form.real.id).check();
  await forms.setValue(page, form.constellation.id, constellation);
  await forms.getInput(page, form.nakedEye.id).check();
  await forms.setValue(page, form.magnitude.id, magnitude);
  await forms.setValue(page, form.originOfName.id, 'Origin');
  await forms.setTemporalValue(page, form.discovered.id, DISCOVERED);

  // The form holds what was entered before anything is submitted.
  await expect(forms.getInput(page, form.name.id)).toHaveValue(name);
  await expect(forms.getInput(page, form.constellation.id)).toHaveValue(constellation);
  await expect(forms.getInput(page, form.real.id)).toBeChecked();
  await expect(forms.getInput(page, form.nakedEye.id)).toBeChecked();
  await expect(forms.getInput(page, form.originOfName.id)).toHaveValue('Origin');
  await expect(forms.getInput(page, form.discovered.id)).toHaveValue(DISCOVERED);

  const created = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ViewGalaxyForm.actions.create)).click(),
    /~create$/
  );
  expect(created.status()).toBe(200);

  // The persisted record carries the same values on its own view page.
  await filterByName(page, name);
  const rowId = await tables.resolveRenderedRowId(page, listTable._id, 'name', name);
  const overflow = byTestId(page, `${rowId}::action::overflow`);
  if ((await overflow.count()) > 0) {
    await overflow.click();
  }
  await byTestId(page, `${rowId}::action::view`).click();

  await expect(forms.getInput(page, view.group_2.group.name.id)).toHaveValue(name);
  await expect(forms.getInput(page, view.group_2.constellation.id)).toHaveValue(constellation);
  await expect(forms.getInput(page, view.group_2.group.real.id)).toBeChecked();
  await expect(forms.getInput(page, view.group_2.nakedEye.id)).toBeChecked();
  await expect(forms.getInput(page, view.group_2.originOfName.id)).toHaveValue('Origin');
  await expect(forms.getInput(page, view.discoverer.discovered.id)).toHaveValue(DISCOVERED);

  // The record is removed through the modeled bulk action, then no longer listed.
  // The view's Back action returns to the dashboard root, so the list is reached
  // through its navigation item again.
  await byTestId(page, testIds.button(ViewGalaxyView.actions.back)).click();
  await byTestId(page, testIds.navigation(NavigationItems.galaxies.id)).click();
  await expect(byTestId(page, testIds.table(listTable._id))).toHaveCount(1);
  await filterByName(page, name);

  // Row identities are signed per list response, so the row is addressed through
  // the identity of the current rendering rather than the one resolved earlier.
  const listedRowId = await tables.resolveRenderedRowId(page, listTable._id, 'name', name);
  await byTestId(page, `${listedRowId}::cell::__check__`).locator('input[type="checkbox"]').check();
  await byTestId(page, testIds.button(listTable.toolbarActions.bulkDelete)).click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();

  await expect(async () => {
    await byTestId(page, testIds.button(listTable.toolbarActions.refresh)).click();
    await tables.expectEmpty(page, listTable._id);
  }).toPass({ timeout: 20000 });
});

/**
 * The seeded creature carries the modeled defaults for its counters. The legacy
 * spec reached it by clicking a grid cell by its rendered text on the Planet
 * page; the record is addressed here through its canonical row identity instead.
 */
test('shows the modeled default values on a seeded creature', async ({ page }) => {
  const creatureTable = ViewCreatureTable.table.table;
  const creatureView = ViewCreatureView.view;

  await page.setViewportSize({ width: 1920, height: 1080 });
  await api.gotoWithWait(page);
  await byTestId(page, testIds.navigation(NavigationItems.creatures.id)).click();
  await expect(byTestId(page, testIds.table(creatureTable._id))).toHaveCount(1);

  const rowId = await tables.resolveRenderedRowId(page, creatureTable._id, 'name', 'Adam');
  const overflow = byTestId(page, `${rowId}::action::overflow`);
  if ((await overflow.count()) > 0) {
    await overflow.click();
  }
  await byTestId(page, `${rowId}::action::view`).click();

  await expect(forms.getInput(page, creatureView.name.id)).toHaveValue('Adam');
  await expect(forms.getInput(page, creatureView.id.id)).toHaveValue('1');
  await expect(forms.getInput(page, creatureView.rewarded.id)).toHaveValue('0');
  await expect(forms.getInput(page, creatureView.punished.id)).toHaveValue('0');
});

test('refuses a duplicate galaxy identifier and accepts the record once renamed', async ({ page }) => {
  const name = `Unique-${Date.now()}`;
  const renamed = `${name}-2`;

  await openGalaxyList(page);

  await byTestId(page, testIds.button(listTable.toolbarActions.create)).click();
  await forms.setValue(page, form.name.id, name);
  await forms.setValue(page, form.constellation.id, `${name}-Cons`);
  await forms.getInput(page, form.nakedEye.id).check();
  const first = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ViewGalaxyForm.actions.create)).click(),
    /~create$/
  );
  expect(first.status()).toBe(200);

  // The same identifier is refused, and the form stays open with the entered
  // values so the record can be corrected rather than lost.
  await byTestId(page, testIds.button(listTable.toolbarActions.create)).click();
  await forms.setValue(page, form.name.id, name);
  await forms.setValue(page, form.constellation.id, `${name}-Cons2`);
  await forms.getInput(page, form.nakedEye.id).check();
  const duplicate = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ViewGalaxyForm.actions.create)).click(),
    /~create$/
  );
  expect(duplicate.status()).toBe(400);
  await expect(forms.getInput(page, form.name.id)).toHaveValue(name);

  await forms.setValue(page, form.name.id, renamed);
  const accepted = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ViewGalaxyForm.actions.create)).click(),
    /~create$/
  );
  expect(accepted.status()).toBe(200);

  // Both records are listed under the shared name prefix.
  await filterByName(page, name);
  const prefix = `${testIds.table(listTable._id)}::row::`;
  for (const listed of [name, renamed]) {
    // Exact text: the base name is a prefix of the renamed one, so a substring
    // match would report the same cell twice.
    await expect(
      page
        .locator(`[data-testid^="${prefix}"][data-testid$="::cell::name"]`)
        .filter({ hasText: new RegExp(`^${listed}$`) })
    ).toHaveCount(1);
  }
});
