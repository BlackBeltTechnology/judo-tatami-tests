import { expect, test, type Locator, type Page } from "@playwright/test";
import { ApiHelper } from "../helpers/ApiHelper";
import { FormHelper } from "../helpers/FormHelper";
import { clickRow, openRow } from "../helpers/GalaxyFlows";
import { closeDialog, expectNamedRow, saveOwner } from "../helpers/RecordFlows";
import { TableHelper } from "../helpers/TableHelper";
import { byTestId, testIds } from "../helpers/TestIdHelper";
import {
  EntitiesOnFrontendSpaceProbeSpaceProbe_Form,
  EntitiesOnFrontendSpaceProbeSpaceProbe_Table,
  EntitiesOnFrontendSpaceProbeSpaceProbe_View_Edit,
  NavigationItems,
  StarForm,
  StarTable,
  StarView,
} from "../helpers/visualElementIds/VisualElementIds";

/**
 * Covers the SpaceProbe entity, which is only edited in the frontend: its
 * attributes, its `observedStarsComposition` composition (staged on create,
 * edited through the star's own page, deleted from the row) and its
 * `observedStars` association page (create, remove, add through the selector,
 * clear, delete).
 *
 * Migrated from the legacy spec, which drove every control through icon glyphs
 * ('󱪝 Create', '󰍝'), labels and grid cells by text. Every affordance here is
 * addressed through its generated id.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const listTable = EntitiesOnFrontendSpaceProbeSpaceProbe_Table.spaceProbe_Table.spaceProbe_Table;
const createForm = EntitiesOnFrontendSpaceProbeSpaceProbe_Form.spaceProbe_Form;
const probeView = EntitiesOnFrontendSpaceProbeSpaceProbe_View_Edit.spaceProbe_View_Edit;
const probeActions = EntitiesOnFrontendSpaceProbeSpaceProbe_View_Edit.actions;
const composition = probeView.relations.observedStarsComposition;
const starTable = StarTable.table.table;

const CONFIRM = testIds.dialogConfirm("confirmation");

/**
 * While the add selector is open the Star table is rendered twice: the
 * observed-stars page and the selector both carry `table::<Star table>` and the
 * same toolbar ids, on both engines. The modal marks the page behind it
 * `aria-hidden`, so the selector's control is the one outside that subtree.
 */
function inOpenDialog(page: Page, testId: string): Locator {
  return page.locator(`[data-testid="${testId}"]:not([aria-hidden="true"] *)`);
}

/** Runs a row action, resolving the row id inside the retry (see `openRow`). */
async function rowAction(
  page: Page,
  tableId: string,
  value: string,
  action: string,
): Promise<void> {
  await expect(async () => {
    const rowId = await tables.resolveRenderedRowId(page, tableId, "name", value);
    const direct = byTestId(page, `${rowId}::action::${action}`);
    if ((await direct.count()) === 0) {
      await byTestId(page, `${rowId}::action::overflow`).click({ timeout: 2_000 });
    }
    await direct.click({ timeout: 2_000 });
  }).toPass({ timeout: 15_000 });
}

async function confirm(page: Page): Promise<void> {
  await byTestId(page, CONFIRM).click();
  await expect(byTestId(page, CONFIRM)).toHaveCount(0);
}

/** Adds the named star to the observed stars through the filtered add selector. */
async function addObservedStar(page: Page, name: string): Promise<void> {
  await byTestId(page, testIds.button(starTable.toolbarActions.add)).click();
  const add = byTestId(page, testIds.button(StarTable.actions.add));
  await expect(add).toBeVisible();
  await tables.applyFilter(
    page,
    api,
    starTable._id,
    inOpenDialog(page, testIds.button(starTable.toolbarActions.filter)),
    name,
    { column: "name" },
  );
  const rowId = await tables.resolveRenderedRowId(page, starTable._id, "name", name);
  await byTestId(page, `${rowId}::cell::__check__`)
    .locator('input[type="checkbox"]')
    .check();
  await add.click();
  await expect(add).toHaveCount(0);
}

/** Creates a probe holding one staged star and opens its view page. */
async function prepareProbe(page: Page, probe: string, star: string): Promise<void> {
  await page.setViewportSize({ width: 1920, height: 1080 });
  await api.gotoWithWait(page);
  await byTestId(page, testIds.navigation(NavigationItems.spaceProbes.id)).click();

  await byTestId(page, testIds.button(listTable.toolbarActions.create)).click();
  await forms.setValue(page, createForm.attributes.name.id, probe);
  await forms.setValue(page, createForm.attributes.mass.id, "123");
  await forms.setTemporalValue(page, createForm.attributes.lastMissionDate.id, "11/11/1998");

  await byTestId(
    page,
    testIds.button(createForm.relations.observedStarsComposition.toolbarActions.create),
  ).click();
  await forms.setValue(page, StarForm.form.name.id, star);
  await byTestId(page, testIds.button(StarForm.actions.create)).click();
  await expectNamedRow(page, createForm.relations.observedStarsComposition._id, star);

  const created = await api.captureLastResponse(
    page,
    () =>
      byTestId(
        page,
        testIds.button(EntitiesOnFrontendSpaceProbeSpaceProbe_Form.actions.create),
      ).click(),
    /~create$/,
  );
  expect(created.status()).toBe(200);

  await tables.applyFilter(
    page,
    api,
    listTable._id,
    byTestId(page, testIds.button(listTable.toolbarActions.filter)),
    probe,
    { column: "name" },
  );
  await expect(tables.getRows(page, listTable._id)).toHaveCount(1);
  await openRow(page, listTable._id, "name", probe);
}

test("edits a space probe, its star composition and its observed stars", async ({
  page,
}) => {
  test.setTimeout(180_000);
  const probe = `Probe-${Date.now()}`;
  const star = `${probe}-star`;
  const observed = `${probe}-observed`;

  await prepareProbe(page, probe, star);

  const attrs = probeView.attributes;
  await expect(forms.getInput(page, attrs.name.id)).toHaveValue(probe);
  await expect(forms.getInput(page, attrs.mass.id)).toHaveValue("123");
  await expect(forms.getInput(page, attrs.lastMissionDate.id)).toHaveValue("11/11/1998");
  await expect(tables.getRows(page, composition._id)).toHaveCount(1);
  await expectNamedRow(page, composition._id, star);

  // Attributes.
  await forms.setValue(page, attrs.name.id, `${probe}_updated`);
  await forms.setValue(page, attrs.mass.id, "1235");
  await forms.setTemporalValue(page, attrs.lastMissionDate.id, "11/11/1999");
  await saveOwner(page, probeActions.update);
  await expect(forms.getInput(page, attrs.name.id)).toHaveValue(`${probe}_updated`);
  await expect(forms.getInput(page, attrs.mass.id)).toHaveValue("1,235");
  await expect(forms.getInput(page, attrs.lastMissionDate.id)).toHaveValue("11/11/1999");

  // The composed star is edited on its own page.
  await clickRow(page, composition._id, "name", star);
  await forms.setValue(page, StarView.view.name.id, `${star}_updated`);
  await saveOwner(page, StarView.actions.update);
  await closeDialog(page, StarView.actions.back);
  await expect(tables.getRows(page, composition._id)).toHaveCount(1);
  await expectNamedRow(page, composition._id, `${star}_updated`);

  // Deleting the composed star from its row is staged on the probe, whose
  // save commits it (as the legacy flow's Update after the delete did).
  await rowAction(page, composition._id, `${star}_updated`, "delete");
  await confirm(page);
  await saveOwner(page, probeActions.update);
  await tables.expectEmpty(page, composition._id);

  // Observed stars: create, remove, add through the selector, clear.
  await byTestId(page, testIds.button(probeView.relations.observedStars)).click();
  await byTestId(page, testIds.button(starTable.toolbarActions.create)).click();
  await forms.setValue(page, StarForm.form.name.id, observed);
  await byTestId(page, testIds.button(StarForm.actions.create)).click();
  await expect(tables.getRows(page, starTable._id)).toHaveCount(1);
  await expectNamedRow(page, starTable._id, observed);

  await rowAction(page, starTable._id, observed, "remove");
  await expect(tables.getRows(page, starTable._id)).toHaveCount(0);

  await addObservedStar(page, observed);
  await expect(tables.getRows(page, starTable._id)).toHaveCount(1);
  await expectNamedRow(page, starTable._id, observed);

  await byTestId(page, testIds.button(starTable.toolbarActions.clear)).click();
  await confirm(page);
  await expect(tables.getRows(page, starTable._id)).toHaveCount(0);

  // Deleting an observed star deletes the star itself.
  await addObservedStar(page, observed);
  await expect(tables.getRows(page, starTable._id)).toHaveCount(1);
  await rowAction(page, starTable._id, observed, "delete");
  await confirm(page);
  await expect(tables.getRows(page, starTable._id)).toHaveCount(0);
});
