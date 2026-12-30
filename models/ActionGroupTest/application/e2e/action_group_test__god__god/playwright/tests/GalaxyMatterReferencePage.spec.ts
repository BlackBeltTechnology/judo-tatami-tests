import { expect, test } from "@playwright/test";
import { ApiHelper } from "../helpers/ApiHelper";
import { FormHelper } from "../helpers/FormHelper";
import {
 openGalaxy,
 openGalaxyList,
 prepareGalaxy,
} from "../helpers/GalaxyFlows";
import { TableHelper } from "../helpers/TableHelper";
import { byTestId, testIds } from "../helpers/TestIdHelper";
import {
 NavigationItems,
 ViewGalaxyView,
 ViewMatterCreatorForm,
 ViewMatterTable,
 ViewStarForm,
} from "../helpers/visualElementIds/VisualElementIds";

/**
 * Migrated from `GodGalaxiesAccessViewPage`, which reached these affordances
 * through icon glyphs (`󰗣 Matter`, `󰁍 Back`) and MUI label lookups
 * (the `Name *` label), and asserted the returned record positionally.
 *
 * The case under test is the tabular-reference *page*: the Matter relation is
 * modeled as a button that navigates to the target's own table page, so leaving
 * the galaxy view and coming back must not lose the loaded record.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const view = ViewGalaxyView.view;
const about = view.group.group_2;
const matterButton = view.group.group_3.matter;
const matterTable = ViewMatterTable.table.table;

test("keeps the galaxy loaded across its Matter reference page", async ({
 page,
}) => {
 const galaxyName = `mref${Date.now().toString(36)}`;
 await prepareGalaxy(page, galaxyName);

 // The modeled values the galaxy was created with, read back from the view.
 await expect(forms.getInput(page, about.group.name.id)).toHaveValue(
  galaxyName,
 );
 await expect(forms.getInput(page, about.constellation.id)).toHaveValue(
  "Aries",
 );

 // The Matter relation navigates to the target's own table page.
 await byTestId(page, testIds.button(matterButton)).click();
 await expect(byTestId(page, testIds.table(matterTable._id))).toHaveCount(1);

 // Coming back restores the galaxy view with every modeled value intact.
 await byTestId(page, testIds.button(ViewMatterTable.actions.back)).click();
 await expect(byTestId(page, testIds.table(matterTable._id))).toHaveCount(0);

 await expect(forms.getInput(page, about.group.name.id)).toHaveValue(
  galaxyName,
 );
 await expect(forms.getInput(page, about.constellation.id)).toHaveValue(
  "Aries",
 );
 await expect(forms.getInput(page, about.originOfName.id)).toHaveValue(
  "Origin...",
 );
 await expect(forms.getInput(page, about.magnitude.id)).toHaveValue("2.34");
 await expect(forms.getInput(page, about.group.real.id)).toBeChecked();
 await expect(forms.getInput(page, about.nakedEye.id)).toBeChecked();
});

/**
 * The legacy "Relation types are present on Access View page" case: dark matter
 * created through the galaxy's operation shows up on its Matter page with its
 * type and mass, and in the Matters access list filtered on that mass.
 */
test("lists created dark matter on the Matter page and the Matters access", async ({
 page,
}) => {
 const galaxyName = `mdark${Date.now().toString(36)}`;
 const mass = String(1000 + (Date.now() % 900000));
 // The number is formatted per locale, so any grouping separator is allowed.
 const shownMass = new RegExp(mass.split("").join("\\D?"));
 await prepareGalaxy(page, galaxyName);

 const operations = view.group.group_3.actionGroup;
 const creator = ViewMatterCreatorForm;
 await byTestId(page, testIds.buttonGroupDropdown(operations._id)).click();
 await byTestId(page, testIds.button(operations.createDarkMatter)).click();
 await forms.setValue(page, creator.form.mass.id, mass);
 await forms.setValue(page, creator.form.shortNote.id, "dark");
 await byTestId(
  page,
  testIds.button(
   creator.actions
    .viewGalaxyViewGroupGroup_3ActionGroupCreateDarkMatterOperationFormCallButton,
  ),
 ).click();
 await expect(forms.getInput(page, view.group.group_3.darkMatter.id)).toHaveValue(
  shownMass,
 );

 await byTestId(page, testIds.button(matterButton)).click();
 const rows = tables.getRows(page, matterTable._id);
 await expect(rows).toHaveCount(1);
 await expect(tables.getColumnCells(page, matterTable._id, "type")).toContainText("dark");
 await expect(tables.getColumnCells(page, matterTable._id, "mass")).toHaveText(shownMass);

 await byTestId(page, testIds.navigation(NavigationItems.matter.id)).click();
 await tables.applyFilters(
  page,
  api,
  matterTable._id,
  byTestId(page, testIds.button(matterTable.toolbarActions.filter)),
  [{ column: "mass", operation: "equal", value: mass }],
 );
 await expect(rows).toHaveCount(1);
 await expect(tables.getColumnCells(page, matterTable._id, "mass")).toHaveText(shownMass);
});

test("reopens the galaxy from its access list after the reference page", async ({
 page,
}) => {
 const galaxyName = `mret${Date.now().toString(36)}`;
 await prepareGalaxy(page, galaxyName);

 await byTestId(page, testIds.button(matterButton)).click();
 await expect(byTestId(page, testIds.table(matterTable._id))).toHaveCount(1);

 // Reaching the record again through the list — rather than the Back action —
 // proves the navigation left no stale page state behind.
 await openGalaxyList(page);
 await openGalaxy(page, galaxyName);
 await expect(forms.getInput(page, about.group.name.id)).toHaveValue(
  galaxyName,
 );
 await expect(tables.getRows(page, view.group.group.stars._id)).toHaveCount(0);
});

/**
 * The legacy case "Removing required primitive value in edit mode not cause
 * validation error in nested validation": the nested star create form reports
 * its own missing name, accepts the star once named, and the galaxy's update
 * then reports both cleared required attributes on their fields (E1, gap
 * 5.3c.1: field-level display of `validation-failed` faults on both engines).
 */
test("reports a cleared required attribute without failing nested validation", async ({
 page,
}) => {
 const galaxyName = `mval${Date.now().toString(36)}`;
 await prepareGalaxy(page, galaxyName);

 // Clearing two required attributes must be reported on those fields.
 await forms.setValue(page, about.group.name.id, "");
 await forms.setValue(page, about.constellation.id, "");

 const starsTable = view.group.group.stars;
 const starName = ViewStarForm.form.name.id;
 const submitStar = byTestId(page, testIds.button(ViewStarForm.actions.create));

 // A nested star submitted without its required name is rejected inside its
 // own create form; the galaxy's cleared attributes do not block it.
 await byTestId(page, testIds.button(starsTable.toolbarActions.create)).click();
 await submitStar.click();
 await expect(byTestId(page, testIds.field(starName))).toContainText(
  "Missing required attribute.",
 );
 await forms.setValue(page, starName, "A");
 await submitStar.click();
 await expect(byTestId(page, testIds.field(starName))).toHaveCount(0);

 await byTestId(page, testIds.button(ViewGalaxyView.actions.update)).click();

 await expect(byTestId(page, testIds.field(about.group.name.id))).toContainText(
  "Missing required attribute.",
 );
 await expect(
  byTestId(page, testIds.field(about.constellation.id)),
 ).toContainText("Missing required attribute.");
});

/**
 * Preserved from the legacy file, which skipped it: while the view is dirty a
 * composition table's Create/Export and row actions are expected to be
 * disabled while Filter stays enabled. Kept skipped so the gap stays visible.
 */
test.skip("disables a composition table's actions while the view is in edit mode", async () => {
 // See the legacy `GodGalaxiesAccessViewPage` spec.
});
