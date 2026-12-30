import { expect, test, type Page } from '@playwright/test';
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
 * The single relations of a saved TransferObjectA live behind a modeled tab.
 *
 * This is the canonical replacement for the "Check values of Single Relations"
 * part of the legacy `CrudActionsOnSingleAndManyRelationsTest`, which reached
 * the same controls through the tab's accessible name and asserted the relation
 * fields by their labels. Tabs are addressed through the canonical tab grammar
 * and each relation through its own field ID, so no engine branch is needed.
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
const tabBar = view.tabBar;
const manyTab = tabBar.group;
const singleTab = tabBar.group_2;

const listResponse = /transferObjectA\/~list$/i;
const createResponse = /transferObjectA\/~create$/i;

async function openOwnerView(page: Page, value: string): Promise<void> {
  await page.setViewportSize({ width: 1920, height: 1080 });
  await api.gotoWithWait(page);
  await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.navigation(NavigationItems.transferObjectA.id)).click(),
    listResponse
  );

  await byTestId(page, testIds.button(table.toolbarActions.create)).click();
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
      () => byTestId(page, testIds.button(table.toolbarActions.refresh)).click(),
      listResponse
    );
    expect(await api.findTransfers(listed, 'field', value)).toHaveLength(1);
  }).toPass({ timeout: 20000 });

  const rowId = await tables.resolveRenderedRowId(page, tableId, 'field', value);
  await byTestId(page, testIds.cellOf(rowId, 'field')).click();
  await expect(forms.getInput(page, view.field.id)).toHaveValue(value);
}

async function deleteOwner(page: Page, value: string): Promise<void> {
  await api.gotoWithWait(page);
  await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.navigation(NavigationItems.transferObjectA.id)).click(),
    listResponse
  );
  const rowId = await tables.resolveRenderedRowId(page, tableId, 'field', value);
  await byTestId(page, testIds.rowActionOf(rowId, 'delete')).click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();
}

test('groups the single relations behind their own canonical tab', async ({ page }) => {
  const owner = `SingleTab-owner-${Date.now()}`;
  await openOwnerView(page, owner);

  const single = byTestId(page, testIds.tab(tabBar._id, singleTab._id, 1));
  await expect(byTestId(page, testIds.tab(tabBar._id, manyTab._id, 0))).toHaveCount(1);
  await expect(single).toHaveCount(1);

  // The single relations belong to the second tab, so they are not rendered
  // while the default "Many" tab is selected.
  const aggregationAssociation = byTestId(page, testIds.field(singleTab.singleAggregationAssociation.id));
  await expect(aggregationAssociation).toHaveCount(0);

  await single.click();
  await expect(aggregationAssociation).toHaveCount(1);
  await expect(byTestId(page, testIds.field(singleTab.singleAggregationComposition.id))).toHaveCount(1);

  // Association relations that open their own page are modeled as buttons
  // rather than as inline relation fields.
  for (const relation of [singleTab.singleAssociationAssociation, singleTab.singleAssociationComposition]) {
    await expect(byTestId(page, testIds.button(relation))).toHaveCount(1);
  }

  await deleteOwner(page, owner);
});
