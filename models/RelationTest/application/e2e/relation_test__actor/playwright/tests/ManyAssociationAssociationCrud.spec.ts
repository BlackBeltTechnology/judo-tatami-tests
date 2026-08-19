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
  TransferObjectBTransferObject_Form,
  TransferObjectBTransferObject_Table,
  TransferObjectBTransferObject_View
} from '../helpers/visualElementIds/VisualElementIds';

/**
 * Persisted many-relation association CRUD on the TransferObjectA owner.
 *
 * This is the canonical replacement for the many association/association part
 * of the legacy `CrudActionsOnSingleAndManyRelationsTest` (TransferB), which
 * drove the relation page through icon-glyph names. A plain association is the
 * one relation kind whose row actions include both `remove` (dissociate, target
 * survives) and `delete` (destroy the target), so this spec pins that split.
 */

const api = new ApiHelper();
const tables = new TableHelper();
const forms = new FormHelper();

const listTable = TransferObjectATransferObject_Table.transferObject_Table.transferObject_Table;
const listTableId = TransferObjectATransferObject_Table._id;
const form = TransferObjectATransferObject_Form.transferObject_Form;
const formActions = TransferObjectATransferObject_Form.actions;
const view = TransferObjectATransferObject_View.transferObject_View;
const viewActions = TransferObjectATransferObject_View.actions;
const association = view.tabBar.group.manyAssociationAssociation;

const relationTable = TransferObjectBTransferObject_Table.transferObject_Table.transferObject_Table;
const relationTableId = TransferObjectBTransferObject_Table._id;
const relationForm = TransferObjectBTransferObject_Form.transferObject_Form;
const relationFormActions = TransferObjectBTransferObject_Form.actions;
const relationView = TransferObjectBTransferObject_View.transferObject_View;
const relationViewActions = TransferObjectBTransferObject_View.actions;

const listResponse = /transferObjectA\/~list$/i;
const createResponse = /transferObjectA\/~create$/i;

function relationRows(page: Page) {
  return page.locator(
    `[data-testid^="${testIds.table(relationTableId)}::row::"][data-testid$="::cell::field"]`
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

async function createOwner(page: Page, value: string): Promise<void> {
  await byTestId(page, testIds.button(listTable.toolbarActions.create)).click();
  await forms.setValue(page, form.field.id, value);
  const created = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(formActions.create)).click(),
    createResponse
  );
  expect(created.status()).toBe(200);
}

async function openOwnerView(page: Page, value: string): Promise<void> {
  await openTransferObjectATable(page);
  await createOwner(page, value);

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

async function openRelationPage(page: Page): Promise<void> {
  await byTestId(page, testIds.button(association)).click();
  await expect(tables.getTable(page, relationTableId)).toHaveCount(1);
}

async function createNestedTarget(page: Page, value: string): Promise<void> {
  await byTestId(page, testIds.button(relationTable.toolbarActions.create)).click();
  await forms.setValue(page, relationForm.field.id, value);
  await byTestId(page, testIds.button(relationFormActions.create)).click();
  await expect(byTestId(page, testIds.button(relationFormActions.create))).toHaveCount(0);
}

async function cleanupOwner(page: Page, owner: string): Promise<void> {
  await openTransferObjectATable(page);
  const ownerRow = await tables.resolveRenderedRowId(page, listTableId, 'field', owner);
  await byTestId(page, `${ownerRow}::action::delete`).click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();
}

test('creates, removes and deletes targets on a many association relation page', async ({ page }) => {
  const owner = `ManyAssoc-owner-${Date.now()}`;
  const linked = `ManyAssoc-linked-${Date.now()}`;
  const replacement = `ManyAssoc-replacement-${Date.now()}`;

  await openOwnerView(page, owner);
  await openRelationPage(page);
  await expect(relationRows(page)).toHaveCount(0);

  // Create a target through the relation page; a plain association links it
  // without owning it.
  await createNestedTarget(page, linked);
  await expect(relationRows(page)).toHaveCount(1);
  await expect(relationRows(page)).toContainText(linked);

  // Open the linked target and rename it through its own view page.
  let rowId = await tables.resolveRenderedRowId(page, relationTableId, 'field', linked);
  await byTestId(page, `${rowId}::cell::field`).click();
  await expect(forms.getInput(page, relationView.field.id)).toHaveValue(linked);
  await forms.setValue(page, relationView.field.id, replacement);
  await byTestId(page, testIds.button(relationViewActions.update)).click();
  await expect(forms.getInput(page, relationView.field.id)).toHaveValue(replacement);
  await byTestId(page, testIds.button(relationViewActions.back)).click();

  rowId = await tables.resolveRenderedRowId(page, relationTableId, 'field', replacement);
  await expect(byTestId(page, `${rowId}::cell::field`)).toHaveText(replacement);

  // Remove (dissociate) the link; the target survives.
  await byTestId(page, `${rowId}::action::remove`).click();
  await expect(relationRows(page)).toHaveCount(0);

  // Re-link by creating a fresh target, then delete the target itself.
  await createNestedTarget(page, `${replacement}-second`);
  await expect(relationRows(page)).toHaveCount(1);
  rowId = await tables.resolveRenderedRowId(page, relationTableId, 'field', `${replacement}-second`);
  await byTestId(page, `${rowId}::action::overflow`).click();
  await byTestId(page, `${rowId}::action::delete`).click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();
  await expect(relationRows(page)).toHaveCount(0);

  await cleanupOwner(page, owner);
});
