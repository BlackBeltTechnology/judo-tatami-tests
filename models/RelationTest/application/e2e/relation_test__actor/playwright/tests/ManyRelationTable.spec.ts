import { expect, test, type Page } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { TableHelper } from '../helpers/TableHelper';
import { byTestId, testIds } from '../helpers/TestIdHelper';
import {
  NavigationItems,
  TransferObjectATransferObject_Form,
  TransferObjectATransferObject_Table
} from '../helpers/visualElementIds/VisualElementIds';

/**
 * Engine-neutral coverage of a collection relation rendered as a table inside a
 * form. This is the canonical replacement for the add/clear parts of the legacy
 * `CrudActionsOnSingleAndManyRelationsTest`, which drove the same controls
 * through icon-glyph accessible names.
 *
 * The add selector is owned by a table rather than by a field, so it is not
 * addressed through a `field::…::selector` root: it opens the target's own table
 * page, whose modeled add and back buttons both engines emit identically.
 */

const api = new ApiHelper();
const tables = new TableHelper();

const listPage = TransferObjectATransferObject_Table;
const listTable = listPage.transferObject_Table.transferObject_Table;
const form = TransferObjectATransferObject_Form.transferObject_Form;
const many = form.manyAggregationAssociation;
const manyTableId = many._id;

/** The add selector lists the relation target's own table. */
const ADD_SELECTOR_TABLE = '_jAptxc7wEe27c5LD4UmIwA';
const addConfirm = `[data-testid*="${ADD_SELECTOR_TABLE}"][data-testid$="AddSelectorAddButton::add"]`;
const addCancel = `[data-testid*="${ADD_SELECTOR_TABLE}"][data-testid$="BackButton::back"]`;

async function openCreateForm(page: Page): Promise<void> {
  await page.goto('');
  await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.navigation(NavigationItems.transferObjectA.id)).click(),
    /transferObjectA\/~list$/
  );
  await byTestId(page, testIds.button(listTable.toolbarActions.create)).click();
  await expect(byTestId(page, testIds.input(form.field.id))).toHaveCount(1);
}

/**
 * Rows are counted through their canonical cells rather than their row roots:
 * a row's action buttons share the row prefix, so a root-only locator would
 * count controls as rows.
 */
function manyRows(page: Page) {
  return page.locator(
    `[data-testid^="${testIds.table(manyTableId)}::row::"][data-testid$="::cell::field"]`
  );
}

/** Adds the first offered target through the table-owned add selector. */
async function addFirstOfferedTarget(page: Page): Promise<void> {
  await byTestId(page, testIds.button(many.toolbarActions.add)).click();

  const offered = page.locator(
    `[data-testid^="table::${ADD_SELECTOR_TABLE}::row::"][data-testid$="::cell::field"]`
  );
  await offered.first().waitFor({ state: 'visible' });
  await offered.first().click();
  await page.locator(addConfirm).click();
  await expect(page.locator(addConfirm)).toHaveCount(0);
}

test('adds an existing target to a collection relation through the add selector', async ({ page }) => {
  await openCreateForm(page);

  await expect(byTestId(page, testIds.table(manyTableId))).toHaveCount(1);
  await expect(manyRows(page)).toHaveCount(0);

  await addFirstOfferedTarget(page);

  await expect(manyRows(page)).toHaveCount(1);
});

test('leaves the collection untouched when the add selector is dismissed', async ({ page }) => {
  await openCreateForm(page);

  await byTestId(page, testIds.button(many.toolbarActions.add)).click();
  const offered = page.locator(
    `[data-testid^="table::${ADD_SELECTOR_TABLE}::row::"][data-testid$="::cell::field"]`
  );
  await offered.first().waitFor({ state: 'visible' });
  await offered.first().click();
  await page.locator(addCancel).click();
  await expect(page.locator(addConfirm)).toHaveCount(0);

  await expect(manyRows(page)).toHaveCount(0);
});

/**
 * Clearing a collection that holds nothing cannot do anything, so the action is
 * only offered once the collection has content. Both engines now agree on that;
 * the runtime engine previously offered it on an empty collection.
 *
 * Clearing removes every element in one click, so both engines ask first through
 * the canonical `dialog::confirmation`. Unsetting a single relation deliberately
 * does not: it breaks one link and is reversible before saving.
 */
test('offers the clear action only while the collection has content', async ({ page }) => {
  await openCreateForm(page);

  const clear = byTestId(page, testIds.button(many.toolbarActions.clear));
  await expect(clear).toHaveCount(0);

  await addFirstOfferedTarget(page);
  await expect(manyRows(page)).toHaveCount(1);
  await expect(clear).toHaveCount(1);

  await clear.click();
  await byTestId(page, 'dialog::confirmation::confirm').click();

  await expect(manyRows(page)).toHaveCount(0);
  await expect(clear).toHaveCount(0);
});

test('exposes the same canonical collection toolbar controls on both engines', async ({ page }) => {
  await openCreateForm(page);

  for (const action of [many.toolbarActions.filter, many.toolbarActions.create, many.toolbarActions.add]) {
    await expect(byTestId(page, testIds.button(action))).toHaveCount(1);
  }

  // Bulk actions need a selection, so an untouched collection must not offer them.
  for (const action of [many.toolbarActions.bulkRemove, many.toolbarActions.bulkDelete]) {
    await expect(byTestId(page, testIds.button(action))).toHaveCount(0);
  }
});

/** A row added to the collection is addressable through the canonical grammar. */
test('addresses a collection row through its canonical cell', async ({ page }) => {
  await openCreateForm(page);
  await addFirstOfferedTarget(page);

  const cell = page
    .locator(`[data-testid^="${testIds.table(manyTableId)}::row::"][data-testid$="::cell::field"]`)
    .first();
  await expect(cell).toHaveCount(1);

  const value = (await cell.innerText()).trim();
  const rowId = await tables.resolveRenderedRowId(page, manyTableId, 'field', value);
  await expect(byTestId(page, rowId)).toHaveCount(1);
});
