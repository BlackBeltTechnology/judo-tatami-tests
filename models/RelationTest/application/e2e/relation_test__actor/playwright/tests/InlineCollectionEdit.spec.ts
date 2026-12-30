import { expect, test, type Page } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { FormHelper } from '../helpers/FormHelper';
import { TableHelper } from '../helpers/TableHelper';
import { byTestId, testIds, type RowId } from '../helpers/TestIdHelper';
import {
  NavigationItems,
  InlineEditTransferInlineEditTransfer_Form,
  InlineEditTransferInlineEditTransfer_Table
} from '../helpers/visualElementIds/VisualElementIds';

/**
 * Engine-neutral coverage of inline row editing inside a collection table.
 *
 * This is the canonical replacement for the legacy `InlineEditTest`, which
 * addressed the draft row through the fixed temp ID `inline-0` that only the
 * runtime produced, and drove its cells through positional grid helpers.
 *
 * A draft row's identity is generated per creation and differs by engine, so
 * it is always read back from the rendered row rather than assumed.
 *
 * Three inline-editing divergences are deliberately out of scope here, because
 * a shared spec must not branch on them:
 *   - React exposes `::action::save` and `::action::cancel` on the draft row,
 *     runtime exposes only `::action::remove`.
 *   - React renders a boolean cell through its own `bool-editor` field widget,
 *     runtime through a plain grid checkbox.
 *   - runtime allows several inline rows at once, React hides the inline create
 *     control while a row is open.
 *   - discarding a draft row diverges too: React puts its remove behind the row
 *     overflow, runtime keeps the row after remove.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const form = InlineEditTransferInlineEditTransfer_Form;
const tablePage = InlineEditTransferInlineEditTransfer_Table;
const listTable = tablePage.inlineEditTransfer_Table.inlineEditTransfer_Table;
const association = form.inlineEditTransfer_Form.manyAggregationAssociation;
const composition = form.inlineEditTransfer_Form.manyAggregationComposition;

function rowsOf(page: Page, tableId: string) {
  return tables.getColumnCells(page, tableId, 'stringAttr');
}

async function openCreateForm(page: Page): Promise<void> {
  await page.setViewportSize({ width: 1920, height: 1080 });
  await api.gotoWithWait(page);
  await byTestId(page, testIds.navigation(NavigationItems.inlineEditTransfer.id)).click();
  await byTestId(page, testIds.button(listTable.toolbarActions.create)).click();
  await expect(byTestId(page, testIds.input(form.inlineEditTransfer_Form.field.id))).toHaveCount(1);
}

/**
 * Starts an inline row and returns its rendered identity, read back from the
 * row the grid actually drew.
 */
async function startInlineRow(page: Page, relation: { _id: string; toolbarActions: { inlineCreate: unknown } }): Promise<RowId> {
  const rows = rowsOf(page, relation._id);
  const before = new Set(await rows.evaluateAll(cells => cells.map(cell => cell.getAttribute('data-testid'))));
  await byTestId(page, testIds.button(relation.toolbarActions.inlineCreate as never)).click();

  // The draft is the one row that was not rendered before; its position is
  // engine-specific, its identity is not.
  await expect(rows).toHaveCount(before.size + 1);
  for (const candidate of await rows.all()) {
    if (!before.has(await candidate.getAttribute('data-testid'))) {
      return tables.rowIdOfCell(relation._id, 'stringAttr', candidate);
    }
  }
  throw new Error('no canonical inline draft row rendered');
}

function cell(page: Page, rowId: RowId, column: string) {
  return byTestId(page, testIds.cellOf(rowId, column));
}

test('starts an inline row carrying the modeled default values', async ({ page }) => {
  await openCreateForm(page);
  const rowId = await startInlineRow(page, association);

  // The inline row opens in edit mode seeded from the create template, so the
  // modeled defaults are already present as editable values.
  await expect(cell(page, rowId, 'stringAttr').locator('input')).toHaveValue(/.+/);
  await expect(cell(page, rowId, 'intAttr').locator('input')).toHaveValue(/.+/);
  await expect(cell(page, rowId, 'booleanAttr')).toHaveCount(1);

  // Every modeled column is addressable on the draft row, including the
  // derived one, which is rendered but not seeded.
  for (const column of ['dateAttr', 'doubleAttr', 'emailAttr', 'timestampAttr', 'grade', 'stringAttributeDerived']) {
    await expect(cell(page, rowId, column)).toHaveCount(1);
  }
});

test('edits an inline row of a composition collection', async ({ page }) => {
  await openCreateForm(page);

  const rowId = await startInlineRow(page, composition);
  const value = `Inline-${Date.now()}`;
  await cell(page, rowId, 'stringAttr').locator('input').fill(value);
  await expect(cell(page, rowId, 'stringAttr').locator('input')).toHaveValue(value);

  // Editing one cell leaves the row's identity and its other cells intact.
  await expect(byTestId(page, testIds.cellOf(rowId, 'intAttr'))).toHaveCount(1);
});
