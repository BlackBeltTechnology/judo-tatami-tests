import { expect, test, type Page } from "@playwright/test";
import { ApiHelper } from "../helpers/ApiHelper";
import { FormHelper } from "../helpers/FormHelper";
import { TableHelper } from "../helpers/TableHelper";
import { byTestId, testIds } from "../helpers/TestIdHelper";
import { prepareGalaxy, selectRenderedRows } from "../helpers/GalaxyFlows";
import {
  ViewGalaxyView,
  ViewMatterCreatorForm,
  ViewMatterTable,
} from "../helpers/visualElementIds/VisualElementIds";

/**
 * Covers the Galaxy's Matter side: three operations whose input is an unmapped
 * transfer object, each grouped under the same modeled button group, and the
 * Matter collection page they feed.
 *
 * Migrated from the legacy `ActionGroupMainFunctionality` spec, which drove the
 * operations through icon glyphs ('󰵲 Create Matter 󰅀') and asserted results with
 * `getByLabel`. Every affordance here is addressed through its generated id.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const matterGroup = ViewGalaxyView.view.group.group_3;
const operations = matterGroup.actionGroup;
const creatorForm = ViewMatterCreatorForm.form;
const creatorActions = ViewMatterCreatorForm.actions;
const matterTable = ViewMatterTable.table.table;

/**
 * The three operations share one input form, but each calling location gets its
 * own submit button, so the id says both which operation runs and where it was
 * invoked from.
 */
const MATTER_KINDS = [
  {
    name: "dark matter",
    operation: operations.createDarkMatter,
    submit:
      creatorActions.viewGalaxyViewGroupGroup_3ActionGroupCreateDarkMatterOperationFormCallButton,
    display: matterGroup.darkMatter.id,
    shortNote: "dark",
  },
  {
    name: "intergalactic dust",
    operation: operations.createIntergalacticDust,
    submit:
      creatorActions.viewGalaxyViewGroupGroup_3ActionGroupCreateIntergalacticDustOperationFormCallButton,
    display: matterGroup.intergalacticDust.id,
    shortNote: "interGal",
  },
  {
    name: "interstellar medium",
    operation: operations.createInterstellarMedium,
    submit:
      creatorActions.viewGalaxyViewGroupGroup_3ActionGroupCreateInterstellarMediumOperationFormCallButton,
    display: matterGroup.interstellarMedium.id,
    shortNote: "interStel",
  },
] as const;

/** Kept free of thousands separators so the assertion is not locale-dependent. */
const MASS = "321";

/** The runtime's shared confirmation dialog for bulk operations. */
const BULK_DIALOG = "confirmation";

/**
 * Runs one Matter operation. The modeled group renders as a dropdown — it
 * declares no featured actions — so its members only mount once the trigger is
 * opened. This is the same affordance the legacy spec addressed as '󰵲 Create
 * Matter 󰅀', with the caret standing for exactly this dropdown.
 */
async function callMatterOperation(
  page: Page,
  kind: (typeof MATTER_KINDS)[number],
): Promise<void> {
  await byTestId(page, testIds.buttonGroupDropdown(operations._id)).click();
  await byTestId(page, testIds.button(kind.operation)).click();

  await expect(byTestId(page, testIds.field(creatorForm.mass.id))).toHaveCount(
    1,
  );
  await forms.setValue(page, creatorForm.mass.id, MASS);
  await forms.setValue(page, creatorForm.shortNote.id, kind.shortNote);
  await byTestId(page, testIds.button(kind.submit)).click();
}

/**
 * Checks every rendered row's selection box. The test-id vocabulary has no
 * header select-all affordance, and selecting by identifier would need the rows'
 * transfers, so the rendered rows are addressed through their own canonical ids.
 */
test("creates matter through operations taking an unmapped transfer object", async ({
  page,
}) => {
  const name = `Matter-${Date.now()}`;

  await prepareGalaxy(page, name);

  for (const kind of MATTER_KINDS) {
    await callMatterOperation(page, kind);
    await expect(
      forms.getInput(page, kind.display),
      `${kind.name} is reported back on the galaxy`,
    ).toHaveValue(new RegExp(MASS));
  }
});

test("removes and deletes matter from the collection page", async ({
  page,
}) => {
  const name = `MatterCollection-${Date.now()}`;

  await prepareGalaxy(page, name);
  for (const kind of MATTER_KINDS) {
    await callMatterOperation(page, kind);
  }

  await byTestId(page, testIds.button(matterGroup.matter)).click();
  await expect(byTestId(page, testIds.table(matterTable._id))).toHaveCount(1);
  await expect(tables.getRows(page, matterTable._id)).toHaveCount(3);

  // Filtering on the shared mass proves the three operations wrote the same
  // measured value, and narrows the bulk delete to this test's own records.
  await tables.applyFilter(
    page,
    api,
    matterTable._id,
    byTestId(page, testIds.button(matterTable.toolbarActions.filter)),
    MASS,
    { column: "mass" },
  );
  await expect(tables.getRows(page, matterTable._id)).toHaveCount(3);

  await selectRenderedRows(page, matterTable._id);
  await byTestId(
    page,
    testIds.button(matterTable.toolbarActions.bulkDelete),
  ).click();
  // Bulk operations run behind the runtime's shared confirmation dialog, which
  // then reports progress; the table is only settled once it closes.
  await byTestId(page, testIds.dialogConfirm(BULK_DIALOG)).click();
  await expect(byTestId(page, testIds.dialog(BULK_DIALOG))).toHaveCount(0, {
    timeout: 30_000,
  });
  await byTestId(
    page,
    testIds.button(matterTable.toolbarActions.refresh),
  ).click();
  await tables.expectEmpty(page, matterTable._id);

  // Deleting the targets clears every field that reported them.
  await byTestId(page, testIds.button(ViewMatterTable.actions.back)).click();
  for (const kind of MATTER_KINDS) {
    await expect(
      forms.getInput(page, kind.display),
      `${kind.name} is cleared once its target is deleted`,
    ).toHaveValue("");
  }
});
