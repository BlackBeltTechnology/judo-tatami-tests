import { expect, type Page } from "@playwright/test";
import { ApiHelper } from "./ApiHelper";
import { FormHelper } from "./FormHelper";
import { TableHelper } from "./TableHelper";
import { byTestId, testIds } from "./TestIdHelper";
import {
 ViewCreatureTemplateForm,
 ViewPlanetView,
 ViewSignTable,
} from "./visualElementIds/VisualElementIds";

/**
 * Creature flows on the Planet view shared by the planet operation specs:
 * `createLife` enables the `createCreature` operation, whose input form takes
 * the creature's attributes and a set of signs chosen in an add selector.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

export const planetCreatures = ViewPlanetView.view.group_2.right.creatures;
export const creatureForm = ViewCreatureTemplateForm.form;
const signTable = ViewSignTable.table.table;
const submitCreature = ViewCreatureTemplateForm.actions.operationFormCallButton;

/** The id of the rendered row whose `column` cell is exactly `value`. */
export async function exactRowId(
 page: Page,
 tableId: string,
 column: string,
 value: string,
): Promise<string> {
 const suffix = `::cell::${column}`;
 const cell = byTestId(page, testIds.table(tableId))
  .locator(`[data-testid*="::row::"][data-testid$="${suffix}"]`)
  .filter({ hasText: new RegExp(`^${value}$`) });
 const id = await cell.getAttribute("data-testid");
 if (!id) {
  throw new Error(`no canonical ${column} cell rendered for value ${value}`);
 }
 return id.slice(0, -suffix.length);
}

/**
 * Checks the selection box of the row whose `column` cell is exactly `value`.
 * The id is resolved inside the retry: a selector that re-reads while it
 * loads re-signs its rows and detaches the box resolved just before.
 */
export async function checkExactRow(
 page: Page,
 tableId: string,
 column: string,
 value: string,
): Promise<void> {
 await expect(async () => {
  const rowId = await exactRowId(page, tableId, column, value);
  await byTestId(page, `${rowId}::cell::__check__`)
   .locator('input[type="checkbox"]')
   .check({ timeout: 2_000 });
 }).toPass({ timeout: 15_000 });
}

/** The rendered `sign` cells of the creature form's Signs table. */
export function signCells(page: Page) {
 return byTestId(page, testIds.table(creatureForm.signs._id)).locator(
  '[data-testid*="::row::"][data-testid$="::cell::sign"]',
 );
}

/**
 * Adds the named seeded signs to the open creature form through its add
 * selector. The selector pages at ten rows and other specs add signs, so it is
 * narrowed by the signs' common prefix before they are checked.
 */
export async function addSigns(page: Page, signs: string[]): Promise<void> {
 await byTestId(page, testIds.button(creatureForm.signs.toolbarActions.add)).click();
 await tables.applyFilter(
  page,
  api,
  signTable._id,
  byTestId(page, testIds.button(signTable.toolbarActions.filter)),
  signs.reduce((a, b) => (b.startsWith(a) ? a : a.startsWith(b) ? b : a)),
  { column: "sign" },
 );
 for (const sign of signs) {
  await checkExactRow(page, signTable._id, "sign", sign);
 }
 const add = byTestId(page, testIds.button(ViewSignTable.actions.add));
 await add.click();
 await expect(add).toHaveCount(0);
}

/** Opens the `createCreature` input form, running `createLife` first. */
export async function openCreateCreature(page: Page): Promise<void> {
 await byTestId(page, testIds.button(ViewPlanetView.actions.createLife)).click();
 await byTestId(
  page,
  testIds.button(planetCreatures.toolbarActions.createCreature),
 ).click();
 await expect(forms.getInput(page, creatureForm.name.id)).toHaveCount(1);
}

/** Submits the open creature form and waits until it closes. */
export async function submitCreatureForm(page: Page): Promise<void> {
 await byTestId(page, testIds.button(submitCreature)).click();
 await expect(forms.getInput(page, creatureForm.name.id)).toHaveCount(0);
}

/**
 * Creates a creature on the open planet with the given id and the seeded
 * "burning bush" sign, and waits until it is listed on the planet.
 */
export async function createCreature(
 page: Page,
 name: string,
 id: number,
): Promise<void> {
 await openCreateCreature(page);
 await forms.setValue(page, creatureForm.name.id, name);
 await forms.setValue(page, creatureForm.id.id, String(id));
 await addSigns(page, ["burning bush"]);
 await expect(signCells(page)).toHaveText(["burning bush"]);
 await submitCreatureForm(page);
 await expect(tables.getRows(page, planetCreatures._id)).toHaveCount(1);
 await tables.resolveRenderedRowId(page, planetCreatures._id, "name", name);
}
