import { expect, test, type Page } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { FormHelper } from '../helpers/FormHelper';
import { byTestId, testIds } from '../helpers/TestIdHelper';
import {
  NavigationItems,
  TagContainerTransferTagContainerTransfer_Table,
  TagContainerTransferTagContainerTransfer_Form,
  TagContainerTransferTagContainerTransfer_View_Edit,
  TransferObjectDTransferObject_Form,
  TransferObjectETransferObject_Form
} from '../helpers/visualElementIds/VisualElementIds';
import { TableHelper } from '../helpers/TableHelper';

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const form = TagContainerTransferTagContainerTransfer_Form;
const table = TagContainerTransferTagContainerTransfer_Table;
const composition = form.tagContainerTransfer_Form.manyAggregationCompostion;
const association = form.tagContainerTransfer_Form.manyAggregationAssociation;
const transient = form.tagContainerTransfer_Form.manyTransient;
const transferEForm = TransferObjectETransferObject_Form;
const transferDForm = TransferObjectDTransferObject_Form;

const listTable = TagContainerTransferTagContainerTransfer_Table.tagContainerTransfer_Table.tagContainerTransfer_Table;
const listTableId = TagContainerTransferTagContainerTransfer_Table._id;
const view = TagContainerTransferTagContainerTransfer_View_Edit.tagContainerTransfer_View_Edit;
const viewActions = TagContainerTransferTagContainerTransfer_View_Edit.actions;
const savedComposition = view.manyAggregationCompostion;
const savedAssociation = view.manyAggregationAssociation;
const savedAssociationComposition = view.manyAssociationComposition;
const savedDerivedComposition = view.manyDerivedAssociationComposition;

/** Opens a freshly stored owner's view page and returns nothing. */
async function openSavedOwner(page: Page, owner: string): Promise<void> {
  await openTagContainerForm(page);
  await forms.setValue(page, form.tagContainerTransfer_Form.field.id, owner);
  await byTestId(page, testIds.button(formActions.create)).click();
  await expect(byTestId(page, testIds.button(formActions.create))).toHaveCount(0);

  await expect(async () => {
    const listed = await api.captureLastResponse(
      page,
      () => byTestId(page, testIds.button(listTable.toolbarActions.refresh)).click(),
      listResponse
    );
    expect(await api.findTransfers(listed, 'field', owner)).toHaveLength(1);
  }).toPass({ timeout: 20000 });

  const ownerRowId = await tables.resolveRenderedRowId(page, listTableId, 'field', owner);
  await byTestId(page, `${ownerRowId}::cell::field`).click();
  await expect(forms.getInput(page, view.field.id)).toHaveValue(owner);
}

/** Saves the view's pending edit and waits for it to leave edit mode. */
async function saveView(page: Page): Promise<void> {
  await byTestId(page, testIds.button(viewActions.update)).click();
  await expect(byTestId(page, testIds.button(viewActions.refresh))).toHaveCount(1);
}

async function deleteSavedOwner(page: Page): Promise<void> {
  await byTestId(page, testIds.button(viewActions.delete)).click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();
}
const formActions = form.actions;
const listResponse = /tagContainerTransfer\/~list$/;

/**
 * The association tag's add selector opens the relation target's own table page,
 * so its rows and its add button carry that table's identity, not the tag's.
 */
const ADD_SELECTOR_TABLE = '_jAptxc7wEe27c5LD4UmIwA';

/** Seeded by the model's `init` operation; the add selector offers it on every fresh dataset. */
const SEEDED_TARGET = 'Giga C';
const ADD_CONFIRM = '[data-testid$="AddSelectorAddButton::add"]';

async function openTagContainerForm(page: Page): Promise<void> {
  await page.goto('');
  await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.navigation(NavigationItems.tagContainerTransfer.id)).click(),
    /tagContainerTransfer\/~list$/
  );
  await byTestId(page, testIds.button(table.tagContainerTransfer_Table.tagContainerTransfer_Table.toolbarActions.create)).click();
  await expect(byTestId(page, testIds.fieldRole(composition._id, 'button', 'create'))).toHaveCount(1);
}

async function createCompositionTag(page: Page, value: string): Promise<string> {
  await byTestId(page, testIds.fieldRole(composition._id, 'button', 'create')).click();
  await expect(byTestId(page, testIds.input(transferEForm.transferObject_Form.field.id))).toHaveCount(1);
  await forms.setValue(page, transferEForm.transferObject_Form.field.id, value);
  await byTestId(page, testIds.button(transferEForm.actions.create)).click();

  const tableId = testIds.table(composition._id);
  const row = byTestId(page, tableId)
    .locator(`[data-testid^="${tableId}::row::"]`)
    .filter({ hasText: value });
  await expect(row).toHaveCount(1);
  const rowId = await row.getAttribute('data-testid');
  if (!rowId) {
    throw new Error(`no canonical tag row rendered for ${value}`);
  }
  return rowId;
}

function tagRow(page: Page, value: string) {
  const tableId = testIds.table(composition._id);
  return byTestId(page, tableId).locator(`[data-testid^="${tableId}::row::"]`).filter({ hasText: value });
}

/**
 * A tag row renders no cells, and its remove control shares the row prefix, so
 * rows are counted by excluding the role suffixes rather than by prefix alone.
 */
function tagRows(page: Page, relationId: string) {
  const tableId = testIds.table(relationId);
  return byTestId(page, tableId).locator(
    `[data-testid^="${tableId}::row::"]:not([data-testid*="::action::"])`
  );
}

test('creates and removes a composition tag through canonical controls', async ({ page }) => {
  await openTagContainerForm(page);
  const rowId = await createCompositionTag(page, `Tag-${Date.now()}`);
  await byTestId(page, `${rowId}::action::remove`).click();
  await expect(byTestId(page, rowId)).toHaveCount(0);
});

test('removes only the selected composition tag', async ({ page }) => {
  const suffix = Date.now();
  const values = [`Tag-first-${suffix}`, `Tag-middle-${suffix}`, `Tag-last-${suffix}`];
  await openTagContainerForm(page);

  for (const value of values) {
    await createCompositionTag(page, value);
  }
  const middleRow = tagRow(page, values[1]);
  await expect(middleRow).toHaveCount(1);
  const middleRowId = await middleRow.getAttribute('data-testid');
  if (!middleRowId) throw new Error(`no canonical tag row rendered for ${values[1]}`);
  await byTestId(page, `${middleRowId}::action::remove`).click();

  await expect(tagRow(page, values[0])).toHaveCount(1);
  await expect(tagRow(page, values[1])).toHaveCount(0);
  await expect(tagRow(page, values[2])).toHaveCount(1);
});

/**
 * An association tag relation links existing targets rather than creating them,
 * so it offers an add selector instead of a create action. Clearing then drops
 * every linked tag in one click and asks first through the shared canonical
 * confirmation.
 */
test('adds and clears association tags through the add selector', async ({ page }) => {
  await openTagContainerForm(page);

  await expect(byTestId(page, testIds.fieldRole(association._id, 'button', 'create'))).toHaveCount(0);
  await expect(tagRows(page, association._id)).toHaveCount(0);
  await byTestId(page, testIds.fieldRole(association._id, 'button', 'set')).click();

  const offered = await tables.resolveRenderedRowId(page, ADD_SELECTOR_TABLE, 'field', SEEDED_TARGET);

  await byTestId(page, `${offered}::cell::field`).click();
  await page.locator(ADD_CONFIRM).click();
  await expect(page.locator(ADD_CONFIRM)).toHaveCount(0);

  await expect(tagRows(page, association._id)).toHaveCount(1);

  const clear = byTestId(page, testIds.fieldRole(association._id, 'button', 'clear'));
  await expect(clear).toHaveCount(1);
  await clear.click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();

  await expect(tagRows(page, association._id)).toHaveCount(0);
});

/**
 * A transient tag relation is never persisted, so it offers only linking: no
 * create (it cannot own a target) and no clear (there is nothing stored to
 * clear). Its linking runs through the field's own autocomplete rather than a
 * selector page, which is why this pins the offered roles rather than a flow.
 */
test('offers only linking on a transient tag relation', async ({ page }) => {
  await openTagContainerForm(page);

  await expect(byTestId(page, testIds.fieldRole(transient._id, 'button', 'create'))).toHaveCount(0);
  await expect(byTestId(page, testIds.fieldRole(transient._id, 'button', 'clear'))).toHaveCount(0);
  await expect(byTestId(page, testIds.fieldRole(transient._id, 'button', 'set'))).toHaveCount(1);
  await expect(tagRows(page, transient._id)).toHaveCount(0);
});

/**
 * The saved record's own view renders the same tag relations, so this pins the
 * persisted half of the lifecycle. Editing a tag relation there only changes
 * the draft: it becomes part of the record when the view is saved, and it is
 * removed the same way. This is the canonical replacement for the legacy
 * "on View Page" tag cases.
 *
 * The association relation is used rather than the composition one: only an
 * association models a per-chip remove on the view, because a composition child
 * cannot exist without its owner, so dissociating it is meaningless.
 */
test('adds and removes an association tag on a saved record', async ({ page }) => {
  const owner = `TagOwner-${Date.now()}`;

  await openSavedOwner(page, owner);

  const savedRows = () => tagRows(page, savedAssociation._id);
  await expect(savedRows()).toHaveCount(0);

  await byTestId(page, testIds.fieldRole(savedAssociation._id, 'button', 'set')).click();
  const offered = await tables.resolveRenderedRowId(page, ADD_SELECTOR_TABLE, 'field', SEEDED_TARGET);
  await byTestId(page, `${offered}::cell::field`).click();
  await page.locator(ADD_CONFIRM).click();
  await expect(page.locator(ADD_CONFIRM)).toHaveCount(0);
  await expect(savedRows()).toHaveCount(1);

  // Linking the tag put the view into edit mode: it is a draft until saved.
  await saveView(page);

  // The tag now belongs to the stored owner, so it survives a reload.
  await byTestId(page, testIds.button(viewActions.refresh)).click();
  await expect(savedRows()).toHaveCount(1);

  const tagRowId = await savedRows().getAttribute('data-testid');
  if (!tagRowId) throw new Error('no canonical tag row rendered on the saved record');
  await byTestId(page, `${tagRowId}::action::remove`).click();
  await expect(savedRows()).toHaveCount(0);
  await saveView(page);
  await expect(savedRows()).toHaveCount(0);

  await deleteSavedOwner(page);
});

/**
 * A composition tag on a saved record owns its target, so it offers create
 * rather than linking, and its chips are destroyed with the record instead of
 * being dissociated. Unlike linking, creating one persists immediately: the
 * view never enters edit mode. This is the canonical replacement for the legacy
 * composition "in Page" tag cases.
 */
test('creates a composition tag on a saved record', async ({ page }) => {
  const owner = `TagCompOwner-${Date.now()}`;
  const tag = `SavedComp-${Date.now()}`;

  await openSavedOwner(page, owner);

  const savedRows = () => tagRows(page, savedAssociationComposition._id);
  await expect(savedRows()).toHaveCount(0);
  await expect(byTestId(page, testIds.fieldRole(savedAssociationComposition._id, 'button', 'set'))).toHaveCount(0);

  await byTestId(page, testIds.fieldRole(savedAssociationComposition._id, 'button', 'create')).click();
  await forms.setValue(page, transferDForm.transferObject_Form.field.id, tag);
  await byTestId(page, testIds.button(transferDForm.actions.create)).click();
  await expect(savedRows()).toHaveCount(1);

  await byTestId(page, testIds.button(viewActions.refresh)).click();
  await expect(savedRows()).toHaveCount(1);
  await expect(savedRows()).toContainText(tag);

  await deleteSavedOwner(page);
});

/**
 * A derived tag relation owns nothing and is computed, so it offers no create,
 * no linking and no clear: refresh is its only control. Its content is not
 * asserted here, because which source a derived relation mirrors is a model
 * concern rather than a UI contract.
 */
test('offers no edits on a derived tag relation', async ({ page }) => {
  const owner = `TagDerivedOwner-${Date.now()}`;

  await openSavedOwner(page, owner);

  await expect(byTestId(page, testIds.table(savedDerivedComposition._id))).toHaveCount(1);
  for (const role of ['create', 'set', 'clear']) {
    await expect(byTestId(page, testIds.fieldRole(savedDerivedComposition._id, 'button', role))).toHaveCount(0);
  }
  await expect(byTestId(page, testIds.fieldRole(savedDerivedComposition._id, 'button', 'refresh'))).toHaveCount(1);

  await deleteSavedOwner(page);
});
