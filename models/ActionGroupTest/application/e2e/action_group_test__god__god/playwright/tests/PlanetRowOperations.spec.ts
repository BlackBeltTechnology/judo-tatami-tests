import { expect, test, type Page } from "@playwright/test";
import { ApiHelper } from "../helpers/ApiHelper";
import { FormHelper } from "../helpers/FormHelper";
import { preparePlanets } from "../helpers/GalaxyFlows";
import { TableHelper } from "../helpers/TableHelper";
import { byTestId, testIds } from "../helpers/TestIdHelper";
import {
 NavigationItems,
 ViewCreatureTable,
 ViewCreatureTemplateForm,
 ViewMessageTable,
 ViewMessageView,
 ViewPlanetView,
 ViewSignTable,
} from "../helpers/visualElementIds/VisualElementIds";

/**
 * Covers the creature row operations `hateGod`/`loveGod` (mapped output shown
 * on a Message view page, left through its Back control) and `talkToGod`
 * (mapped input chosen in a Message selector), invoked both from the planet's
 * creatures table and from the Creatures access table.
 *
 * Migrated from the legacy spec, which opened the row menu through an icon
 * glyph ('󰍝') and picked operations and rows by their rendered text. Rows,
 * row operations, the output field and every control are addressed through
 * their generated ids here.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const planetCreatures = ViewPlanetView.view.group_2.right.creatures;
const creatureList = ViewCreatureTable.table.table;
const creatureForm = ViewCreatureTemplateForm.form;
const signs = creatureForm.signs;
const messageTable = ViewMessageTable.table.table;
const messageField = ViewMessageView.view.message.id;

/** The id of the rendered row whose `column` cell is exactly `value`. */
async function exactRowId(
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
 * Creates a creature on the open planet through the `createCreature` table
 * operation, giving it the seeded "burning bush" sign through the add selector.
 */
async function createCreature(page: Page, name: string): Promise<void> {
 await byTestId(page, testIds.button(ViewPlanetView.actions.createLife)).click();
 await byTestId(
  page,
  testIds.button(planetCreatures.toolbarActions.createCreature),
 ).click();
 await forms.setValue(page, creatureForm.name.id, name);
 await forms.setValue(page, creatureForm.id.id, String(Date.now() % 1_000_000));

 // The sign selector lists signs through the Sign table.
 await byTestId(page, testIds.button(signs.toolbarActions.add)).click();
 const signRow = await exactRowId(
  page,
  ViewSignTable.table.table._id,
  "sign",
  "burning bush",
 );
 await byTestId(page, `${signRow}::cell::__check__`)
  .locator('input[type="checkbox"]')
  .check();
 await byTestId(page, testIds.button(ViewSignTable.actions.add)).click();
 await expect(
  byTestId(page, testIds.table(signs._id)).locator('[data-testid$="::cell::sign"]'),
 ).toHaveText(["burning bush"]);

 await byTestId(
  page,
  testIds.button(ViewCreatureTemplateForm.actions.operationFormCallButton),
 ).click();
 await expect(forms.getInput(page, creatureForm.name.id)).toHaveCount(0);
}

/** Runs a modeled row operation on the creature's row. */
async function runRowOperation(
 page: Page,
 tableId: string,
 creature: string,
 operation: string,
): Promise<void> {
 await expect(async () => {
  const rowId = await tables.resolveRenderedRowId(page, tableId, "name", creature);
  const overflow = byTestId(page, `${rowId}::action::overflow`);
  if ((await overflow.count()) > 0) {
   await overflow.click({ timeout: 2_000 });
  }
  await byTestId(page, `${rowId}::action::${operation}`).click({
   timeout: 2_000,
  });
 }).toPass({ timeout: 15_000 });
}

/**
 * Runs `hateGod` and `loveGod`; each opens the operation's output on a Message
 * view page, whose Back returns to the table the operation was invoked from.
 */
async function expectMappedOutputs(
 page: Page,
 tableId: string,
 creature: string,
): Promise<void> {
 for (const [operation, message] of [
  ["hateGod", "I hate you, God!"],
  ["loveGod", "I love you, God!"],
 ]) {
  await runRowOperation(page, tableId, creature, operation);
  await expect(byTestId(page, testIds.field(messageField))).toHaveText(message);
  await byTestId(page, testIds.button(ViewMessageView.actions.back)).click();
  await expect(byTestId(page, testIds.field(messageField))).toHaveCount(0);
  await expect(byTestId(page, testIds.table(tableId))).toHaveCount(1);
 }
}

/** Runs `talkToGod` with the seeded "Message1" chosen in its input selector. */
async function talkToGod(
 page: Page,
 tableId: string,
 creature: string,
 submit: Parameters<typeof testIds.button>[0],
): Promise<void> {
 await runRowOperation(page, tableId, creature, "talkToGod");
 const rowId = await exactRowId(page, messageTable._id, "message", "Message1");
 await byTestId(page, `${rowId}::cell::__check__`)
  .locator('input[type="checkbox"]')
  .check();
 const response = await api.captureLastResponse(
  page,
  () => byTestId(page, testIds.button(submit)).click(),
  /talkToGod$/,
 );
 expect(response.ok()).toBe(true);
 await expect(byTestId(page, testIds.button(submit))).toHaveCount(0);
}

/** Prepares a planet with a fresh creature and returns that creature's name. */
async function prepareCreature(page: Page): Promise<string> {
 const name = `RowOps-${Date.now()}`;
 const creature = `${name}-creature`;
 await preparePlanets(page, name, [`${name}-planet`]);
 await createCreature(page, creature);
 return creature;
}

/** Opens the Creatures access table filtered down to `creature`. */
async function openCreatureList(page: Page, creature: string): Promise<void> {
 await byTestId(page, testIds.navigation(NavigationItems.creatures.id)).click();
 await tables.applyFilter(
  page,
  api,
  creatureList._id,
  byTestId(page, testIds.button(creatureList.toolbarActions.filter)),
  creature,
  { column: "name" },
 );
 await expect(tables.getRows(page, creatureList._id)).toHaveCount(1);
}

test("row operations with mapped output on the planet view (hateGod, loveGod)", async ({
 page,
}) => {
 const creature = await prepareCreature(page);
 await expectMappedOutputs(page, planetCreatures._id, creature);
});

test("row operation with mapped input on the planet view (talkToGod)", async ({
 page,
}) => {
 const creature = await prepareCreature(page);
 await talkToGod(
  page,
  planetCreatures._id,
  creature,
  ViewMessageTable.actions.viewPlanetViewGroup_2RightCreaturesTalkToGodCallOperation,
 );
});

test("row operations with mapped output on the Creatures table (hateGod, loveGod)", async ({
 page,
}) => {
 const creature = await prepareCreature(page);
 await openCreatureList(page, creature);
 await expectMappedOutputs(page, creatureList._id, creature);
});

test("row operation with mapped input on the Creatures table (talkToGod)", async ({
 page,
}) => {
 const creature = await prepareCreature(page);
 await openCreatureList(page, creature);
 await talkToGod(
  page,
  creatureList._id,
  creature,
  ViewMessageTable.actions.viewCreatureTableTalkToGodCallOperation,
 );
});
