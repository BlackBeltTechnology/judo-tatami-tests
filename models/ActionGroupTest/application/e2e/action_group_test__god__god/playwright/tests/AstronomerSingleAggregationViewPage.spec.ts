import { expect, test, type Page } from "@playwright/test";
import { ApiHelper } from "../helpers/ApiHelper";
import { FormHelper } from "../helpers/FormHelper";
import { TableHelper } from "../helpers/TableHelper";
import { byTestId, testIds } from "../helpers/TestIdHelper";
import {
 NavigationItems,
 ViewAstronomerTransferObject_Form,
 ViewAstronomerTransferObject_View,
 ViewGalaxyForm,
 ViewGalaxyTable,
 ViewGalaxyView,
} from "../helpers/visualElementIds/VisualElementIds";

/**
 * Canonical coverage of a single aggregation relation: an Astronomer is created
 * into a Galaxy through the relation's own create action, opened through the
 * relation's view action, edited on its own page and restored.
 *
 * This replaces the legacy spec of the same name, which addressed navigation
 * through icon-glyph accessible names (`'\u{f0DB2} Galaxies'`), fields through
 * translated labels (`"Name *"`) and the relation through its label text.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const listTable = ViewGalaxyTable.table.table;
const galaxyForm = ViewGalaxyForm.form;
// The Galaxy view lays its fields out in modeled groups; the relation lives in
// the "Discoverer" group.
const galaxyView = ViewGalaxyView.view.group;
const astronomerField = galaxyView.discoverer.astronomer.id;
const astronomerForm = ViewAstronomerTransferObject_Form.transferObject_Form;
const astronomerFormActions = ViewAstronomerTransferObject_Form.actions;
const astronomerView = ViewAstronomerTransferObject_View.transferObject_View;
const astronomerViewActions = ViewAstronomerTransferObject_View.actions;

/**
 * The Astronomer link declares two display parts, `name` and `born`, so its
 * rendered value is both — the date in the locale format the runtime displays.
 * The pattern asserts that shape without restating the formatting rules.
 */
function linkedLabel(name: string): RegExp {
 return new RegExp(`^${name} \\d{1,2}/\\d{1,2}/\\d{4}$`);
}

async function openGalaxyList(page: Page): Promise<void> {
 await page.setViewportSize({ width: 1920, height: 1080 });
 await api.gotoWithWait(page);
 await byTestId(page, testIds.navigation(NavigationItems.galaxies.id)).click();
 await expect(byTestId(page, testIds.table(listTable._id))).toHaveCount(1);
}

/** Creates a Galaxy through the modeled create form and returns to the list. */
async function createGalaxy(page: Page, name: string): Promise<void> {
 await byTestId(page, testIds.button(listTable.toolbarActions.create)).click();
 await forms.setValue(page, galaxyForm.name.id, name);
 await forms.setValue(page, galaxyForm.constellation.id, "Aries");
 const response = await api.captureLastResponse(
  page,
  () => byTestId(page, testIds.button(ViewGalaxyForm.actions.create)).click(),
  /~create$/,
 );
 expect(response.status()).toBe(200);
}

/**
 * Opens a Galaxy's view page.
 *
 * The seeded dataset holds ~89 galaxies, so a newly created one lands beyond the
 * first page and is narrowed into view through the canonical filter surface
 * rather than reached by paging.
 */
async function openGalaxy(page: Page, name: string): Promise<void> {
 await tables.applyFilter(
  page,
  api,
  listTable._id,
  byTestId(page, testIds.button(listTable.toolbarActions.filter)),
  name,
  { column: "name" },
 );

 const rowId = await tables.resolveRenderedRowId(
  page,
  listTable._id,
  "name",
  name,
 );
 const overflow = byTestId(page, `${rowId}::action::overflow`);
 if ((await overflow.count()) > 0) {
  await overflow.click();
 }
 await byTestId(page, `${rowId}::action::view`).click();
 await expect(byTestId(page, testIds.field(astronomerField))).toHaveCount(1);
}

/**
 * Creates the aggregated Astronomer through the relation's own create action.
 *
 * The relation is aggregated (eager), so the created record is staged into the
 * owner and persisted by the owner's own save action — which is why the modeled
 * The create is persisted by the relation's own endpoint, so no owner save follows.
 */
async function createAstronomer(
 page: Page,
 name: string,
 born: string,
): Promise<void> {
 await byTestId(
  page,
  testIds.fieldRole(astronomerField, "button", "create"),
 ).click();
 await forms.setValue(page, astronomerForm.name.id, name);
 await forms.setTemporalValue(page, astronomerForm.born.id, born);
 await byTestId(page, testIds.button(astronomerFormActions.create)).click();

 // The link renders every modeled display part of its target, so the expected
 // label is the name followed by the formatted date rather than the name alone.
 const label = linkedLabel(name);
 await expect(forms.getInput(page, astronomerField)).toHaveValue(label);

 // The relation's own create endpoint persists and links the target, so the owner
 // is not left dirty and there is no Save to click; reloading the record is what
 // proves the value reached the server.
 await expect(
  byTestId(page, testIds.button(ViewGalaxyView.actions.update)),
  "a persisted create leaves the owner clean",
 ).toHaveCount(0);
 await byTestId(page, testIds.button(ViewGalaxyView.actions.refresh)).click();
 await expect(forms.getInput(page, astronomerField)).toHaveValue(label);
}

test("creates an aggregated astronomer, edits it on its own page and restores it", async ({
 page,
}) => {
 const galaxyName = `Galaxy-${Date.now()}`;
 const astronomerName = `Astronomer-${Date.now()}`;
 const editedName = `${astronomerName}-Edited`;

 await openGalaxyList(page);
 await createGalaxy(page, galaxyName);
 await openGalaxy(page, galaxyName);
 await createAstronomer(page, astronomerName, "01/22/2025");

 // The relation's own view action opens the persisted record's page.
 const overflow = byTestId(
  page,
  testIds.fieldRole(astronomerField, "dropdown"),
 );
 if ((await overflow.count()) > 0) {
  await overflow.click();
 }
 await byTestId(
  page,
  testIds.fieldRole(astronomerField, "button", "view"),
 ).click();
 await expect(forms.getInput(page, astronomerView.name.id)).toHaveValue(
  astronomerName,
 );

 await forms.setValue(page, astronomerView.name.id, editedName);
 await forms.setTemporalValue(page, astronomerView.born.id, "01/22/1995");
 await byTestId(page, testIds.button(astronomerViewActions.update)).click();

 await expect(forms.getInput(page, astronomerView.name.id)).toHaveValue(
  editedName,
 );
 await expect(forms.getInput(page, astronomerView.born.id)).toHaveValue(
  "01/22/1995",
 );

 // Restoring the original values proves the update path is repeatable and that
 // an optional value can be cleared again.
 await forms.setValue(page, astronomerView.name.id, astronomerName);
 await forms.setTemporalValue(page, astronomerView.born.id, "");
 await byTestId(page, testIds.button(astronomerViewActions.update)).click();

 await expect(forms.getInput(page, astronomerView.name.id)).toHaveValue(
  astronomerName,
 );
 await expect(forms.getInput(page, astronomerView.born.id)).toHaveValue("");
});

test("refuses to create an aggregated astronomer without its required values", async ({
 page,
}) => {
 const galaxyName = `Galaxy-${Date.now()}`;

 await openGalaxyList(page);
 await createGalaxy(page, galaxyName);
 await openGalaxy(page, galaxyName);

 await byTestId(
  page,
  testIds.fieldRole(astronomerField, "button", "create"),
 ).click();
 await expect(forms.getInput(page, astronomerForm.name.id)).toHaveCount(1);

 // Rejection is asserted through the surviving form rather than through a
 // `~create` response: react submits and is refused with HTTP 400, while the
 // runtime blocks the submit client-side and never issues the request. Both
 // must refuse to persist and keep the form open with its required value empty.
 await byTestId(page, testIds.button(astronomerFormActions.create)).click();
 await expect(forms.getInput(page, astronomerForm.name.id)).toHaveValue("");
 await expect(
  byTestId(page, testIds.button(astronomerFormActions.create)),
 ).toHaveCount(1);

 // Nothing was staged into the owner either, so its relation stays empty and
 // the owner does not become saveable.
 await expect(forms.getInput(page, astronomerField)).toHaveValue("");
 await expect(
  byTestId(page, testIds.button(ViewGalaxyView.actions.update)),
 ).toHaveCount(0);
});
