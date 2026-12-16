import { expect, type Locator, type Page } from "@playwright/test";
import { ApiHelper } from "./ApiHelper.js";
import { FormHelper } from "./FormHelper.js";
import { TableHelper } from "./TableHelper.js";
import { byTestId, testIds, type RowId } from "./TestIdHelper.js";

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

/**
 * Row-level affordances shared by every table in this actor.
 *
 * Row actions collapse into an overflow menu whenever the table is narrower
 * than its action set, so the menu is opened first when it is present. That is
 * a rendering decision the specs must not encode either way.
 */
async function openRowActions(page: Page, rowId: RowId): Promise<void> {
 const overflow = byTestId(page, testIds.rowActionOf(rowId, "overflow"));
 if (await overflow.count()) {
  await overflow.click();
 }
}

/**
 * Scrolls a row's actions into the rendered viewport.
 *
 * The grid virtualizes columns, so on a table wide enough to overflow, the
 * trailing action column is not merely off-screen but absent from the DOM —
 * asking for a row action there finds nothing and looks exactly like a table
 * that has no actions at all. Scrolling right materializes them.
 *
 * The scroller is found from the row upwards: the nearest horizontally
 * overflowing ancestor of the row is the one that holds its columns, while
 * searching down from the table root can hit a toolbar first.
 */
async function revealRowActions(
 page: Page,
 rowId: RowId,
 maxScrolls = 20,
): Promise<void> {
 const actions = tables.getRowActions(page, rowId);
 if (await actions.count()) return;

 const row = byTestId(page, testIds.rowOf(rowId));
 for (let attempt = 0; attempt < maxScrolls; attempt += 1) {
  const moved = await row.evaluate((element) => {
   let scrollable = element.parentElement;
   while (scrollable && scrollable.scrollWidth <= scrollable.clientWidth) {
    scrollable = scrollable.parentElement;
   }
   if (!scrollable) return false;
   const before = scrollable.scrollLeft;
   scrollable.scrollLeft += 250;
   return scrollable.scrollLeft !== before;
  });
  if (await actions.count()) return;
  if (!moved) break;
 }
}

/**
 * Resolves the row carrying `value` in `column` and returns its canonical id.
 *
 * Row identities are re-signed by every list response, so the id is read back
 * from the current rendering rather than carried over from an earlier one.
 */
export function resolveRow(
 page: Page,
 tableId: string,
 column: string,
 value: string,
): Promise<RowId> {
 return tables.resolveRenderedRowId(page, tableId, column, value);
}

/** Opens a row's view page through its modeled view action. */
export async function openRow(
 page: Page,
 tableId: string,
 column: string,
 value: string,
): Promise<void> {
 const rowId = await resolveRow(page, tableId, column, value);
 await revealRowActions(page, rowId);
 await openRowActions(page, rowId);
 await byTestId(page, testIds.rowActionOf(rowId, "view")).click();
}

/**
 * Invokes a modeled operation from a row, awaiting the request it issues.
 *
 * `action` is the modeled operation name. Operation action types are not
 * unique within a row — one row commonly launches several operations that all
 * report the same action type — so the runtime names their roles after the
 * operation itself. Addressing them by action type instead would silently pick
 * whichever one happens to render first.
 */
export async function invokeRowOperation(
 page: Page,
 tableId: string,
 column: string,
 value: string,
 action: string,
 responsePattern: RegExp,
): Promise<void> {
 // A refresh still in flight re-mounts the rows under the pointer, so the
 // row is resolved only once the table has finished loading.
 await expect(byTestId(page, testIds.tableLoading(tableId))).toHaveCount(0);
 const rowId = await resolveRow(page, tableId, column, value);
 await revealRowActions(page, rowId);
 await openRowActions(page, rowId);
 const button = byTestId(page, testIds.rowActionOf(rowId, action));
 await expect(
  button,
  `row action ${action} resolves to exactly one element`,
 ).toHaveCount(1);
 await api.triggerAndWaitWithRegex(page, button, responsePattern);
}

/** Navigates to a top-level list and waits for it to load. */
export async function openList(
 page: Page,
 navigationItemId: string,
): Promise<void> {
 await api.gotoWithWait(page);
 await api.triggerAndWaitWithRegex(
  page,
  byTestId(page, testIds.navigation(navigationItemId)),
  /.*~list$/,
 );
}

/**
 * Creates a record whose identity is a single name attribute, through the
 * table's modeled create page.
 */
export async function createNamedRecord(
 page: Page,
 createButton: Locator,
 nameFieldId: string,
 submitButton: Locator,
 name: string,
): Promise<void> {
 await api.triggerAndWaitWithRegex(page, createButton, /.*~template$/);
 await forms.setValue(page, nameFieldId, name);
 await api.triggerAndWaitWithRegex(page, submitButton, /.*~list$/);
}

/**
 * Narrows a table to the single row carrying `value` and asserts that it is
 * alone, so every later lookup addresses an unambiguous row.
 */
export async function filterToSingleRow(
 page: Page,
 tableId: string,
 filterButton: Locator,
 column: string,
 value: string,
): Promise<void> {
 await tables.applyFilter(page, api, tableId, filterButton, value, { column });
 await expect(tables.getRows(page, tableId)).toHaveCount(1);
}
