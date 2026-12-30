import { expect, test, type Page } from "@playwright/test";
import { ApiHelper } from "../helpers/ApiHelper";
import {
 addSigns,
 creatureForm,
 exactRowId,
 openCreateCreature,
 planetCreatures,
 signCells,
 submitCreatureForm,
} from "../helpers/CreatureFlows";
import { FormHelper } from "../helpers/FormHelper";
import { clickRow, preparePlanets, selectRenderedRows } from "../helpers/GalaxyFlows";
import { confirmDialog } from "../helpers/RecordFlows";
import { TableHelper } from "../helpers/TableHelper";
import { byTestId, testIds } from "../helpers/TestIdHelper";
import {
 NavigationItems,
 ViewCreatureTable,
 ViewCreatureTemplateForm,
 ViewCreatureView,
} from "../helpers/visualElementIds/VisualElementIds";

/**
 * Covers the `createCreature` operation's input form (a transient
 * CreatureTemplate): backend defaults, required-attribute validation, the
 * transient Signs table (row remove, add selector, bulk remove) and the
 * created creature showing up afterwards.
 *
 * Migrated from the legacy spec, which reached the form through labels and
 * icon glyphs and the signs through `Select row <text>` row names. Fields,
 * rows and every control are addressed through their generated ids here.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const signs = creatureForm.signs;
const creatureView = ViewCreatureView.view;
const creatureList = ViewCreatureTable.table.table;

/** Opens the seeded Earth planet through its navigation item. */
async function openEarth(page: Page): Promise<void> {
 await page.setViewportSize({ width: 1920, height: 1080 });
 await api.gotoWithWait(page);
 await byTestId(page, testIds.navigation(NavigationItems.earth.id)).click();
 await expect(byTestId(page, testIds.table(planetCreatures._id))).toHaveCount(1);
}

/** Opens the `createCreature` form on Earth, whose template the backend fills. */
async function openEarthCreateCreature(page: Page): Promise<void> {
 await openEarth(page);
 await byTestId(
  page,
  testIds.button(planetCreatures.toolbarActions.createCreature),
 ).click();
 await expect(forms.getInput(page, creatureForm.name.id)).toHaveCount(1);
}

/** Removes one sign through its row's remove action. */
async function removeSignRow(page: Page, sign: string): Promise<void> {
 const rowId = await exactRowId(page, signs._id, "sign", sign);
 const remove = byTestId(page, testIds.rowActionOf(rowId, "remove"));
 if ((await remove.count()) === 0) {
  await byTestId(page, testIds.rowActionOf(rowId, "overflow")).click();
 }
 await remove.click();
}

/** Selects one sign row of the form's Signs table. */
async function selectSign(page: Page, sign: string): Promise<void> {
 const rowId = await exactRowId(page, signs._id, "sign", sign);
 await byTestId(page, testIds.selectionOf(rowId)).locator("input").check();
}

const bulkRemove = (page: Page) =>
 byTestId(page, testIds.button(signs.toolbarActions.bulkRemove));

test.describe("Create input modal of the createCreature operation (transient input)", () => {
 test("fills in the default values coming from the backend", async ({ page }) => {
  await openEarthCreateCreature(page);

  await expect(forms.getInput(page, creatureForm.id.id)).not.toHaveValue("");
  await expect(forms.getInput(page, creatureForm.name.id)).toHaveValue("Creature");
 });

 test("reports a missing required attribute", async ({ page }) => {
  await openEarthCreateCreature(page);

  await forms.setValue(page, creatureForm.id.id, "");
  await byTestId(
   page,
   testIds.button(ViewCreatureTemplateForm.actions.operationFormCallButton),
  ).click();
  await expect(byTestId(page, testIds.field(creatureForm.id.id))).toContainText(
   "Missing required attribute.",
  );
 });

 test("adds and removes signs on the transient input (row, add selector, bulk)", async ({
  page,
 }) => {
  test.slow();
  const name = `CreateInput-${Date.now()}`;
  const creature = `${name}-creature`;
  const id = 1000 + (Date.now() % 900_000);
  await preparePlanets(page, name, [`${name}-planet`]);

  await openCreateCreature(page);
  await forms.setValue(page, creatureForm.id.id, String(id));
  await forms.setValue(page, creatureForm.name.id, creature);

  await addSigns(page, ["burning bush"]);
  await expect(signCells(page)).toHaveText(["burning bush"]);
  await removeSignRow(page, "burning bush");
  await expect(signCells(page)).toHaveCount(0);

  await addSigns(page, ["burning bush", "burning bush 2"]);
  // The transient table's row order is not modeled, so only the set is asserted.
  await expect
   .poll(async () => (await signCells(page).allInnerTexts()).sort())
   .toEqual(["burning bush", "burning bush 2"]);

  await selectSign(page, "burning bush 2");
  await bulkRemove(page).click();
  await expect(signCells(page)).toHaveText(["burning bush"]);

  await selectRenderedRows(page, signs._id);
  await bulkRemove(page).click();
  await expect(signCells(page)).toHaveCount(0);

  await addSigns(page, ["burning bush"]);
  await expect(signCells(page)).toHaveText(["burning bush"]);
  await submitCreatureForm(page);

  await clickRow(page, planetCreatures._id, "name", creature);
  await expect(forms.getInput(page, creatureView.name.id)).toHaveValue(creature);
  await expect(forms.getInput(page, creatureView.id.id)).toHaveValue(
   id.toLocaleString("en-US"),
  );
  await expect(forms.getInput(page, creatureView.rewarded.id)).toHaveValue("0");
  await expect(forms.getInput(page, creatureView.punished.id)).toHaveValue("0");
 });

 test("lists the created creature and deletes it", async ({ page }) => {
  test.slow();
  const name = `CreateListed-${Date.now()}`;
  const creature = `${name}-creature`;
  await preparePlanets(page, name, [`${name}-planet`]);

  await openCreateCreature(page);
  await forms.setValue(page, creatureForm.name.id, creature);
  await submitCreatureForm(page);
  await expect(tables.getRows(page, planetCreatures._id)).toHaveCount(1);
  await tables.resolveRenderedRowId(page, planetCreatures._id, "name", creature);

  // The creature is also listed on the Creatures access, where it is deleted.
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
  await selectRenderedRows(page, creatureList._id);
  await byTestId(page, testIds.button(creatureList.toolbarActions.bulkDelete)).click();
  await confirmDialog(page);
  await expect(async () => {
   await byTestId(page, testIds.button(creatureList.toolbarActions.refresh)).click();
   await tables.expectEmpty(page, creatureList._id);
  }).toPass({ timeout: 20_000 });
 });
});
