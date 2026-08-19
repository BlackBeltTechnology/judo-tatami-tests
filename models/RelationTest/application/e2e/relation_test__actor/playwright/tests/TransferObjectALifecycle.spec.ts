import { expect, test, type Page, type Response } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { FormHelper } from '../helpers/FormHelper';
import { TableHelper } from '../helpers/TableHelper';
import { byTestId, testIds } from '../helpers/TestIdHelper';
import {
  NavigationItems,
  TransferObjectATransferObject_Form,
  TransferObjectATransferObject_Table,
  TransferObjectATransferObject_View
} from '../helpers/visualElementIds/VisualElementIds';

/**
 * One engine-neutral RelationTest lifecycle. The same file is executed against
 * the generated React template actor and the model-driven runtime actor by
 * pointing PLAYWRIGHT_BASE_URL at the respective context path. It therefore
 * carries no engine branch, no fallback locator and no DOM-shape assumption.
 */

const api = new ApiHelper();
const tables = new TableHelper();
const forms = new FormHelper();

const tablePage = TransferObjectATransferObject_Table;
const table = tablePage.transferObject_Table.transferObject_Table;
const tableId = tablePage._id;
const form = TransferObjectATransferObject_Form.transferObject_Form;
const formActions = TransferObjectATransferObject_Form.actions;
const view = TransferObjectATransferObject_View.transferObject_View;

const listResponse = /transferObjectA\/~list$/i;
const createResponse = /transferObjectA\/~create$/i;

async function openTransferObjectATable(page: Page): Promise<Response> {
  await page.setViewportSize({ width: 1920, height: 1080 });
  await api.gotoWithWait(page);
  const response = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.navigation(NavigationItems.transferObjectA.id)).click(),
    listResponse
  );
  await expect(tables.getTable(page, tableId)).toHaveCount(1);
  return response;
}

async function createTransferObjectA(page: Page, value: string): Promise<void> {
  await byTestId(page, testIds.button(table.toolbarActions.create)).click();

  const input = forms.getInput(page, form.field.id);
  await expect(input).toHaveCount(1);
  await forms.setValue(page, form.field.id, value);
  await expect(input).toHaveValue(value);

  const created = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(formActions.create)).click(),
    createResponse
  );
  expect(created.status()).toBe(200);
  await expect(byTestId(page, testIds.button(formActions.create))).toHaveCount(0);
}

/**
 * Deletes the rendered row carrying the given value. The row is addressed
 * through the identity of the current rendering, because each list response
 * signs its transfers anew.
 */
async function deleteRenderedRow(page: Page, value: string): Promise<void> {
  const rowId = await tables.resolveRenderedRowId(page, tableId, 'field', value);
  await byTestId(page, `${rowId}::action::delete`).click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();
}

async function refreshList(page: Page): Promise<Response> {
  return api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(table.toolbarActions.refresh)).click(),
    listResponse
  );
}

/**
 * Reloads the collection until it reports the expected number of records for
 * the value. A create or delete is acknowledged by its own response, but the
 * collection that the toolbar reloads is only eventually consistent with it.
 */
async function expectListedCount(page: Page, value: string, count: number): Promise<void> {
  await expect(async () => {
    const listed = await refreshList(page);
    expect(await api.findTransfers(listed, 'field', value)).toHaveLength(count);
  }).toPass({ timeout: 20000 });
}

test('creates, reads and deletes one TransferObjectA through canonical selectors', async ({ page }) => {
  const value = `Lifecycle-${Date.now()}`;

  await openTransferObjectATable(page);
  await createTransferObjectA(page, value);

  await expectListedCount(page, value, 1);

  const rowId = await tables.resolveRenderedRowId(page, tableId, 'field', value);
  await expect(byTestId(page, rowId)).toHaveCount(1);
  await expect(byTestId(page, `${rowId}::cell::field`)).toHaveText(value);

  await deleteRenderedRow(page, value);
  await expectListedCount(page, value, 0);
});

test('opens the created TransferObjectA from its canonical row cell', async ({ page }) => {
  const value = `Detail-${Date.now()}`;

  await openTransferObjectATable(page);
  await createTransferObjectA(page, value);

  await expectListedCount(page, value, 1);

  const rowId = await tables.resolveRenderedRowId(page, tableId, 'field', value);
  await byTestId(page, `${rowId}::cell::field`).click();
  await expect(forms.getInput(page, view.field.id)).toHaveValue(value);

  await openTransferObjectATable(page);
  await deleteRenderedRow(page, value);
  await expectListedCount(page, value, 0);
});

test('opens the created TransferObjectA from its modeled view overflow action', async ({ page }) => {
  const value = `View-${Date.now()}`;

  await openTransferObjectATable(page);
  await createTransferObjectA(page, value);
  await expectListedCount(page, value, 1);

  const rowId = await tables.resolveRenderedRowId(page, tableId, 'field', value);
  await byTestId(page, `${rowId}::action::overflow`).click();
  await byTestId(page, `${rowId}::action::view`).click();
  await expect(forms.getInput(page, view.field.id)).toHaveValue(value);

  await openTransferObjectATable(page);
  await deleteRenderedRow(page, value);
  await expectListedCount(page, value, 0);
});

test('exposes the same canonical table toolbar controls on both engines', async ({ page }) => {
  await openTransferObjectATable(page);

  for (const action of [
    table.toolbarActions.create,
    table.toolbarActions.filter,
    table.toolbarActions.refresh
  ]) {
    await expect(byTestId(page, testIds.button(action))).toHaveCount(1);
  }
});

/**
 * Filtering is deliberately absent from this suite. The two engines expose
 * incompatible filter surfaces: the runtime mounts the canonical
 * `table::<id>::filter-panel` with committed-on-debounce inputs, while the
 * React template opens a custom confirm-based filter dialog that never mounts
 * that panel. Driving both would require an engine branch, which this suite
 * forbids, so the divergence is tracked as a selector-contract gap instead.
 */
