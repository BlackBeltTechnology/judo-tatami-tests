import { expect, test } from "@playwright/test";
import { FormHelper } from "../helpers/FormHelper";
import {
 openGalaxy,
 openGalaxyList,
 prepareGalaxy,
} from "../helpers/GalaxyFlows";
import { TableHelper } from "../helpers/TableHelper";
import { byTestId, testIds } from "../helpers/TestIdHelper";
import {
 ViewGalaxyView,
 ViewMatterTable,
} from "../helpers/visualElementIds/VisualElementIds";

/**
 * Migrated from `GodGalaxiesAccessViewPage`, which reached these affordances
 * through icon glyphs (`󰗣 Matter`, `󰁍 Back`) and MUI label lookups
 * (`getByLabel("Name *")`), and asserted the returned record positionally.
 *
 * The case under test is the tabular-reference *page*: the Matter relation is
 * modeled as a button that navigates to the target's own table page, so leaving
 * the galaxy view and coming back must not lose the loaded record.
 */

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
 * validation error in nested validation" asserts `Missing required attribute.`
 * three times. That prose is the React template's i18n rendering of the
 * backend's validation faults; the runtime drops those faults entirely (gap
 * 5.3c.1 — no field-level validation display, no notification), so the case
 * cannot be expressed on this frontend yet.
 *
 * Kept skipped, written against the intended behaviour, so it runs unchanged
 * once validation display lands. Until then the legacy
 * `GodGalaxiesAccessViewPage` spec keeps this covered on React.
 */
test.skip("reports a cleared required attribute without failing nested validation", async ({
 page,
}) => {
 const galaxyName = `mval${Date.now().toString(36)}`;
 await prepareGalaxy(page, galaxyName);

 // Clearing two required attributes must be reported on those fields.
 await forms.setValue(page, about.group.name.id, "");
 await forms.setValue(page, about.constellation.id, "");

 const starsTable = view.group.group.stars;
 await byTestId(page, testIds.button(starsTable.toolbarActions.create)).click();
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
