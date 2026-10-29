import { expect, test } from "@playwright/test";
import { openRow, prepareGalaxy } from "../helpers/GalaxyFlows";
import {
 closeDialog,
 createInTable,
 expectNamedRow,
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
 * Covers the nested collection composition: a Star created in the Galaxy's
 * `stars` table, then a Planet created inside that Star's own `planets` table.
 *
 * Migrated from the legacy `ActionGroupMainFunctionality` spec, which reached
 * the tables through `[data-table-name="stars"]` and confirmed the result with
 * positional grid-cell role lookups. Both tables, both create
 * forms and both rows are addressed through their generated ids here.
 */

const tables = new TableHelper();

const starsTable = ViewGalaxyView.view.group.group.stars;
const starForm = ViewStarForm.form;
const planetsTable = ViewStarView.view.planets;
const planetForm = ViewPlanetForm.form;

test("creates a star on the galaxy and a planet on that star", async ({
 page,
}) => {
 const galaxyName = `Compose-${Date.now()}`;
 const starName = `${galaxyName}-star`;
 const planetName = `${galaxyName}-planet`;

 await prepareGalaxy(page, galaxyName);

 // The Star is composed into the Galaxy through the stars table.
 await createInTable(
  page,
  starsTable._id,
  starsTable.toolbarActions.create,
  starForm.name.id,
  ViewStarForm.actions.create,
  starName,
 );
 await saveOwner(page, ViewGalaxyView.actions.update);
 await expect(tables.getRows(page, starsTable._id)).toHaveCount(1);
 await expectNamedRow(page, starsTable._id, starName);

 // Descending into the Star gives its own planets table.
 await openRow(page, starsTable._id, "name", starName);
 await expect(byTestId(page, testIds.table(planetsTable._id))).toHaveCount(1);

 await createInTable(
  page,
  planetsTable._id,
  planetsTable.toolbarActions.create,
  planetForm.name.id,
  ViewPlanetForm.actions.create,
  planetName,
 );
 // The View-opened Star dialog saves through REST and stays open in view
 // mode, so it is closed through its Back control; the planets are then
 // verified by descending into the now-persisted star again.
 await saveOwner(page, ViewStarView.actions.update);
 await closeDialog(page, ViewStarView.actions.back);
 await saveOwnerIfDirty(page, ViewGalaxyView.actions.update);

 await openRow(page, starsTable._id, "name", starName);
 await expect(byTestId(page, testIds.table(planetsTable._id))).toHaveCount(1);
 await expect(tables.getRows(page, planetsTable._id)).toHaveCount(1);
 await expectNamedRow(page, planetsTable._id, planetName);
});
