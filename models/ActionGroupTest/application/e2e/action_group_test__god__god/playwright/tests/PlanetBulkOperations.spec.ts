import { expect, test, type Page } from "@playwright/test";
import { openRow, prepareGalaxy } from "../helpers/GalaxyFlows";
import {
 createInTable,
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
 * Covers the modeled bulk operations on a Star's `planets` collection:
 * `startWar` clears the `peaceful` flag on every selected planet and `endWar`
 * sets it, both applied to a multi-row selection in one call.
 *
 * Migrated from the legacy `StarBULKOperations` spec, which selected rows via
 * `getByRole('row', { name: 'Select row <name>' })`, invoked the operations
 * through glyph labels (`'󰅂 startWar'`) and asserted the booleans by walking
 * `data-field` attributes. Rows, cells and both operation buttons are addressed
 * through their generated ids here.
 */

const tables = new TableHelper();

const starsTable = ViewGalaxyView.view.group.group.stars;
const planetsTable = ViewStarView.view.planets;
const bulkOps = planetsTable.toolbarActions;

/**
 * Runs a modeled bulk operation over the current selection.
 *
 * The legacy spec confirmed each call through an "Execute Operation(s)" dialog;
 * on the runtime the call is dispatched directly — only bulk *delete* asks for
 * confirmation. A successful operation refreshes the page it was invoked from,
 * so the collection re-reads itself and the new values appear in place.
 */
async function runBulkOperation(
 page: Page,
 button: Parameters<typeof testIds.button>[0],
): Promise<void> {
 await byTestId(page, testIds.button(button)).click();
 await expect(tables.getRows(page, planetsTable._id)).toHaveCount(2, {
  timeout: 15_000,
 });
}

/** Selects a single rendered row through its own canonical selection cell. */
async function selectPlanet(page: Page, name: string): Promise<void> {
 const rowId = await tables.resolveRenderedRowId(
  page,
  planetsTable._id,
  "name",
  name,
 );
 const checkbox = byTestId(page, `${rowId}::cell::__check__`).locator("input");
 await checkbox.check();
}

/**
 * Asserts the modeled `peaceful` flag of a planet row. Boolean columns render
 * an icon rather than text, and both frontends mark that icon with the same
 * three values, so the flag is read through that marker instead of matching a
 * rendered label or walking `data-field` attributes as the legacy spec did.
 *
 * A row's canonical id embeds the row's signed identifier, which the backend
 * re-issues on every read, so the id is resolved inside the retry rather than
 * once up front: a row id captured before the collection re-reads itself no
 * longer addresses anything afterwards.
 */
async function expectPeaceful(
 page: Page,
 name: string,
 expected: boolean | null,
): Promise<void> {
 let marker = "boolean-null";
 if (expected === true) {
  marker = "boolean-true";
 } else if (expected === false) {
  marker = "boolean-false";
 }
 await expect(async () => {
  const rowId = await tables.resolveRenderedRowId(
   page,
   planetsTable._id,
   "name",
   name,
  );
  await expect(
   byTestId(page, `${rowId}::cell::peaceful`).getByTestId(marker),
  ).toHaveCount(1);
 }).toPass({ timeout: 15_000 });
}

test("applies startWar and endWar to a selection of planets", async ({
 page,
}) => {
 // A galaxy, a star and two planets are built up before three bulk calls, each
 // of which re-reads the collection; that does not fit the default budget.
 test.setTimeout(120_000);
 const galaxyName = `Bulk-${Date.now()}`;
 const starName = `${galaxyName}-star`;
 const planetA = `${galaxyName}-A`;
 const planetB = `${galaxyName}-B`;

 await prepareGalaxy(page, galaxyName);

 await createInTable(
  page,
  starsTable._id,
  starsTable.toolbarActions.create,
  ViewStarForm.form.name.id,
  ViewStarForm.actions.create,
  starName,
 );
 await saveOwner(page, ViewGalaxyView.actions.update);
 await openRow(page, starsTable._id, "name", starName);

 for (const planet of [planetA, planetB]) {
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
 await saveOwnerIfDirty(page, ViewGalaxyView.actions.update);

 // Saving the star closes its dialog, so the persisted planets are asserted
 // by descending into the star again.
 await openRow(page, starsTable._id, "name", starName);
 await expect(tables.getRows(page, planetsTable._id)).toHaveCount(2);
 await expectPeaceful(page, planetA, null);
 await expectPeaceful(page, planetB, null);

 // startWar on B alone must leave A untouched.
 await selectPlanet(page, planetB);
 await runBulkOperation(page, bulkOps.startWar);
 await expectPeaceful(page, planetA, null);
 await expectPeaceful(page, planetB, false);

 // The same operation over A brings both to war.
 await selectPlanet(page, planetA);
 await runBulkOperation(page, bulkOps.startWar);
 await expectPeaceful(page, planetA, false);
 await expectPeaceful(page, planetB, false);

 // endWar over a two-row selection flips both in one call.
 await selectPlanet(page, planetA);
 await selectPlanet(page, planetB);
 await runBulkOperation(page, bulkOps.endWar);
 await expectPeaceful(page, planetA, true);
 await expectPeaceful(page, planetB, true);
});
