import { expect, test, type Page } from "@playwright/test";
import { ApiHelper } from "../helpers/ApiHelper";
import { FormHelper } from "../helpers/FormHelper";
import { openRow, prepareGalaxy } from "../helpers/GalaxyFlows";
import { createInTable, saveOwner } from "../helpers/RecordFlows";
import { TableHelper } from "../helpers/TableHelper";
import { byTestId, testIds } from "../helpers/TestIdHelper";
import {
 NavigationItems,
 ViewCreatureTable,
 ViewCreatureTemplateForm,
 ViewCreatureView,
 ViewGalaxyView,
 ViewPlanetForm,
 ViewPlanetTable,
 ViewPlanetView,
 ViewStarForm,
 ViewStarView,
} from "../helpers/visualElementIds/VisualElementIds";

/**
 * Covers the Creature's single `planet` association: navigating from a
 * creature to its planet, and setting the association through its selector
 * (filtered by name through the selector's modeled filter panel) and unsetting
 * it again.
 *
 * Migrated from the legacy spec, which addressed the relation through icon
 * glyphs ('󰅀', '󰈈'), menu-item labels and grid cells by text. Every
 * affordance here is addressed through its generated id.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const starsTable = ViewGalaxyView.view.group.group.stars;
const planetsTable = ViewStarView.view.planets;
const planetView = ViewPlanetView.view.group_2;
const creaturesTable = planetView.right.creatures;
const creatureForm = ViewCreatureTemplateForm.form;
const creatureList = ViewCreatureTable.table.table;
const planetField = ViewCreatureView.view.planet.id;
/** The selector lists planets through the Planet table, so its filter is that table's. */
const selectorFilter = ViewPlanetTable.table.table.toolbarActions.filter;

/**
 * Runs one of the single relation's actions, opening its action menu first
 * when the field collapses it. The field re-renders while its link loads, so
 * the menu is reopened until the action is clicked.
 */
async function runPlanetAction(page: Page, action: string): Promise<void> {
 await expect(async () => {
  const dropdown = byTestId(page, testIds.fieldRole(planetField, "dropdown"));
  if ((await dropdown.count()) > 0) {
   await dropdown.click({ timeout: 2_000 });
  }
  await byTestId(page, testIds.fieldRole(planetField, "button", action)).click({
   timeout: 2_000,
  });
 }).toPass({ timeout: 15_000 });
}

/** The relation's link is loaded by its own request after the page. */
async function expectPlanet(page: Page, value: string): Promise<void> {
 await expect(forms.getInput(page, planetField)).toHaveValue(value, {
  timeout: 15_000,
 });
}

/**
 * Builds a galaxy with one star holding two planets and opens the first
 * planet's view page. The star is opened by a row click, so its dialog stages
 * the planets as a draft that the star's update commits into the galaxy, and
 * the galaxy's own save persists them.
 */
async function preparePlanets(
 page: Page,
 name: string,
 planets: [string, string],
): Promise<void> {
 const star = `${name}-star`;
 await prepareGalaxy(page, name);
 await createInTable(
  page,
  starsTable._id,
  starsTable.toolbarActions.create,
  ViewStarForm.form.name.id,
  ViewStarForm.actions.create,
  star,
 );
 await saveOwner(page, ViewGalaxyView.actions.update);

 const starRow = await tables.resolveRenderedRowId(
  page,
  starsTable._id,
  "name",
  star,
 );
 await byTestId(page, `${starRow}::cell::name`).click();
 for (const planet of planets) {
  await createInTable(
   page,
   planetsTable._id,
   planetsTable.toolbarActions.create,
   ViewPlanetForm.form.name.id,
   ViewPlanetForm.actions.create,
   planet,
  );
 }
 await saveOwner(page, ViewStarView.actions.update);
 await saveOwner(page, ViewGalaxyView.actions.update);

 await openRow(page, starsTable._id, "name", star);
 await openRow(page, planetsTable._id, "name", planets[0]);
 await expect(forms.getInput(page, planetView.left.name.id)).toHaveValue(
  planets[0],
 );
}

test("navigates from a creature to its planet", async ({ page }) => {
 await page.setViewportSize({ width: 1920, height: 1080 });
 await api.gotoWithWait(page);
 await byTestId(page, testIds.navigation(NavigationItems.creatures.id)).click();
 await tables.applyFilter(
  page,
  api,
  creatureList._id,
  byTestId(page, testIds.button(creatureList.toolbarActions.filter)),
  "Adam",
  { column: "name" },
 );
 await expect(tables.getRows(page, creatureList._id)).toHaveCount(1);
 await openRow(page, creatureList._id, "name", "Adam");
 await expect(forms.getInput(page, ViewCreatureView.view.id.id)).toHaveValue(
  "1",
 );

 await byTestId(page, testIds.fieldRole(planetField, "button", "view")).click();
 await expect(byTestId(page, testIds.table(creaturesTable._id))).toHaveCount(1);
 await tables.applyFilter(
  page,
  api,
  creaturesTable._id,
  byTestId(page, testIds.button(creaturesTable.toolbarActions.filter)),
  "Adam",
  // An eager relation table filters in the browser, without a request.
  { column: "name", doWait: false },
 );
 await expect(tables.getRows(page, creaturesTable._id)).toHaveCount(1);
 const rowId = await tables.resolveRenderedRowId(
  page,
  creaturesTable._id,
  "name",
  "Adam",
 );
 await expect(byTestId(page, `${rowId}::cell::id`)).toContainText("1");
});

test("sets and unsets a creature's planet through its selector", async ({
 page,
}) => {
 const name = `SingleAssoc-${Date.now()}`;
 const planet1 = `${name}-p1`;
 const planet2 = `${name}-p2`;
 const creature = `${name}-creature`;

 await preparePlanets(page, name, [planet1, planet2]);

 await byTestId(page, testIds.button(ViewPlanetView.actions.createLife)).click();
 await byTestId(
  page,
  testIds.button(creaturesTable.toolbarActions.createCreature),
 ).click();
 await forms.setValue(page, creatureForm.id.id, String(Date.now() % 1_000_000));
 await forms.setValue(page, creatureForm.name.id, creature);
 await byTestId(
  page,
  testIds.button(ViewCreatureTemplateForm.actions.operationFormCallButton),
 ).click();
 await expect(forms.getInput(page, creatureForm.name.id)).toHaveCount(0);

 // The created creature lives on the planet it was created from.
 await openRow(page, creaturesTable._id, "name", creature);
 await expectPlanet(page, planet1);

 await byTestId(page, testIds.fieldRole(planetField, "button", "view")).click();
 await expect(forms.getInput(page, planetView.left.name.id)).toHaveValue(
  planet1,
 );
 await expect(tables.getRows(page, creaturesTable._id)).toHaveCount(1);
 await openRow(page, creaturesTable._id, "name", creature);
 await expectPlanet(page, planet1);

 // The selector's first page need not hold the new planet, so it is filtered.
 await runPlanetAction(page, "set");
 await expect(
  byTestId(page, testIds.fieldRole(planetField, "selector")),
 ).toHaveCount(1);
 await tables.applyFilter(
  page,
  api,
  planetField,
  byTestId(page, testIds.button(selectorFilter)),
  planet2,
  { column: "name" },
 );
 const rowId = await tables.resolveRenderedRowId(
  page,
  planetField,
  "name",
  planet2,
 );
 await byTestId(page, `${rowId}::cell::__check__`)
  .locator('input[type="checkbox"]')
  .check();
 await byTestId(page, testIds.fieldRole(planetField, "selector", "confirm")).click();
 await expect(
  byTestId(page, testIds.fieldRole(planetField, "selector")),
 ).toHaveCount(0);
 await expectPlanet(page, planet2);

 await runPlanetAction(page, "unset");
 await expectPlanet(page, "");
});
