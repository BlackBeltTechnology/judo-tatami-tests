import { expect, test, type Page } from "@playwright/test";
import { ApiHelper } from "../helpers/ApiHelper";
import { FormHelper } from "../helpers/FormHelper";
import { clickRow, openRow } from "../helpers/GalaxyFlows";
import { confirmDialog, expectNamedRow, rowAction } from "../helpers/RecordFlows";
import { TableHelper } from "../helpers/TableHelper";
import { byTestId, testIds } from "../helpers/TestIdHelper";
import {
  CreatePageTestObservationTransferObservationTransfer_Table,
  CreatePageTestStarSystemTransferStarSystemTransfer_Form,
  CreatePageTestStarSystemTransferStarSystemTransfer_Table,
  CreatePageTestStarSystemTransferStarSystemTransfer_View_Edit,
  NavigationItems,
  ViewStarForm,
  ViewStarTable,
  ViewStarView,
} from "../helpers/visualElementIds/VisualElementIds";

/**
 * Covers the Star Systems access: creating a system with aggregated stars
 * (each with a last observation chosen in a link selector and observations
 * added through a table selector), then creating and deleting stars on the
 * system's Stars page from the star view, the row and the bulk delete.
 *
 * Migrated from the legacy spec, which drove every control through icon glyphs
 * ('󱪝 Create', '󰌷', '󱫄 Add'), labels and grid cells by text. Every affordance
 * here is addressed through its generated id.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const listTable =
  CreatePageTestStarSystemTransferStarSystemTransfer_Table.starSystemTransfer_Table
    .starSystemTransfer_Table;
const systemForm = CreatePageTestStarSystemTransferStarSystemTransfer_Form;
const systemView =
  CreatePageTestStarSystemTransferStarSystemTransfer_View_Edit.starSystemTransfer_View_Edit;
const starForm = ViewStarForm.form;
const starsTable = ViewStarTable.table.table;
const observationTable =
  CreatePageTestObservationTransferObservationTransfer_Table;

/** Picks a seeded observation as the star's last observation. */
async function setLastObservation(page: Page, observation: string): Promise<void> {
  const field = starForm.group.lastObservation.id;
  await byTestId(page, testIds.fieldRole(field, "button", "set")).click();
  const selectorTable = field.match(/\(esm\/([^)]+)\)/)![1];
  await clickRow(page, selectorTable, "name", observation);
  await byTestId(page, testIds.fieldRole(field, "selector", "confirm")).click();
  await expect(forms.getInput(page, field)).toHaveValue(observation);
}

/** Adds a seeded observation to the star's observations through the selector. */
async function addObservation(page: Page, observation: string): Promise<void> {
  const observations = starForm.group.observations;
  await byTestId(page, testIds.button(observations.toolbarActions.add)).click();
  const selectorTable = observationTable.observationTransfer_Table.observationTransfer_Table._id;
  // The selector re-reads its rows once more after opening and the new rows
  // carry new ids, so the id is resolved inside the retry.
  await expect(async () => {
    const rowId = await tables.resolveRenderedRowId(page, selectorTable, "name", observation);
    await byTestId(page, `${rowId}::cell::__check__`)
      .locator('input[type="checkbox"]')
      .check({ timeout: 2_000 });
  }).toPass({ timeout: 15_000 });
  const add = byTestId(page, testIds.button(observationTable.actions.add));
  await add.click();
  await expect(add).toHaveCount(0);
  await expectNamedRow(page, observations._id, observation);
}

/** Fills the open star create form and submits it. */
async function fillStar(
  page: Page,
  name: string,
  lastObservation: string,
  observation: string,
): Promise<void> {
  await forms.setValue(page, starForm.name.id, name);
  await setLastObservation(page, lastObservation);
  await addObservation(page, observation);
  await byTestId(page, testIds.button(ViewStarForm.actions.create)).click();
  await expect(byTestId(page, testIds.field(starForm.name.id))).toHaveCount(0);
}

/** Creates a star on the system's Stars page. */
async function createStar(
  page: Page,
  name: string,
  lastObservation: string,
  observation: string,
): Promise<void> {
  await byTestId(page, testIds.button(starsTable.toolbarActions.create)).click();
  await fillStar(page, name, lastObservation, observation);
  await expect(tables.getRows(page, starsTable._id)).toHaveCount(1);
  await expectNamedRow(page, starsTable._id, name);
}

test("creates a star system with aggregated stars and manages its stars", async ({
  page,
}) => {
  test.setTimeout(180_000);
  const system = `System-${Date.now()}`;
  const aggregated = systemForm.starSystemTransfer_Form.relations.aggregatedStars;

  await page.setViewportSize({ width: 1920, height: 1080 });
  await api.gotoWithWait(page);
  await byTestId(page, testIds.navigation(NavigationItems.professionals.id)).click();

  // A system with two aggregated stars, staged in its create form.
  await byTestId(page, testIds.button(listTable.toolbarActions.create)).click();
  await forms.setValue(page, systemForm.starSystemTransfer_Form.attributes.name.id, system);
  for (const star of [`${system}-1`, `${system}-2`]) {
    await byTestId(page, testIds.button(aggregated.toolbarActions.create)).click();
    await fillStar(page, star, "Observation1", "Observation1");
    await expectNamedRow(page, aggregated._id, star);
  }
  const created = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(systemForm.actions.create)).click(),
    /~create$/,
  );
  expect(created.status()).toBe(200);

  await tables.applyFilter(
    page,
    api,
    listTable._id,
    byTestId(page, testIds.button(listTable.toolbarActions.filter)),
    system,
    { column: "name" },
  );
  await openRow(page, listTable._id, "name", system);
  const viewStars = systemView.relations.skills._id;
  await expect(tables.getRows(page, viewStars)).toHaveCount(2);
  await expectNamedRow(page, viewStars, `${system}-1`);
  await expectNamedRow(page, viewStars, `${system}-2`);

  // The Stars page starts empty.
  await byTestId(page, testIds.button(systemView.stars)).click();
  await expect(byTestId(page, testIds.table(starsTable._id))).toHaveCount(1);
  await expect(tables.getRows(page, starsTable._id)).toHaveCount(0);

  // Deleted from the star's view page.
  await createStar(page, `${system}-3`, "Observation2", "Observation2");
  await clickRow(page, starsTable._id, "name", `${system}-3`);
  await byTestId(page, testIds.button(ViewStarView.actions.delete)).click();
  await confirmDialog(page);
  await expect(tables.getRows(page, starsTable._id)).toHaveCount(0);

  // Deleted from its row.
  await createStar(page, `${system}-4`, "Observation1", "Observation2");
  await rowAction(page, starsTable._id, `${system}-4`, "delete");
  await confirmDialog(page);
  await expect(tables.getRows(page, starsTable._id)).toHaveCount(0);

  // Deleted through the bulk delete of the selected row.
  await createStar(page, `${system}-5`, "Observation1", "Observation1");
  const rowId = await tables.resolveRenderedRowId(page, starsTable._id, "name", `${system}-5`);
  await byTestId(page, `${rowId}::cell::__check__`).locator('input[type="checkbox"]').check();
  await byTestId(page, testIds.button(starsTable.toolbarActions.bulkDelete)).click();
  await confirmDialog(page);
  await expect(tables.getRows(page, starsTable._id)).toHaveCount(0);
});
