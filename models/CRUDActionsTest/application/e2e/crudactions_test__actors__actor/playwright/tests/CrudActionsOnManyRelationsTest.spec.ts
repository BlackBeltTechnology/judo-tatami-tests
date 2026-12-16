import { expect, test, type Page, type Response } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { FormHelper } from '../helpers/FormHelper';
import { TableHelper } from '../helpers/TableHelper';
import { byTestId, testIds, type RowId } from '../helpers/TestIdHelper';
import {
  BoxManyRelationsBoxManyRelations,
  BoxManyRelationsForm,
  BoxManyRelationsView,
  ItemInfoForm,
  ItemInfoItemInfo,
  ItemInfoView,
  NavigationItems
} from '../helpers/visualElementIds/VisualElementIds';

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const ownerTable = BoxManyRelationsBoxManyRelations.boxManyRelations.boxManyRelations;
const ownerTableId = BoxManyRelationsBoxManyRelations._id;
const ownerColourId = BoxManyRelationsForm.form.attributes.colour.id;
const ownerCreate = BoxManyRelationsForm.actions.create;
const ownerTableCreate = ownerTable.toolbarActions.create;
const ownerViewCancel = BoxManyRelationsView.actions.cancel;
const ownerViewSave = BoxManyRelationsView.actions.update;
const itemsTable = BoxManyRelationsView.view.storedContainmentRelations.items;
const itemsTableId = itemsTable._id;
/**
 * The derived association-aggregation collection. It is derived, so it offers no
 * create action of its own: rows reach it through the `createSmallItems` page.
 */
const smallItemsTable = BoxManyRelationsView.view.derivedRelations.smallItems;
const smallItemsTableId = smallItemsTable._id;
const createSmallItemsPage = BoxManyRelationsView.view.storedAssociationRelations.createSmallItems;
const itemCreate = itemsTable.toolbarActions.create;
const itemNameId = ItemInfoForm.form.attributes.name.id;
const itemCreateAction = ItemInfoForm.actions.create;
const itemViewNameId = ItemInfoView.view.attributes.name.id;
const itemViewUpdate = ItemInfoView.actions.update;
const itemViewBack = ItemInfoView.actions.back;
const listResponse = /boxManyRelations\/~list$/i;
const ownerCreateResponse = /boxManyRelations\/~create$/i;

async function refreshOwners(page: Page): Promise<Response> {
  return api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ownerTable.toolbarActions.refresh)).click(),
    listResponse
  );
}

async function expectOwnerListed(page: Page, colour: string): Promise<void> {
  await expect(async () => {
    const listed = await refreshOwners(page);
    expect(await api.findTransfers(listed, 'colour', colour)).toHaveLength(1);
  }).toPass({ timeout: 60000 });
}

async function openOwner(page: Page, colour: string): Promise<void> {
  await expectOwnerListed(page, colour);
  const rowId = await tables.resolveRenderedRowId(page, ownerTableId, 'colour', colour);
  await byTestId(page, testIds.rowActionOf(rowId, 'overflow')).click();
  await byTestId(page, testIds.rowActionOf(rowId, 'view')).click();
}

// Persisting a staged item and updating a persisted one both re-issue the row's
// identity, so a value resolved mid-swap addresses a node that is about to
// unmount. Polling until two consecutive reads agree yields the settled row.
async function resolveSettledItemRowId(
  page: Page,
  value: string,
  previous?: RowId
): Promise<RowId> {
  let settled: RowId | undefined;
  await expect(async () => {
    const first = await tables.resolveRenderedRowId(page, itemsTableId, 'name', value);
    if (previous !== undefined) {
      expect(first.id).not.toBe(previous.id);
    }
    expect((await tables.resolveRenderedRowId(page, itemsTableId, 'name', value)).id).toBe(first.id);
    settled = first;
  }).toPass({ timeout: 30000 });
  if (!settled) {
    throw new Error(`no settled ${value} row`);
  }
  return settled;
}

test.setTimeout(90000);

test('creates, updates, and deletes an aggregation item through canonical selectors', async ({ page }) => {
  const colour = `canonical-many-${Date.now()}`;
  const itemName = `canonical-item-${Date.now()}`;
  const updatedItemName = `${itemName}-updated`;

  await api.gotoWithWait(page);
  await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.navigation(NavigationItems.boxManyRelations.id)).click(),
    listResponse
  );

  await byTestId(page, testIds.button(ownerTableCreate)).click();
  await forms.setValue(page, ownerColourId, colour);
  await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ownerCreate)).click(),
    ownerCreateResponse
  );

  await openOwner(page, colour);

  await byTestId(page, testIds.button(itemCreate)).click();
  await forms.setValue(page, itemNameId, itemName);
  // Aggregation items are staged in the owner's pending state, so no
  // item-level `~create` is issued: the row appears under a staged identity
  // (`draft:` in React, `temp::` in the runtime) and is persisted with the
  // owner. Item lifecycle steps are therefore asserted through the rendered
  // table instead of through a transport.
  await byTestId(page, testIds.button(itemCreateAction)).click();

  const draftRowId = await tables.resolveRenderedRowId(page, itemsTableId, 'name', itemName);
  await expect(byTestId(page, testIds.cellOf(draftRowId, 'name'))).toHaveText(itemName);
  // A draft row's view action is disabled until the owner is saved, so the
  // staged item is persisted before its own lifecycle is exercised.
  await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ownerViewSave)).click(),
    /boxManyRelations\/~update$/i
  );

  const itemRowId = await resolveSettledItemRowId(page, itemName, draftRowId);
  await byTestId(page, testIds.rowActionOf(itemRowId, 'overflow')).click();
  await byTestId(page, testIds.rowActionOf(itemRowId, 'view')).click();
  await forms.setValue(page, itemViewNameId, updatedItemName);
  await byTestId(page, testIds.button(itemViewUpdate)).click();
  await byTestId(page, testIds.button(itemViewBack)).click();

  const updatedRowId = await resolveSettledItemRowId(page, updatedItemName);
  // Delete is an inline row button; only `view` lives behind the overflow.
  // Opening the overflow first would cover the inline button with its backdrop.
  await byTestId(page, testIds.rowActionOf(updatedRowId, 'delete')).click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();

  await expect(async () => {
    expect(await byTestId(page, testIds.cellOf(updatedRowId, 'name')).count()).toBe(0);
  }).toPass({ timeout: 20000 });

  // Deleting the item leaves the owner in edit mode, so leave it first. Back
  // from here lands on an engine-specific page, so the owner table is reached
  // through the navigation item the same way the test opened it.
  await byTestId(page, testIds.button(ownerViewCancel)).click();
  const relisted = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.navigation(NavigationItems.boxManyRelations.id)).click(),
    listResponse
  );
  expect(await api.findTransfers(relisted, 'colour', colour)).toHaveLength(1);

  const ownerRowId = await tables.resolveRenderedRowId(page, ownerTableId, 'colour', colour);
  await byTestId(page, testIds.rowActionOf(ownerRowId, 'delete')).click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();
});

/**
 * Derived association-aggregation collection (SmallItems): create a row through
 * the modeled CreateSmallItems page, verify the derived collection reports it,
 * update it through its own view, then delete it.
 *
 * This is the canonical replacement for the legacy
 * `CrudActionsOnManyRelationsTest` test 3 ("Check values of derived association
 * aggregation and test update and delete (SmallItems)"), which was already
 * skipped for https://blackbelt.atlassian.net/browse/JNG-5777. The skip is
 * preserved rather than dropped: the defect is a product defect, not a
 * selector-contract gap, so the migration must keep the coverage marker
 * visible. The body is rewritten onto the unified grammar — the derived table
 * offers no create action, so the row is created through the modeled
 * `createSmallItems` page — and runs as-is once the skip is lifted.
 */
test.skip('creates, updates and deletes a derived association aggregation item — JNG-5777', async ({
  page
}) => {
  const colour = `canonical-derived-${Date.now()}`;
  const itemName = `canonical-small-${Date.now()}`;
  const updatedItemName = `${itemName}-updated`;

  await api.gotoWithWait(page);
  await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.navigation(NavigationItems.boxManyRelations.id)).click(),
    listResponse
  );

  await byTestId(page, testIds.button(ownerTableCreate)).click();
  await forms.setValue(page, ownerColourId, colour);
  await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ownerCreate)).click(),
    ownerCreateResponse
  );

  await openOwner(page, colour);

  // The derived collection has no create action of its own, so the row is
  // created through the modeled CreateSmallItems page.
  await byTestId(page, testIds.button(createSmallItemsPage)).click();
  await byTestId(page, testIds.button(ItemInfoItemInfo.itemInfo.itemInfo.toolbarActions.create)).click();
  await forms.setValue(page, itemNameId, itemName);
  await byTestId(page, testIds.button(itemCreateAction)).click();
  await byTestId(page, testIds.button(ItemInfoView.actions.back)).click();

  // The derived collection must now report the created row.
  const derivedRowId = await tables.resolveRenderedRowId(
    page,
    smallItemsTableId,
    'name',
    itemName
  );
  await expect(byTestId(page, testIds.cellOf(derivedRowId, 'name'))).toHaveText(itemName);

  await byTestId(page, testIds.rowActionOf(derivedRowId, 'overflow')).click();
  await byTestId(page, testIds.rowActionOf(derivedRowId, 'view')).click();
  await forms.setValue(page, itemViewNameId, updatedItemName);
  await byTestId(page, testIds.button(itemViewUpdate)).click();
  await byTestId(page, testIds.button(itemViewBack)).click();

  const updatedRowId = await tables.resolveRenderedRowId(
    page,
    smallItemsTableId,
    'name',
    updatedItemName
  );
  await byTestId(page, testIds.rowActionOf(updatedRowId, 'delete')).click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();
  await expect(async () => {
    expect(await byTestId(page, testIds.cellOf(updatedRowId, 'name')).count()).toBe(0);
  }).toPass({ timeout: 20000 });

  await byTestId(page, testIds.button(ownerViewCancel)).click();
  await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.navigation(NavigationItems.boxManyRelations.id)).click(),
    listResponse
  );
  const ownerRowId = await tables.resolveRenderedRowId(page, ownerTableId, 'colour', colour);
  await byTestId(page, testIds.rowActionOf(ownerRowId, 'delete')).click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();
});
