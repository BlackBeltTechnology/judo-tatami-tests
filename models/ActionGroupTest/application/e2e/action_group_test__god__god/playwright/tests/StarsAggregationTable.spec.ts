import { expect, test, type Page } from "@playwright/test";
import { ApiHelper } from "../helpers/ApiHelper";
import { FormHelper } from "../helpers/FormHelper";
import { clickRow, prepareGalaxy, selectRenderedRows } from "../helpers/GalaxyFlows";
import {
 confirmDialog,
 createInTable,
 rowAction,
 saveOwner,
 saveOwnerIfDirty,
} from "../helpers/RecordFlows";
import { TableHelper } from "../helpers/TableHelper";
import { byTestId, testIds } from "../helpers/TestIdHelper";
import {
 ViewGalaxyView,
 ViewPlanetForm,
 ViewStarForm,
 ViewStarView,
} from "../helpers/visualElementIds/VisualElementIds";

/**
 * Covers the Galaxy's `stars` composition table: staged create, update and
 * delete (row and bulk) committed by the galaxy's save, the create form's
 * required-attribute validation, the eager table's in-browser filter, paging
 * and sorting.
 *
 * Migrated from the legacy spec, which reached controls through icon glyph
 * labels, rows through grid-cell text and the pager through MUI aria labels.
 * Rows, cells, the column header, the filter panel and the pager are
 * addressed through their generated ids here.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const stars = ViewGalaxyView.view.group.group.stars;
const starForm = ViewStarForm.form;
const planets = ViewStarView.view.planets;
const MANY = "abcdefghijklm".split("");

/** A control of the stars table's pager (`table::<id>::pagination::…`). */
const pager = (page: Page, ...roles: string[]) =>
 byTestId(page, [`${testIds.table(stars._id)}::pagination`, ...roles].join("::"));

/** The rendered star names, in display order. */
const starNames = (page: Page) =>
 byTestId(page, testIds.table(stars._id)).locator(
  '[data-testid*="::row::"][data-testid$="::cell::name"]',
 );

/** Stages one star through the stars table's create form. */
async function createStar(page: Page, name: string): Promise<void> {
 await createInTable(
  page,
  stars._id,
  stars.toolbarActions.create,
  starForm.name.id,
  ViewStarForm.actions.create,
  name,
 );
}

/**
 * Submits the star create form empty: the required name is reported and the
 * form stays open.
 */
async function expectNameRequired(page: Page): Promise<void> {
 await byTestId(page, testIds.button(stars.toolbarActions.create)).click();
 await byTestId(page, testIds.button(ViewStarForm.actions.create)).click();
 await expect(byTestId(page, testIds.field(starForm.name.id))).toContainText(
  "Missing required attribute.",
 );
}

/**
 * Bulk-deletes the selected stars. The delete is confirmed first; a galaxy
 * left dirty by it is then saved.
 */
async function bulkDeleteStars(page: Page): Promise<void> {
 await byTestId(page, testIds.button(stars.toolbarActions.bulkDelete)).click();
 await confirmDialog(page);
 await saveOwnerIfDirty(page, ViewGalaxyView.actions.update);
}

/** Selects every rendered star and bulk-deletes them. */
async function deleteRenderedStars(page: Page): Promise<void> {
 await selectRenderedRows(page, stars._id);
 await bulkDeleteStars(page);
}

/** Builds a galaxy whose stars table holds `names`, saved. */
async function prepareStars(page: Page, prefix: string, names: string[]): Promise<void> {
 await prepareGalaxy(page, `${prefix}-${Date.now()}`);
 for (const name of names) {
  await createStar(page, name);
 }
 await saveOwner(page, ViewGalaxyView.actions.update);
}

test.describe("Stars aggregation table on the Galaxy view", () => {
 // Each case builds a galaxy and stages several stars first.
 test.slow();

 test("creates, updates and deletes stars", async ({ page }) => {
  await prepareGalaxy(page, `StarsCUD-${Date.now()}`);
  for (const name of ["A", "B", "C"]) {
   await createStar(page, name);
  }
  await expect(starNames(page)).toHaveText(["A", "B", "C"]);

  // A row click opens the staged star, whose update re-stages it.
  await clickRow(page, stars._id, "name", "A");
  await forms.setValue(page, ViewStarView.view.name.id, "A1");
  await saveOwner(page, ViewStarView.actions.update);
  await expect(starNames(page)).toHaveText(["A1", "B", "C"]);

  // The eager table filters in the browser.
  const filterButton = byTestId(page, testIds.button(stars.toolbarActions.filter));
  await tables.applyFilters(
   page,
   api,
   stars._id,
   filterButton,
   [{ column: "name", operation: "equal", value: "A1" }],
   { doWait: false },
  );
  await expect(starNames(page)).toHaveText(["A1"]);
  await tables.clearFilter(page, api, stars._id, filterButton, { doWait: false });
  await expect(starNames(page)).toHaveText(["A1", "B", "C"]);

  await rowAction(page, stars._id, "A1", "delete");
  await confirmDialog(page);
  await expect(starNames(page)).toHaveText(["B", "C"]);
  await saveOwnerIfDirty(page, ViewGalaxyView.actions.update);

  const rowC = await tables.resolveRenderedRowId(page, stars._id, "name", "C");
  await byTestId(page, `${rowC}::cell::__check__`).locator("input").check();
  await bulkDeleteStars(page);
  await expect(starNames(page)).toHaveText(["B"]);

  // A planet composed into the remaining star is committed by both saves.
  await clickRow(page, stars._id, "name", "B");
  await createInTable(
   page,
   planets._id,
   planets.toolbarActions.create,
   ViewPlanetForm.form.name.id,
   ViewPlanetForm.actions.create,
   "CC",
  );
  await expect(
   byTestId(page, testIds.table(planets._id)).locator('[data-testid$="::cell::name"]'),
  ).toHaveText(["CC"]);
  await saveOwner(page, ViewStarView.actions.update);
  await saveOwner(page, ViewGalaxyView.actions.update);

  await deleteRenderedStars(page);
  await expect(tables.getRows(page, stars._id)).toHaveCount(0);
 });

 test("reports the missing required name on create", async ({ page }) => {
  await prepareGalaxy(page, `StarsRequired-${Date.now()}`);

  await expectNameRequired(page);
  await forms.setValue(page, starForm.name.id, "A");
  await byTestId(page, testIds.button(ViewStarForm.actions.create)).click();
  await expect(byTestId(page, testIds.field(starForm.name.id))).toHaveCount(0);
  await saveOwner(page, ViewGalaxyView.actions.update);
  await expect(tables.getRows(page, stars._id)).toHaveCount(1);

  // Several stars are staged before one save.
  await createStar(page, "B");
  await expectNameRequired(page);
  await forms.setValue(page, starForm.name.id, "C");
  await byTestId(page, testIds.button(ViewStarForm.actions.create)).click();
  await expect(byTestId(page, testIds.field(starForm.name.id))).toHaveCount(0);
  await saveOwner(page, ViewGalaxyView.actions.update);
  await expect(tables.getRows(page, stars._id)).toHaveCount(3);
 });

 test("pages the stars", async ({ page }) => {
  await prepareStars(page, "StarsPaging", MANY);
  const rows = tables.getRows(page, stars._id);

  await expect(rows).toHaveCount(10);
  await pager(page, "next").click();
  await expect(rows).toHaveCount(3);
  await pager(page, "previous").click();
  await expect(rows).toHaveCount(10);
  await pager(page, "next").click();

  for (const [size, count] of [
   [25, 13],
   [50, 13],
   [5, 5],
  ]) {
   await pager(page, "page-size").click();
   await pager(page, "page-size", "option", String(size)).click();
   await expect(rows).toHaveCount(count);
  }

  await deleteRenderedStars(page);
  await expect(rows).toHaveCount(5);
 });

 test("sorts the stars by name", async ({ page }) => {
  await prepareStars(page, "StarsSorting", MANY);
  const header = byTestId(page, testIds.columnHeader(stars._id, "name"));

  await header.click();
  await expect(starNames(page)).toHaveText(MANY.slice(0, 10));
  await header.click();
  await expect(starNames(page)).toHaveText([...MANY].reverse().slice(0, 10));
  await header.click();

  await deleteRenderedStars(page);
  await expect(tables.getRows(page, stars._id)).toHaveCount(3);
 });
});
