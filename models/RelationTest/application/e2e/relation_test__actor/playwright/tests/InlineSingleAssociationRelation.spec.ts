import { expect, test, type Page, type Response } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { FormHelper } from '../helpers/FormHelper';
import { TableHelper } from '../helpers/TableHelper';
import { byTestId, testIds } from '../helpers/TestIdHelper';
import {
  NavigationItems,
  InlineSingleAssociationsInlineSingleAssociations_Form,
  InlineSingleAssociationsInlineSingleAssociations_Table,
  InlineSingleAssociationsInlineSingleAssociations_View_Edit,
  TransferObjectBTransferObject_Form,
  TransferObjectDTransferObject_Form
} from '../helpers/visualElementIds/VisualElementIds';

/**
 * Engine-neutral coverage of setting a single relation through the canonical
 * selector overlay. The same file runs against the generated React template
 * actor and the model-driven runtime actor by pointing PLAYWRIGHT_BASE_URL at
 * the respective context path, so it carries no engine branch, no fallback
 * locator and no DOM-shape assumption.
 *
 * This replaces the relation-set part of the legacy InlineAssociationTableTest,
 * which addressed controls through icon-glyph accessible names instead of the
 * canonical contract.
 */

const api = new ApiHelper();
const tables = new TableHelper();
const forms = new FormHelper();

const tablePage = InlineSingleAssociationsInlineSingleAssociations_Table;
const table = tablePage.inlineSingleAssociations_Table.inlineSingleAssociations_Table;
const tableId = tablePage._id;

const form = InlineSingleAssociationsInlineSingleAssociations_Form.inlineSingleAssociations_Form;
const formActions = InlineSingleAssociationsInlineSingleAssociations_Form.actions;
const relation = form.singleOpAssAssB;
/** The model marks this relation required, so a valid create must set it too. */
const requiredRelation = form.singleReqAssAssB;
const view = InlineSingleAssociationsInlineSingleAssociations_View_Edit.inlineSingleAssociations_View_Edit;
const transferBForm = TransferObjectBTransferObject_Form.transferObject_Form;
const transferBFormActions = TransferObjectBTransferObject_Form.actions;
const transferDForm = TransferObjectDTransferObject_Form.transferObject_Form;
const transferDFormActions = TransferObjectDTransferObject_Form.actions;

const listResponse = /inlineSingleAssociations\/~list$/;
const createResponse = /inlineSingleAssociations\/~create$/;

/** Opens the list through its canonical navigation item. */
async function openList(page: Page): Promise<Response> {
  await page.goto('');
  return api.captureLastResponse(
    page,
    () => byTestId(page, testIds.navigation(NavigationItems.inlineSingleAssociations.id)).click(),
    listResponse
  );
}

async function refreshList(page: Page): Promise<Response> {
  return api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(table.toolbarActions.refresh)).click(),
    listResponse
  );
}

/**
 * The reloaded collection is only eventually consistent with an already
 * acknowledged create or delete, so the expectation polls the reload instead of
 * trusting a single response.
 */
async function expectListedCount(page: Page, value: string, count: number): Promise<void> {
  await expect(async () => {
    const listed = await refreshList(page);
    expect(await api.findTransfers(listed, 'name', value)).toHaveLength(count);
  }).toPass({ timeout: 20000 });
}

/**
 * Sets the relation through the canonical selector overlay: the field's own set
 * button opens it, a rendered row is chosen, and the overlay's confirm role
 * commits the choice. Rows are addressed through the selector table identity,
 * which both engines derive from the owning field.
 */
/**
 * The target a relation already points at stays visible in the selector but must
 * not be offerable again: its selection cell is rendered disabled. This is the
 * engine-neutral form of the legacy SelectedTargetTest "selected relation element
 * is disabled in the selector list" cases, which used icon-glyph locators.
 */
test('shows the linked target in the selector but refuses to offer it again', async ({ page }) => {
  const name = `Linked-${Date.now()}`;
  const chosen = await createOwner(page, name);
  await openSavedRecord(page, name);

  const fieldId = view.singleOpAssAssB.id;
  await expect(forms.getInput(page, fieldId)).toHaveValue(chosen);

  await byTestId(page, testIds.fieldRole(fieldId, 'dropdown')).click();
  await byTestId(page, testIds.fieldRole(fieldId, 'button', 'set')).click();
  await expect(byTestId(page, testIds.fieldRole(fieldId, 'selector'))).toHaveCount(1);

  const linkedRowId = await tables.resolveRenderedRowId(page, fieldId, 'field', chosen);
  const linkedSelection = byTestId(page, `${linkedRowId}::cell::__check__`);
  await expect(linkedSelection, 'the linked target keeps its selection cell').toHaveCount(1);
  expect(
    await linkedSelection.locator('input[type="checkbox"]').evaluate((input) => (input as HTMLInputElement).disabled),
    'the linked target cannot be chosen again'
  ).toBe(true);

  await byTestId(page, testIds.fieldRole(fieldId, 'selector', 'cancel')).click();
  await expect(byTestId(page, testIds.fieldRole(fieldId, 'selector'))).toHaveCount(0);

  await openList(page);
  await deleteListedRecord(page, name);
});

async function createRelationFromSelector(page: Page, fieldId: string, value: string): Promise<void> {
  const overflow = byTestId(page, testIds.fieldRole(fieldId, 'dropdown'));
  if ((await overflow.count()) > 0) {
    await overflow.click();
  }
  await byTestId(page, testIds.fieldRole(fieldId, 'button', 'set')).click();
  await byTestId(page, testIds.fieldRole(fieldId, 'selector', 'create')).click();
  await forms.setValue(page, transferBForm.field.id, value);
  await byTestId(page, testIds.button(transferBFormActions.create)).click();
  await expect(forms.getInput(page, fieldId)).toHaveValue(value);
}

async function setRelationFromSelector(page: Page, fieldId: string): Promise<string> {
  // An empty relation offers its set action directly; a populated one collapses
  // it behind the overflow trigger. Both engines agree on both shapes.
  const overflow = byTestId(page, testIds.fieldRole(fieldId, 'dropdown'));
  if ((await overflow.count()) > 0) {
    await overflow.click();
  }
  await byTestId(page, testIds.fieldRole(fieldId, 'button', 'set')).click();

  const selector = byTestId(page, testIds.fieldRole(fieldId, 'selector'));
  await expect(selector).toHaveCount(1);
  await expect(byTestId(page, testIds.fieldRole(fieldId, 'selector', 'title'))).toHaveCount(1);

  // The offered row is addressed through its canonical cell, the same grammar a
  // list page uses, so the chosen target is known rather than positional.
  const cell = page
    .locator(`[data-testid^="${testIds.table(fieldId)}::row::"][data-testid$="::cell::field"]`)
    .first();
  await cell.waitFor({ state: 'visible' });
  const value = (await cell.innerText()).trim();
  const rowId = await tables.resolveRenderedRowId(page, fieldId, 'field', value);
  await byTestId(page, rowId).click();

  await byTestId(page, testIds.fieldRole(fieldId, 'selector', 'confirm')).click();
  await expect(selector).toHaveCount(0);
  return value;
}

/**
 * Creates a valid owner: both modelled association relations set and a name,
 * then waits until the reloaded collection reports it. Returns the value the
 * optional relation was set to.
 */
async function createOwner(page: Page, name: string): Promise<string> {
  await openList(page);
  await byTestId(page, testIds.button(table.toolbarActions.create)).click();

  const chosen = await setRelationFromSelector(page, relation.id);
  await setRelationFromSelector(page, requiredRelation.id);
  await forms.setValue(page, form.name.id, name);

  const created = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(formActions.create)).click(),
    createResponse
  );
  expect(created.status()).toBe(200);
  await expectListedCount(page, name, 1);
  return chosen;
}

/** Opens a listed record through its canonical modelled view row action. */
async function openSavedRecord(page: Page, name: string): Promise<void> {
  let rowId = await tables.resolveRenderedRowId(page, tableId, 'name', name);
  await expect(async () => {
    rowId = await tables.resolveRenderedRowId(page, tableId, 'name', name);
    const overflow = byTestId(page, `${rowId}::action::overflow`);
    if ((await overflow.count()) > 0) {
      await overflow.click();
      rowId = await tables.resolveRenderedRowId(page, tableId, 'name', name);
    }
  }).toPass({ timeout: 10_000 });
  await byTestId(page, `${rowId}::action::view`).click();
}

/** Removes a listed record through its canonical row action and confirmation. */
async function deleteListedRecord(page: Page, name: string): Promise<void> {
  await openList(page);
  const rowId = await tables.resolveRenderedRowId(page, tableId, 'name', name);
  await byTestId(page, `${rowId}::action::delete`).click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();
  await expectListedCount(page, name, 0);
}

test('sets a single relation through the canonical selector overlay', async ({ page }) => {
  const name = `Relation-${Date.now()}`;

  await openList(page);
  await byTestId(page, testIds.button(table.toolbarActions.create)).click();

  const relationInput = forms.getInput(page, relation.id);
  await expect(relationInput).toHaveCount(1);
  await expect(relationInput).toHaveValue('');

  const chosen = await setRelationFromSelector(page, relation.id);
  await expect(relationInput).toHaveValue(chosen);

  await setRelationFromSelector(page, requiredRelation.id);
  await expect(forms.getInput(page, requiredRelation.id)).not.toHaveValue('');

  await forms.setValue(page, form.name.id, name);
  const created = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(formActions.create)).click(),
    createResponse
  );
  expect(created.status()).toBe(200);

  await expectListedCount(page, name, 1);

  const rowId = await tables.resolveRenderedRowId(page, tableId, 'name', name);
  await byTestId(page, `${rowId}::action::delete`).click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();

  await expectListedCount(page, name, 0);
});

test('rejects create when the required single relation is unset', async ({ page }) => {
  await openList(page);
  await byTestId(page, testIds.button(table.toolbarActions.create)).click();

  await setRelationFromSelector(page, relation.id);
  await forms.setValue(page, form.name.id, `MissingRequired-${Date.now()}`);

  const response = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(formActions.create)).click(),
    createResponse
  );

  expect(response.status()).toBe(400);
  await expect(byTestId(page, testIds.button(formActions.create))).toBeVisible();
});

/**
 * The derived relation mirrors the association the model derives it from. That
 * mirroring is only observable once the record is persisted, because a form
 * draft carries no derived value yet on either engine, so this opens the saved
 * record through its canonical row action instead of asserting on the draft.
 */
test('mirrors the association into its derived relation on the saved record', async ({ page }) => {
  const name = `Derived-${Date.now()}`;

  const chosen = await createOwner(page, name);
  await openSavedRecord(page, name);

  await expect(forms.getInput(page, view.singleOpAssAssB.id)).toHaveValue(chosen);
  await expect(forms.getInput(page, view.singleDerivedAssAssB.id)).toHaveValue(chosen);

  await deleteListedRecord(page, name);
});

/**
 * The relation of a saved record can be broken, re-established, and deleted from the view
 * page, and the derived relation follows each move. This is the persisted
 * counterpart of the draft-side selector coverage above, and it uses only the
 * action roles both engines expose on the field.
 */
test('unsets and re-sets the relation of a saved record', async ({ page }) => {
  const name = `Relink-${Date.now()}`;

  const chosen = await createOwner(page, name);
  await openSavedRecord(page, name);
  await expect(forms.getInput(page, view.singleOpAssAssB.id)).toHaveValue(chosen);

  await byTestId(page, testIds.fieldRole(view.singleOpAssAssB.id, 'dropdown')).click();
  await byTestId(page, testIds.fieldRole(view.singleOpAssAssB.id, 'button', 'unset')).click();

  await expect(forms.getInput(page, view.singleOpAssAssB.id)).toHaveValue('');
  await expect(forms.getInput(page, view.singleDerivedAssAssB.id)).toHaveValue('');

  // The target that gets deleted below must belong to this record alone: an
  // offered row may still be referenced by another record, and the server
  // rightly refuses to delete a target that is still in use.
  const reselected = `Relinked-${Date.now()}`;
  await createRelationFromSelector(page, view.singleOpAssAssB.id, reselected);
  await expect(forms.getInput(page, view.singleDerivedAssAssB.id)).toHaveValue(reselected);

  await byTestId(page, testIds.fieldRole(view.singleOpAssAssB.id, 'dropdown')).click();
  await byTestId(page, testIds.fieldRole(view.singleOpAssAssB.id, 'button', 'delete')).click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();
  await expect(forms.getInput(page, view.singleOpAssAssB.id)).toHaveValue('');
  await expect(forms.getInput(page, view.singleDerivedAssAssB.id)).toHaveValue('');

  await deleteListedRecord(page, name);
});

test('creates a replacement target from the required relation selector', async ({ page }) => {
  const name = `SelectorCreate-${Date.now()}`;
  const replacement = `Replacement-${Date.now()}`;

  await createOwner(page, name);
  await openSavedRecord(page, name);

  await byTestId(page, testIds.fieldRole(view.singleReqAssAssB.id, 'dropdown')).click();
  await byTestId(page, testIds.fieldRole(view.singleReqAssAssB.id, 'button', 'set')).click();
  await byTestId(page, testIds.fieldRole(view.singleReqAssAssB.id, 'selector', 'create')).click();
  await forms.setValue(page, transferBForm.field.id, replacement);
  await byTestId(page, testIds.button(transferBFormActions.create)).click();

  await expect(forms.getInput(page, view.singleReqAssAssB.id)).toHaveValue(replacement);
  await deleteListedRecord(page, name);
});

test('creates and deletes an optional composition on a saved record', async ({ page }) => {
  const name = `Composition-${Date.now()}`;
  const compositionName = `Part-${Date.now()}`;

  await createOwner(page, name);
  await openSavedRecord(page, name);

  await byTestId(page, testIds.fieldRole(view.singleOpCompAssD.id, 'button', 'create')).click();
  await forms.setValue(page, transferDForm.field.id, compositionName);
  const created = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(transferDFormActions.create)).click(),
    /~(create|get)$/,
  );
  expect(created.status()).toBe(200);
  await expect(forms.getInput(page, view.singleOpCompAssD.id)).toHaveValue(compositionName);
  await expect(forms.getInput(page, view.singleDerivedCompAssB.id)).toHaveValue(compositionName);

  await byTestId(page, testIds.fieldRole(view.singleOpCompAssD.id, 'dropdown')).click();
  await byTestId(page, testIds.fieldRole(view.singleOpCompAssD.id, 'button', 'delete')).click();
  await byTestId(page, testIds.dialogConfirm('confirmation')).click();
  await expect(forms.getInput(page, view.singleOpCompAssD.id)).toHaveValue('');
  await expect(forms.getInput(page, view.singleDerivedCompAssB.id)).toHaveValue('');

  await deleteListedRecord(page, name);
});

/**
 * Once a relation holds a value both engines collapse its actions behind the
 * canonical overflow trigger, and the revealed menu items carry the same action
 * roles. Addressing the trigger by role rather than by glyph is what makes this
 * flow engine-neutral.
 *
 * Unsetting breaks one link and is reversible before saving, so it runs without
 * asking. Confirmation for it is a modelling decision, expressed by the action's
 * `confirmationType`, whose default is NONE; clearing a whole collection is the
 * action that always asks.
 */
test('collapses relation actions behind the canonical overflow trigger', async ({ page }) => {
  await openList(page);
  await byTestId(page, testIds.button(table.toolbarActions.create)).click();

  const relationInput = forms.getInput(page, relation.id);
  await expect(relationInput).toHaveCount(1);

  await setRelationFromSelector(page, relation.id);
  await expect(relationInput).not.toHaveValue('');

  const overflow = byTestId(page, testIds.fieldRole(relation.id, 'dropdown'));
  await expect(overflow).toHaveCount(1);
  await overflow.click();

  await expect(byTestId(page, testIds.fieldRole(relation.id, 'menu'))).toHaveCount(1);
  await expect(byTestId(page, testIds.fieldRole(relation.id, 'button', 'set'))).toHaveCount(1);
  const unset = byTestId(page, testIds.fieldRole(relation.id, 'button', 'unset'));
  await expect(unset).toHaveCount(1);

  await unset.click();

  await expect(byTestId(page, 'dialog::confirmation')).toHaveCount(0);
  await expect(relationInput).toHaveValue('');
});

test('exposes the same canonical selector roles on both engines', async ({ page }) => {
  await openList(page);
  await byTestId(page, testIds.button(table.toolbarActions.create)).click();

  await byTestId(page, testIds.fieldRole(relation.id, 'button', 'set')).click();

  for (const roles of [['selector'], ['selector', 'title'], ['selector', 'cancel'], ['selector', 'confirm']]) {
    await expect(byTestId(page, testIds.fieldRole(relation.id, ...roles))).toHaveCount(1);
  }

  await byTestId(page, testIds.fieldRole(relation.id, 'selector', 'cancel')).click();
  await expect(byTestId(page, testIds.fieldRole(relation.id, 'selector'))).toHaveCount(0);
});
