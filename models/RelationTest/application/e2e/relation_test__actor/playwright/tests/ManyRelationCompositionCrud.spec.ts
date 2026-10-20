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
  TransferObjectCTransferObject_Form,
  TransferObjectDTransferObject_Form,
  TransferObjectDTransferObject_Table,
  TransferObjectDTransferObject_View,
  TransferObjectETransferObject_Form
} from '../helpers/visualElementIds/VisualElementIds';

/**
 * Persisted many-relation composition CRUD on a saved TransferObjectA record.
 *
 * This is the canonical replacement for the many aggregation/composition part
 * of the legacy `CrudActionsOnSingleAndManyRelationsTest`, which drove the same
 * nested TransferObjectE table through icon-glyph accessible names. The view
 * page keeps its many relations inside the default "Many" tab, so no tab click
 * is required; the nested composition table is addressed through its canonical
 * `table::<id>` grammar and every mutation is persisted with the view Save
 * action before the row is re-read.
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
const viewActions = TransferObjectATransferObject_View.actions;
const manyComp = view.tabBar.group.manyAggregationComposition;
const manyCompId = manyComp._id;
const manyAggAssoc = view.tabBar.group.manyAggregationAssociation;
const manyAggAssocId = manyAggAssoc._id;
/** The aggregation-association target is a TransferObjectC, not the composition's E. */
const aggAssocForm = TransferObjectCTransferObject_Form.transferObject_Form;
const aggAssocFormActions = TransferObjectCTransferObject_Form.actions;
const nestedForm = TransferObjectETransferObject_Form.transferObject_Form;
const nestedActions = TransferObjectETransferObject_Form.actions;
const associationComp = view.tabBar.group.manyAssociationComposition;
const associationCompPage = TransferObjectDTransferObject_Table;
const associationCompTable = associationCompPage.transferObject_Table.transferObject_Table;
const associationCompTableId = associationCompPage._id;
const associationCompForm = TransferObjectDTransferObject_Form.transferObject_Form;
const associationCompFormActions = TransferObjectDTransferObject_Form.actions;
const associationCompView = TransferObjectDTransferObject_View.transferObject_View;
const associationCompViewActions = TransferObjectDTransferObject_View.actions;

const listResponse = /transferObjectA\/~list$/i;
const createResponse = /transferObjectA\/~create$/i;

function manyCompCells(page: Page) {
  return page.locator(
    `[data-testid^="${testIds.table(manyCompId)}::row::"][data-testid$="::cell::field"]`
  );
}

function manyAggAssocCells(page: Page) {
  return page.locator(
    `[data-testid^="${testIds.table(manyAggAssocId)}::row::"][data-testid$="::cell::field"]`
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
  await expect(tables.getTable(page, tableId)).toHaveCount(1);
}

async function createTransferObjectA(page: Page, value: string): Promise<void> {
  await byTestId(page, testIds.button(table.toolbarActions.create)).click();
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
  await createTransferObjectA(page, value);

  await expect(async () => {
    const listed = await api.captureLastResponse(
      page,
      () => byTestId(page, testIds.button(table.toolbarActions.refresh)).click(),
      listResponse
    );
    expect(await api.findTransfers(listed, 'field', value)).toHaveLength(1);
  }).toPass({ timeout: 20000 });

  const rowId = await tables.resolveRenderedRowId(page, tableId, 'field', value);
  await byTestId(page, `${rowId}::cell::field`).click();
  await expect(forms.getInput(page, view.field.id)).toHaveValue(value);
}

async function createNestedComposition(page: Page, value: string): Promise<void> {
  await byTestId(page, testIds.button(manyComp.toolbarActions.create)).click();
  await forms.setValue(page, nestedForm.field.id, value);
  await byTestId(page, testIds.button(nestedActions.create)).click();
  await expect(byTestId(page, testIds.button(nestedActions.create))).toHaveCount(0);
}

async function cleanupOwner(page: Page, owner: string): Promise<void> {
  await openTransferObjectATable(page);
  const ownerRow = await tables.resolveRenderedRowId(page, tableId, 'field', owner);
  await byTestId(page, `${ownerRow}::action::delete`).click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();
}

test('creates and deletes a nested composition on a saved record', async ({ page }) => {
  const owner = `ManyComp-owner-${Date.now()}`;
  const nested = `ManyComp-nested-${Date.now()}`;

  await openOwnerView(page, owner);

  await createNestedComposition(page, nested);
  await expect(manyCompCells(page)).toHaveCount(1);
  await expect(manyCompCells(page)).toContainText(nested);

  // Persist the relation mutation; the view page keeps it draft-local until
  // Save, and the persisted row re-signs its identity afterward.
  await byTestId(page, testIds.button(viewActions.update)).click();
  await expect(manyCompCells(page)).toHaveCount(1);

  // Re-resolve the now-persisted row and click its inline delete action.
  await expect(async () => {
    const rowId = await tables.resolveRenderedRowId(page, manyCompId, 'field', nested);
    await byTestId(page, `${rowId}::action::delete`).click({ timeout: 2000 });
  }).toPass({ timeout: 30000 });
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();
  await expect(manyCompCells(page)).toHaveCount(0);

  // Persist the deletion.
  await byTestId(page, testIds.button(viewActions.update)).click();
  await expect(manyCompCells(page)).toHaveCount(0);

  await cleanupOwner(page, owner);
});

/**
 * Bulk row actions act on the canonical selection cells, so they need more than
 * one row to mean anything. This is the canonical replacement for the
 * legacy "Delete selected" flow, which checked `Select row <value>` accessible
 * names and clicked an icon-glyph toolbar button.
 *
 * Bulk controls are only offered once rows are selected, so their absence on an
 * untouched table is part of the contract.
 */
test('deletes several nested compositions through the canonical bulk action', async ({ page }) => {
  const owner = `ManyCompBulk-owner-${Date.now()}`;
  const kept = `ManyCompBulk-kept-${Date.now()}`;
  const first = `ManyCompBulk-first-${Date.now()}`;
  const second = `ManyCompBulk-second-${Date.now()}`;

  await openOwnerView(page, owner);

  for (const value of [kept, first, second]) {
    await createNestedComposition(page, value);
  }
  await byTestId(page, testIds.button(viewActions.update)).click();
  await expect(manyCompCells(page)).toHaveCount(3);

  const bulkDelete = byTestId(page, testIds.button(manyComp.toolbarActions.bulkDelete));
  await expect(bulkDelete).toHaveCount(0);

  for (const value of [first, second]) {
    // A selection re-renders the grid and re-signs every row identity, so the
    // identity is re-resolved for each attempt instead of being reused. The
    // selection input is a visually hidden MUI input, so the canonical
    // selection cell is the control that is clicked.
    await expect(async () => {
      const rowId = await tables.resolveRenderedRowId(page, manyCompId, 'field', value);
      const cell = byTestId(page, `${rowId}::cell::__check__`);
      await cell.click({ timeout: 2000 });
      await expect(cell.locator('input[type="checkbox"]')).toBeChecked({ timeout: 2000 });
    }).toPass({ timeout: 15000 });
  }
  await expect(bulkDelete).toHaveCount(1);

  await bulkDelete.click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();

  // Persist the bulk mutation; the view page keeps relation edits draft-local
  // until Save, exactly as the single-row delete above does.
  await byTestId(page, testIds.button(viewActions.update)).click();
  await expect(manyCompCells(page)).toHaveCount(1);
  await expect(manyCompCells(page)).toContainText(kept);

  await cleanupOwner(page, owner);
});

test('persists a nested composition across reopen', async ({ page }) => {
  const owner = `ManyCompPersist-owner-${Date.now()}`;
  const nested = `ManyCompPersist-nested-${Date.now()}`;

  await openOwnerView(page, owner);
  await createNestedComposition(page, nested);

  // Persist the relation mutation; the view page keeps it draft-local until Save.
  await byTestId(page, testIds.button(viewActions.update)).click();
  await expect(manyCompCells(page)).toHaveCount(1);

  // Reopen the owner: the persisted composition must still be listed.
  await openTransferObjectATable(page);
  const ownerRow = await tables.resolveRenderedRowId(page, tableId, 'field', owner);
  await byTestId(page, `${ownerRow}::cell::field`).click();
  await expect(forms.getInput(page, view.field.id)).toHaveValue(owner);
  await expect(manyCompCells(page)).toContainText(nested);

  await cleanupOwner(page, owner);
});

test('creates, updates and deletes a composition through its relation page', async ({ page }) => {
  const owner = `ManyAssocComp-owner-${Date.now()}`;
  const nested = `ManyAssocComp-nested-${Date.now()}`;
  const updated = `${nested}-updated`;

  await openOwnerView(page, owner);
  await byTestId(page, testIds.button(associationComp)).click();
  await expect(tables.getTable(page, associationCompTableId)).toHaveCount(1);

  await byTestId(page, testIds.button(associationCompTable.toolbarActions.create)).click();
  await forms.setValue(page, associationCompForm.field.id, nested);
  await byTestId(page, testIds.button(associationCompFormActions.create)).click();
  await expect(byTestId(page, testIds.button(associationCompFormActions.create))).toHaveCount(0);

  let rowId = await tables.resolveRenderedRowId(page, associationCompTableId, 'field', nested);
  await byTestId(page, `${rowId}::cell::field`).click();
  await expect(forms.getInput(page, associationCompView.field.id)).toHaveValue(nested);

  await forms.setValue(page, associationCompView.field.id, updated);
  await byTestId(page, testIds.button(associationCompViewActions.update)).click();
  await expect(forms.getInput(page, associationCompView.field.id)).toHaveValue(updated);
  await byTestId(page, testIds.button(associationCompViewActions.back)).click();

  rowId = await tables.resolveRenderedRowId(page, associationCompTableId, 'field', updated);
  await expect(byTestId(page, `${rowId}::cell::field`)).toHaveText(updated);
  await byTestId(page, `${rowId}::action::delete`).click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();
  await expect(tables.getRows(page, associationCompTableId)).toHaveCount(0);

  await cleanupOwner(page, owner);
});

/**
 * Many Aggregation/Association on a *saved* record: create a target inline from
 * the relation table, persist, then remove it and persist again.
 *
 * This is the canonical replacement for the legacy
 * `CrudActionsOnSingleAndManyRelationsTest` test 2 ("Test Many
 * Aggregation/Association (TransferC)"), which was already skipped for
 * https://blackbelt.atlassian.net/browse/JNG-5777. The skip is preserved
 * verbatim in intent: the defect is a product defect, not a selector-contract
 * gap, so migrating the spec must not silently drop the coverage marker. The
 * body is rewritten onto the unified grammar so it runs as-is once JNG-5777 is
 * fixed and the skip is lifted.
 */
test.skip('creates and removes a many aggregation association on a saved record — JNG-5777', async ({
  page
}) => {
  const owner = `ManyAggAssoc-owner-${Date.now()}`;
  const target = `ManyAggAssoc-target-${Date.now()}`;

  await openOwnerView(page, owner);

  await byTestId(page, testIds.button(manyAggAssoc.toolbarActions.create)).click();
  await forms.setValue(page, aggAssocForm.field.id, target);
  await byTestId(page, testIds.button(aggAssocFormActions.create)).click();
  await expect(manyAggAssocCells(page)).toContainText(target);

  await byTestId(page, testIds.button(viewActions.update)).click();
  await expect(manyAggAssocCells(page)).toContainText(target);

  const rowId = await tables.resolveRenderedRowId(page, manyAggAssocId, 'field', target);
  await byTestId(page, `${rowId}::action::remove`).click();
  await byTestId(page, testIds.button(viewActions.update)).click();
  await expect(manyAggAssocCells(page)).toHaveCount(0);

  await cleanupOwner(page, owner);
});
