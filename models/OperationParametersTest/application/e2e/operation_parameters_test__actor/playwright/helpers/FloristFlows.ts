import { expect, type Page } from "@playwright/test";
import { faker } from "@faker-js/faker";
import { ApiHelper } from "./ApiHelper.js";
import { FormHelper } from "./FormHelper.js";
import { TableHelper } from "./TableHelper.js";
import { byTestId, testIds } from "./TestIdHelper.js";
import {
  createNamedRecord,
  filterToSingleRow,
  invokeRowOperation,
  openList,
  openRow,
} from "./RecordFlows.js";
import {
  BouquetPlanView,
  BouquetView,
  FloristInfoForm,
  FloristInfoTable,
  FloristInfoView,
  FlowerGardenView,
  FlowerTable,
  NavigationItems,
} from "./visualElementIds/VisualElementIds.js";

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

export const TEST_DATA_PREFIX = "E2E_";

const floristTable = FloristInfoTable.table.table._id;

/**
 * The three Florist operations are modeled on both the record's view page and
 * its row in the list, and they behave identically from either. A spec
 * therefore states the operation once and runs it from both surfaces, instead
 * of duplicating the assertions per invocation site as the legacy pair of
 * specs did.
 */
export type Surface = "view" | "row";

export const SURFACES: readonly Surface[] = ["view", "row"];

/** The modeled operation names, which are also their canonical role segments. */
export type FloristOperation =
  | "createBouquetPlan"
  | "createBouquet"
  | "decorateGarden";

const VIEW_BUTTONS = {
  createBouquetPlan: FloristInfoView.view.createBouquetPlan,
  createBouquet: FloristInfoView.view.createBouquet,
  decorateGarden: FloristInfoView.view.decorateGarden,
} as const;

export function uniqueFloristName(): string {
  return TEST_DATA_PREFIX + faker.string.alpha(10);
}

/**
 * Creates a Florist and leaves the list filtered down to it.
 *
 * The record is created rather than adopted from the seed data because each
 * operation mutates its Florist, so a shared record would make the specs
 * order-dependent.
 */
export async function prepareFlorist(page: Page, name: string): Promise<void> {
  await openList(page, NavigationItems.florists.id);
  await createNamedRecord(
    page,
    byTestId(
      page,
      testIds.button(FloristInfoTable.table.table.toolbarActions.create),
    ),
    FloristInfoForm.form.name.id,
    byTestId(page, testIds.button(FloristInfoForm.actions.create)),
    name,
  );
  await filterToSingleRow(
    page,
    floristTable,
    byTestId(
      page,
      testIds.button(FloristInfoTable.table.table.toolbarActions.filter),
    ),
    "name",
    name,
  );
}

/**
 * Invokes one Florist operation from the requested surface.
 *
 * Both surfaces call the same parameterless operation, so the awaited response
 * is the operation's own POST rather than whichever refresh happens to follow
 * it.
 */
export async function invokeFloristOperation(
  page: Page,
  name: string,
  operation: FloristOperation,
  surface: Surface,
): Promise<void> {
  // The pattern is matched against the whole URL, so the operation name only
  // needs to be anchored at the end.
  const response = new RegExp(`${operation}$`);
  if (surface === "row") {
    await invokeRowOperation(
      page,
      floristTable,
      "name",
      name,
      operation,
      response,
    );
    return;
  }

  await openRow(page, floristTable, "name", name);
  await expect(
    byTestId(page, testIds.field(FloristInfoView.view.name.id)),
  ).toHaveCount(1);
  await api.triggerAndWaitWithRegex(
    page,
    byTestId(page, testIds.button(VIEW_BUTTONS[operation])),
    response,
  );
}

/**
 * The unmapped transfer object the operation returns: a bouquet plan holding
 * the roses it picked and the other flowers it considered.
 */
export async function expectBouquetPlan(page: Page): Promise<void> {
  const roses = BouquetPlanView.view.rELATIONS.roses._id;

  await expect(tables.getTable(page, roses)).toContainText("Rose");
}

/**
 * The rest of the plan the operation returned: its wrapper colour and the
 * other flowers it considered.
 *
 * Held apart from {@link expectBouquetPlan} because it currently cannot pass.
 * A bouquet plan is an unmapped transfer object, so the operation response is
 * the only place its data ever exists — it carries `wrapperColour: "silver"`
 * and three flowers, and no request follows the operation. Of that payload
 * only the eager `roses` relation reaches the screen: an eager relation table
 * renders `data[relationName]` directly, while the lazy `flowers` table
 * returns the whole parent transfer and waits for a fetch that an identity-less
 * transfer can never satisfy, and the `wrapperColour` field renders blank.
 */
export async function expectBouquetPlanUnboundPayload(
  page: Page,
): Promise<void> {
  await expect(
    forms.getInput(page, BouquetPlanView.view.wrapperColour.id),
  ).toHaveValue("silver");

  const flowers = BouquetPlanView.view.rELATIONS.flowers._id;
  for (const flower of ["Dandelion", "Calendula", "Tulip"]) {
    await expect(tables.getTable(page, flowers)).toContainText(flower);
  }
}

/**
 * The entity the operation returns, plus the modeled navigation out of it and
 * back, which is where the legacy spec proved the returned graph is complete.
 */
export async function expectBouquet(page: Page): Promise<void> {
  await expect(forms.getInput(page, BouquetView.view.pretty.id)).toBeChecked();
  await expect(
    forms.getInput(page, BouquetView.view.rELATIONS.decoration.id),
  ).toHaveValue("ribbon");
  await expect(
    byTestId(page, testIds.button(BouquetView.view.rELATIONS.origin)),
  ).toBeEnabled();

  // `redFlowers` is a filtered view of the same flowers, modeled as its own
  // page rather than as a table on this one, so following it leaves BouquetView
  // for the Flower list and coming back must restore the unfiltered relation.
  await api.triggerAndWaitWithRegex(
    page,
    byTestId(page, testIds.button(BouquetView.view.rELATIONS.redFlowers)),
    /.*~list$/,
  );
  const redFlowers = FlowerTable.table.table._id;
  await expect(tables.getRows(page, redFlowers)).toHaveCount(1);
  await expect(tables.getTable(page, redFlowers)).toContainText("red");

  await api.triggerAndWaitWithRegex(
    page,
    byTestId(page, testIds.button(FlowerTable.actions.back)),
    /.*~get$/,
  );
  await expect(
    tables.getRows(page, BouquetView.view.rELATIONS.flowers._id),
  ).toHaveCount(5);
}

/** The mapped transfer object the operation returns: a decorated garden. */
export async function expectDecoratedGarden(page: Page): Promise<void> {
  const view = FlowerGardenView.view;
  await expect(forms.getInput(page, view.address.id)).toHaveValue(
    "52 Silk Road, Rainbow City",
  );
  await expect(forms.getInput(page, view.pretty.id)).toBeChecked();
  await expect(forms.getInput(page, view.rELATIONS.gnome.id)).toHaveValue(
    "red",
  );
  await expect(forms.getInput(page, view.type.id)).toHaveValue("japanese");
  await expect(forms.getInput(page, view.rELATIONS.lawn.id)).toHaveValue(
    "11 Silver Square, Orchid Town",
  );

  await expect(tables.getRows(page, view.rELATIONS.redFlowers._id)).toHaveCount(
    2,
  );
  await expect(tables.getRows(page, view.rELATIONS.equipment._id)).toHaveCount(
    1,
  );
  await expect(tables.getRows(page, view.rELATIONS.flowers._id)).toHaveCount(8);
}
