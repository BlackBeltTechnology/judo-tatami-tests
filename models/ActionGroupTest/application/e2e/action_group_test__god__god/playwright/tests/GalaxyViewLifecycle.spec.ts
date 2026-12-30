import { expect, test, type Page } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { DEBOUNCED_INPUT_COMMIT_MS, FormHelper } from '../helpers/FormHelper';
import { TableHelper } from '../helpers/TableHelper';
import { byTestId, testIds } from '../helpers/TestIdHelper';
import {
  NavigationItems,
  ViewGalaxyForm,
  ViewGalaxyTable,
  ViewGalaxyView
} from '../helpers/visualElementIds/VisualElementIds';

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();
const table = ViewGalaxyTable.table.table;
const createForm = ViewGalaxyForm.form;
const view = ViewGalaxyView.view.group.group_2;

async function openList(page: Page): Promise<void> {
  await page.setViewportSize({ width: 1920, height: 1080 });
  await api.gotoWithWait(page);
  await byTestId(page, testIds.navigation(NavigationItems.galaxies.id)).click();
  await expect(byTestId(page, testIds.table(table._id))).toHaveCount(1);
}

async function createGalaxy(page: Page, name: string): Promise<void> {
  await byTestId(page, testIds.button(table.toolbarActions.create)).click();
  await forms.setValue(page, createForm.name.id, name);
  await forms.setValue(page, createForm.constellation.id, 'Aries');
  const response = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ViewGalaxyForm.actions.create)).click(),
    /~create$/
  );
  expect(response.status()).toBe(200);
}

async function filterByName(page: Page, name: string): Promise<void> {
  const panel = testIds.filterPanel(table._id);
  await byTestId(page, testIds.button(table.toolbarActions.filter)).click();
  await byTestId(page, `${panel}::add`).click();
  await byTestId(page, testIds.filterColumn(table._id, 'name')).click();
  await byTestId(page, testIds.filterValue(table._id)).fill(name);
  await page.waitForTimeout(DEBOUNCED_INPUT_COMMIT_MS);
  await api.captureLastResponse(page, () => byTestId(page, `${panel}::confirm`).click(), /~list$/);
}

async function openGalaxy(page: Page, name: string): Promise<void> {
  const rowId = await tables.resolveRenderedRowId(page, table._id, 'name', name);
  const overflow = byTestId(page, `${rowId}::action::overflow`);
  if (await overflow.count()) {
    await overflow.click();
  }
  await byTestId(page, `${rowId}::action::view`).click();
  await expect(forms.getInput(page, view.group.name.id)).toHaveValue(name);
}

async function deleteOpenedGalaxy(page: Page): Promise<void> {
  await byTestId(page, testIds.button(ViewGalaxyView.actions.delete)).click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();
}

test('updates primitive values on the saved Galaxy view', async ({ page }) => {
  test.setTimeout(120_000);
  const name = `View-${Date.now()}`;
  const updatedName = `${name}-updated`;
  await openList(page);
  await createGalaxy(page, name);
  await filterByName(page, name);
  await openGalaxy(page, name);

  await forms.setValue(page, view.group.name.id, updatedName);
  await forms.setValue(page, view.constellation.id, 'Orion');
  const originInput = byTestId(page, testIds.field(view.originOfName.id)).locator(
    'input:not([readonly]), textarea:not([readonly])'
  );
  await originInput.fill('Canonical update');
  await page.waitForTimeout(DEBOUNCED_INPUT_COMMIT_MS);
  const response = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ViewGalaxyView.actions.update)).click(),
    /~update$/
  );
  expect(response.status()).toBe(200);
  await expect(forms.getInput(page, view.group.name.id)).toHaveValue(updatedName);
  await expect(forms.getInput(page, view.constellation.id)).toHaveValue('Orion');
  await expect(originInput).toHaveValue('Canonical update');

  await deleteOpenedGalaxy(page);
});

test('rejects an update when required Galaxy values are empty', async ({ page }) => {
  test.setTimeout(120_000);
  const name = `Required-${Date.now()}`;
  await openList(page);
  await createGalaxy(page, name);
  await filterByName(page, name);
  await openGalaxy(page, name);

  await forms.setValue(page, view.group.name.id, '');
  await forms.setValue(page, view.constellation.id, '');
  const response = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ViewGalaxyView.actions.update)).click(),
    /~update$/
  );
  expect(response.status()).toBe(400);
  await expect(byTestId(page, testIds.button(ViewGalaxyView.actions.update))).toHaveCount(1);

  // Runtime leaves the failed form, while React keeps it open. Reopen the
  // unchanged persisted record before cleanup instead of branching by engine.
  await openList(page);
  await filterByName(page, name);
  await openGalaxy(page, name);
  await deleteOpenedGalaxy(page);
});
