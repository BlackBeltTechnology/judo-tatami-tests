import { expect, type Page } from "@playwright/test";
import { FormHelper } from "./FormHelper";
import { TableHelper } from "./TableHelper";
import { byTestId, testIds } from "./TestIdHelper";

/**
 * Flows shared by every spec that composes records into a relation table.
 *
 * These were extracted from `StarPlanetComposition` once a second spec needed
 * the same galaxy/star/planet build-up, so the two specs stage and save records
 * through one implementation rather than two copies of it.
 */

const forms = new FormHelper();
const tables = new TableHelper();

type ButtonInput = Parameters<typeof testIds.button>[0];

/**
 * Saves the record the given update button belongs to. Creating into a
 * composition collection stages a `temp::` row on the owner rather than
 * persisting it, so the owner's own save is what commits the composition.
 */
export async function saveOwner(
 page: Page,
 updateButton: ButtonInput,
): Promise<void> {
 const update = byTestId(page, testIds.button(updateButton));
 await expect(update).toBeEnabled();
 await update.click();
 await expect(update).toHaveCount(0);
}

/** Closes an open view dialog through its Back control. */
export async function closeDialog(
 page: Page,
 backButton: ButtonInput,
): Promise<void> {
 const back = byTestId(page, testIds.button(backButton));
 await back.click();
 await expect(back).toHaveCount(0);
}

/** Saves the owner only when it is dirty; a clean owner offers no update. */
export async function saveOwnerIfDirty(
 page: Page,
 updateButton: ButtonInput,
): Promise<void> {
 const update = byTestId(page, testIds.button(updateButton));
 if ((await update.count()) > 0) {
  await update.click();
  await expect(update).toHaveCount(0);
 }
}

/**
 * Asserts the table holds a row whose `name` cell carries `value`, resolved
 * through the row's own canonical id rather than a positional lookup.
 */
export async function expectNamedRow(
 page: Page,
 tableId: string,
 value: string,
): Promise<void> {
 const rowId = await tables.resolveRenderedRowId(page, tableId, "name", value);
 await expect(byTestId(page, testIds.cellOf(rowId, "name"))).toContainText(value);
}

/** Creates a record in a relation table through that table's own create form. */
export async function createInTable(
 page: Page,
 tableId: string,
 createButton: ButtonInput,
 fieldId: string,
 submitButton: ButtonInput,
 name: string,
): Promise<void> {
 await byTestId(page, testIds.button(createButton)).click();
 await expect(byTestId(page, testIds.field(fieldId))).toHaveCount(1);
 await forms.setValue(page, fieldId, name);
 await byTestId(page, testIds.button(submitButton)).click();
 await expect(byTestId(page, testIds.field(fieldId))).toHaveCount(0);
 await expect(byTestId(page, testIds.table(tableId))).toHaveCount(1);
}

/**
 * Runs a row action. Actions beyond the inline ones sit in the row's overflow
 * menu, which is opened only when the action is not rendered directly. The row
 * id is resolved inside the retry because a table that re-reads itself
 * invalidates an id captured just before.
 */
export async function rowAction(
 page: Page,
 tableId: string,
 value: string,
 action: string,
): Promise<void> {
 await expect(async () => {
  const rowId = await tables.resolveRenderedRowId(page, tableId, "name", value);
  const direct = byTestId(page, testIds.rowActionOf(rowId, action));
  if ((await direct.count()) === 0) {
   await byTestId(page, testIds.rowActionOf(rowId, "overflow")).click({ timeout: 2_000 });
  }
  await direct.click({ timeout: 2_000 });
 }).toPass({ timeout: 15_000 });
}

/** Accepts the shared confirmation dialog and waits until it closes. */
export async function confirmDialog(page: Page): Promise<void> {
 const confirm = byTestId(page, testIds.dialogConfirm("confirmation"));
 await confirm.click();
 await expect(confirm).toHaveCount(0);
}
