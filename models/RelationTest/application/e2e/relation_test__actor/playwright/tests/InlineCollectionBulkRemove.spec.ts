import { expect, test, type Page } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { FormHelper } from '../helpers/FormHelper';
import { TableHelper } from '../helpers/TableHelper';
import { byTestId, testIds } from '../helpers/TestIdHelper';
import {
  NavigationItems,
  TransferObjectATransferObject_Form,
  TransferObjectATransferObject_Table,
  TransferObjectATransferObject_View,
  TransferObjectFTransferObject_Form
} from '../helpers/visualElementIds/VisualElementIds';

/**
 * Bulk remove on an inline collection of a saved record.
 *
 * Removing dissociates the selected targets, so the collection empties while
 * the targets themselves survive. This is the canonical replacement for the
 * bulk-remove half of the legacy `Test Many Association/Association inline
 * (TransferF)` case, which selected rows by their accessible names and pressed
 * icon-glyph buttons.
 */

const api = new ApiHelper();
const tables = new TableHelper();
const forms = new FormHelper();

const listTable = TransferObjectATransferObject_Table.transferObject_Table.transferObject_Table;
const listTableId = TransferObjectATransferObject_Table._id;
const form = TransferObjectATransferObject_Form.transferObject_Form;
const formActions = TransferObjectATransferObject_Form.actions;
const view = TransferObjectATransferObject_View.transferObject_View;
const inline = view.tabBar.group.manyAssociationAssociationInline;
const inlineId = inline._id;
const inlineForm = TransferObjectFTransferObject_Form.transferObject_Form;
const inlineFormActions = TransferObjectFTransferObject_Form.actions;

const listResponse = /transferObjectA\/~list$/i;
const createResponse = /transferObjectA\/~create$/i;

function inlineRows(page: Page) {
  return page.locator(
    `[data-testid^="${testIds.table(inlineId)}::row::"][data-testid$="::cell::field"]`
  );
}

async function openTransferObjectATable(page: Page): Promise<void> {
  await page.setViewportSize({ width: 1920, height: 1080 });
  await api.gotoWithWait(page);
  await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.navigation(NavigationItems.transferObjectA.id)).click(),
    listResponse
  );
  await expect(tables.getTable(page, listTableId)).toHaveCount(1);
}

async function openOwnerView(page: Page, value: string): Promise<void> {
  await openTransferObjectATable(page);

  await byTestId(page, testIds.button(listTable.toolbarActions.create)).click();
  await forms.setValue(page, form.field.id, value);
  const created = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(formActions.create)).click(),
    createResponse
  );
  expect(created.status()).toBe(200);

  await expect(async () => {
    const listed = await api.captureLastResponse(
      page,
      () => byTestId(page, testIds.button(listTable.toolbarActions.refresh)).click(),
      listResponse
    );
    expect(await api.findTransfers(listed, 'field', value)).toHaveLength(1);
  }).toPass({ timeout: 20000 });

  const ownerCell = page
    .locator(`[data-testid^="${testIds.table(listTableId)}::row::"][data-testid$="::cell::field"]`)
    .filter({ hasText: value });
  await expect(ownerCell).toHaveCount(1);
  await ownerCell.click();
  await expect(forms.getInput(page, view.field.id)).toHaveValue(value);
}

async function createInlineTarget(page: Page, value: string): Promise<void> {
  await byTestId(page, testIds.button(inline.toolbarActions.create)).click();
  await forms.setValue(page, inlineForm.field.id, value);
  await byTestId(page, testIds.button(inlineFormActions.create)).click();
  await expect(byTestId(page, testIds.button(inlineFormActions.create))).toHaveCount(0);
  await expect(inlineRows(page).filter({ hasText: value })).toHaveCount(1);
}

async function selectInlineRow(page: Page, value: string): Promise<void> {
  // Every selection re-signs the remaining row identities, so the row is
  // resolved again immediately before it is clicked.
  const rowId = await tables.resolveRenderedRowId(page, inlineId, 'field', value);
  await byTestId(page, `${rowId}::cell::__check__`).click();
}

async function cleanupOwner(page: Page, owner: string): Promise<void> {
  await openTransferObjectATable(page);
  const ownerRow = await tables.resolveRenderedRowId(page, listTableId, 'field', owner);
  await byTestId(page, `${ownerRow}::action::delete`).click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();
}

test('removes several inline collection rows through the canonical bulk action', async ({ page }) => {
  const owner = `InlineBulk-owner-${Date.now()}`;
  const kept = `InlineBulk-kept-${Date.now()}`;
  const removedFirst = `InlineBulk-first-${Date.now()}`;
  const removedSecond = `InlineBulk-second-${Date.now()}`;

  await openOwnerView(page, owner);

  const bulkRemove = byTestId(page, testIds.button(inline.toolbarActions.bulkRemove));
  // A bulk control means nothing without a selection, so it is only offered
  // once rows are selected.
  await expect(bulkRemove).toHaveCount(0);

  for (const value of [kept, removedFirst, removedSecond]) {
    await createInlineTarget(page, value);
  }
  await expect(inlineRows(page)).toHaveCount(3);

  await selectInlineRow(page, removedFirst);
  await selectInlineRow(page, removedSecond);

  await expect(bulkRemove).toHaveCount(1);
  await bulkRemove.click();
  // Removing several rows at once is worth a confirmation on both engines, and
  // it is the shared canonical one rather than a per-widget dialog.
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();

  await expect(inlineRows(page).filter({ hasText: removedFirst })).toHaveCount(0);
  await expect(inlineRows(page).filter({ hasText: removedSecond })).toHaveCount(0);
  await expect(inlineRows(page).filter({ hasText: kept })).toHaveCount(1);

  await cleanupOwner(page, owner);
});
