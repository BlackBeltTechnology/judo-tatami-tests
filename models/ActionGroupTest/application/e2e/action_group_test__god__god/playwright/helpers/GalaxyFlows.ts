import { expect, type Page } from "@playwright/test";
import { ApiHelper } from "./ApiHelper";
import { FormHelper } from "./FormHelper";
import { TableHelper } from "./TableHelper";
import { byTestId, testIds } from "./TestIdHelper";
import {
 NavigationItems,
 ViewGalaxyForm,
 ViewGalaxyTable,
 ViewGalaxyView,
} from "./visualElementIds/VisualElementIds";

/**
 * Galaxy setup shared by the specs migrated from `ActionGroupMainFunctionality`.
 *
 * Every affordance is addressed through its generated id, so these flows stay
 * valid when labels or icons change.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const listTable = ViewGalaxyTable.table.table;
const form = ViewGalaxyForm.form;

/** A field that is always present on the Galaxy view, used to confirm arrival. */
const viewAnchor = ViewGalaxyView.view.group.group_3.darkMatter.id;

export async function openGalaxyList(page: Page): Promise<void> {
 await page.setViewportSize({ width: 1920, height: 1080 });
 await api.gotoWithWait(page);
 await byTestId(page, testIds.navigation(NavigationItems.galaxies.id)).click();
 await expect(byTestId(page, testIds.table(listTable._id))).toHaveCount(1);
}

/**
 * Creates a Galaxy with every mandatory attribute — a name-only payload is
 * rejected with a 400 — leaving the Astronomer relation unset.
 */
export async function createGalaxy(page: Page, name: string): Promise<void> {
 await byTestId(page, testIds.button(listTable.toolbarActions.create)).click();
 await forms.setValue(page, form.name.id, name);
 await forms.getInput(page, form.real.id).check();
 await forms.setValue(page, form.constellation.id, "Aries");
 await forms.setValue(page, form.originOfName.id, "Origin...");
 await forms.getInput(page, form.nakedEye.id).check();
 await forms.setValue(page, form.magnitude.id, "2.34");
 await forms.setTemporalValue(page, form.discovered.id, "11/05/2024 12:12:12");
 const created = await api.captureLastResponse(
  page,
  () => byTestId(page, testIds.button(ViewGalaxyForm.actions.create)).click(),
  /~create$/,
 );
 expect(created.status()).toBe(200);
}

/** Filters the access list down to `name` and opens that row's view page. */
export async function openGalaxy(page: Page, name: string): Promise<void> {
 await tables.applyFilter(
  page,
  api,
  listTable._id,
  byTestId(page, testIds.button(listTable.toolbarActions.filter)),
  name,
  { column: "name" },
 );
 await openRow(page, listTable._id, "name", name);
 await expect(byTestId(page, testIds.field(viewAnchor))).toHaveCount(1);
}

/**
 * Opens a row's view page by its rendered id. Row actions collapse into an
 * overflow menu when the table is narrow, so that is opened first when present.
 *
 * A row id embeds the signed identifier the backend re-issues on every read,
 * so the id is resolved inside the retry: a table that re-reads itself (e.g.
 * after a dialog closes) invalidates an id captured just before.
 */
export async function openRow(
 page: Page,
 tableId: string,
 column: string,
 value: string,
): Promise<void> {
 await expect(async () => {
  const rowId = await tables.resolveRenderedRowId(page, tableId, column, value);
  const overflow = byTestId(page, `${rowId}::action::overflow`);
  if ((await overflow.count()) > 0) {
   await overflow.click({ timeout: 2_000 });
  }
  await byTestId(page, `${rowId}::action::view`).click({ timeout: 2_000 });
 }).toPass({ timeout: 15_000 });
}

export async function prepareGalaxy(page: Page, name: string): Promise<void> {
 await openGalaxyList(page);
 await createGalaxy(page, name);
 await openGalaxy(page, name);
}

/**
 * Checks every rendered row's selection box. The test-id vocabulary has no
 * header select-all affordance, and selecting by identifier would need the rows'
 * transfers, so the rendered rows are addressed through their own canonical ids.
 */
export async function selectRenderedRows(
 page: Page,
 tableId: string,
): Promise<void> {
 const checkboxes = page.locator(
  `[data-testid^="${testIds.table(tableId)}::row::"][data-testid$="::cell::__check__"] input[type="checkbox"]`,
 );
 const boxes = await checkboxes.all();
 expect(boxes.length, "rows are available to select").toBeGreaterThan(0);
 for (const box of boxes) {
  await box.check();
 }
}
