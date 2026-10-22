import { expect, test, type Page } from "@playwright/test";
import { ApiHelper } from "../helpers/ApiHelper";
import { FormHelper } from "../helpers/FormHelper";
import { TableHelper } from "../helpers/TableHelper";
import {
  createCrew,
  createEngine,
  openSpaceShip,
  openSpaceShipList,
  setRelationFromSelector,
  shipFormAttrs,
  shipFormRelations,
  shipListTable,
} from "../helpers/SpaceShipFlows";
import { byTestId, testIds } from "../helpers/TestIdHelper";
import {
  ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Form as ShipForm,
  ReadOnlyTestSpaceShipTransferSpaceShipTransfer_View_Edit as ShipView,
} from "../helpers/visualElementIds/VisualElementIds";

/**
 * Migrated from `SpaceShipReadonly`, which drove these pages through icon
 * glyphs (`󰆓 Create`, `󰌷`, `󰅀`) and MUI-internal label lookups.
 *
 * The pages model JUDO's conditional-behaviour features:
 *
 * - `requiredBy` — a boolean attribute decides whether another element is
 *   mandatory, so the requirement changes while the form is open.
 * - `enabledBy` — a boolean attribute decides whether a relation may be edited.
 *
 * Both are asserted through observable state (the input's `required` flag, the
 * disabled state of the relation and of its actions) plus the contract the
 * backend enforces, rather than through rendered validation prose: the runtime
 * has no field-level validation display, so the legacy
 * "Missing required attribute." assertions could only ever pass on React.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const viewAttrs = ShipView.spaceShipTransfer_View_Edit.attributes;
const viewRelations = ShipView.spaceShipTransfer_View_Edit.relations;

function unique(prefix: string): string {
  return `${prefix}${Date.now().toString(36)}${Math.floor(Math.random() * 1e4)}`;
}

/** Fills the ship attributes that are mandatory regardless of `requiredBy`. */
async function fillShipBasics(page: Page, name: string): Promise<void> {
  await forms.setValue(page, shipFormAttrs.name.id, name);
  await forms.setValue(page, shipFormAttrs.diameter.id, "123");
  await forms.setValue(page, shipFormAttrs.lenght.id, "123");
  await forms.setValue(page, shipFormAttrs.mass.id, "123");
  await forms.setTemporalValue(page, shipFormAttrs.firstTrip.id, "03/15/2025 10:11:12");
}

/** Opens the modeled create form of the space ship list. */
async function openShipCreateForm(page: Page): Promise<void> {
  await openSpaceShipList(page);
  await byTestId(
    page,
    testIds.button(shipListTable.toolbarActions.create),
  ).click();
  await expect(
    byTestId(page, testIds.field(shipFormAttrs.name.id)),
  ).toHaveCount(1);
}

/**
 * Both relations are gated by their own `enabledBy` attribute, so they have to
 * be unlocked before they can be set, and are locked again afterwards — which
 * is what the read-only assertions below then observe.
 */
async function setBothRelations(
  page: Page,
  crewName: string,
  engineName: string,
): Promise<void> {
  await byTestId(page, testIds.input(shipFormAttrs.updateCrew.id)).check();
  await byTestId(page, testIds.input(shipFormAttrs.updateEngine.id)).check();

  await setRelationFromSelector(
    page,
    shipFormRelations.engine.id,
    "name",
    engineName,
  );
  await setRelationFromSelector(
    page,
    shipFormRelations.crew.id,
    "crewName",
    crewName,
  );
}

/** Creates a ship with both relations set and both `enabledBy` flags cleared. */
async function createShip(
  page: Page,
  names: { ship: string; crew: string; engine: string },
): Promise<void> {
  await createCrew(page, names.crew);
  await createEngine(page, names.engine);
  await openShipCreateForm(page);
  await fillShipBasics(page, names.ship);
  await setBothRelations(page, names.crew, names.engine);

  await byTestId(page, testIds.input(shipFormAttrs.updateCrew.id)).uncheck();
  await byTestId(page, testIds.input(shipFormAttrs.updateEngine.id)).uncheck();

  const created = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ShipForm.actions.create)).click(),
    /.*create$/,
  );
  expect(created.status()).toBe(200);
}

test("makes a field mandatory from live data through requiredBy", async ({
  page,
}) => {
  await openShipCreateForm(page);
  const nameInput = forms.getInput(page, shipFormAttrs.name.id);

  // The modeled requirement is off, so the name carries no required flag.
  await expect(nameInput).not.toHaveAttribute("required", /.*/);

  await byTestId(page, testIds.input(shipFormAttrs.requiredName.id)).check();
  await expect(nameInput).toHaveAttribute("required", /.*/);

  // Turning the driving attribute back off releases the requirement again.
  await byTestId(page, testIds.input(shipFormAttrs.requiredName.id)).uncheck();
  await expect(nameInput).not.toHaveAttribute("required", /.*/);
});

test("refuses a space ship without its required engine relation", async ({
  page,
}) => {
  const names = { ship: unique("ship") };
  await openShipCreateForm(page);
  await fillShipBasics(page, names.ship);

  // The engine relation is required by the model itself, so leaving it unset
  // must be refused. (`requiredBy`, by contrast, is a UI-model requirement the
  // backend does not know: the runtime cannot enforce it until gap 5.3c.1 lands,
  // which is why only its *display* is asserted above.)
  await byTestId(page, testIds.button(ShipForm.actions.create)).click();

  // Asserted through the outcome rather than a rejected request: the runtime
  // posts and is answered 400 while React validates on the client and sends
  // nothing. Both must keep the form open and create no record.
  await expect(
    byTestId(page, testIds.field(shipFormAttrs.name.id)),
  ).toHaveCount(1);

  await openSpaceShipList(page);
  await tables.applyFilter(
    page,
    api,
    shipListTable._id,
    byTestId(page, testIds.button(shipListTable.toolbarActions.filter)),
    names.ship,
    { column: "name" },
  );
  await tables.expectEmpty(page, shipListTable._id);
});

test("locks a relation and its editing actions through enabledBy", async ({
  page,
}) => {
  await openShipCreateForm(page);
  const engineField = shipFormRelations.engine.id;
  const crewField = shipFormRelations.crew.id;

  // Both driving attributes start false, so both relations are locked.
  for (const field of [engineField, crewField]) {
    await expect(forms.getInput(page, field)).toBeDisabled();
    await expect(
      byTestId(page, testIds.fieldRole(field, "button", "set")),
    ).toBeDisabled();
  }

  await byTestId(page, testIds.input(shipFormAttrs.updateEngine.id)).check();
  await expect(forms.getInput(page, engineField)).toBeEnabled();
  await expect(
    byTestId(page, testIds.fieldRole(engineField, "button", "set")),
  ).toBeEnabled();
  // The crew is driven by its own attribute and stays locked.
  await expect(forms.getInput(page, crewField)).toBeDisabled();

  await byTestId(page, testIds.input(shipFormAttrs.updateCrew.id)).check();
  await expect(forms.getInput(page, crewField)).toBeEnabled();

  await byTestId(page, testIds.input(shipFormAttrs.updateEngine.id)).uncheck();
  await expect(forms.getInput(page, engineField)).toBeDisabled();
  await expect(forms.getInput(page, crewField)).toBeEnabled();
});

test("keeps requiredBy and enabledBy live on a saved space ship", async ({
  page,
}) => {
  const names = {
    ship: unique("ship"),
    crew: unique("crew"),
    engine: unique("engine"),
  };
  await createShip(page, names);
  await openSpaceShip(page, names.ship);

  await expect(forms.getInput(page, viewAttrs.name.id)).toHaveValue(names.ship);

  // Saved with both flags cleared, so both relations are locked on the view.
  await expect(forms.getInput(page, viewRelations.crew.id)).toBeDisabled();
  await expect(forms.getInput(page, viewRelations.engine.id)).toBeDisabled();

  // Navigating to a locked relation's target mutates nothing and stays offered.
  await expect(
    byTestId(page, testIds.fieldRole(viewRelations.crew.id, "button", "view")),
  ).toBeEnabled();

  await byTestId(page, testIds.input(viewAttrs.updateCrew.id)).check();
  await expect(forms.getInput(page, viewRelations.crew.id)).toBeEnabled();

  // requiredBy is equally live here: the name becomes mandatory in place.
  await byTestId(page, testIds.input(viewAttrs.requiredName.id)).check();
  await expect(forms.getInput(page, viewAttrs.name.id)).toHaveAttribute(
    "required",
    /.*/,
  );

  // The staged flags make the record dirty and are persisted by its own update.
  const updated = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ShipView.actions.update)).click(),
    /.*update$/,
  );
  expect(updated.status()).toBe(200);
  await expect(forms.getInput(page, viewRelations.crew.id)).toBeEnabled();
});

/**
 * The modeled range lives in the UI model as `minValueBy`/`maxValueBy`, which
 * point at *attributes* carrying the bounds (here 5 and 125.5) — so it is a
 * client-side constraint by construction and the backend accepts out-of-range
 * values (verified live: a diameter of 1 answers 200). The runtime resolves
 * those references but no input consumes them, so nothing enforces or reports
 * the range yet.
 *
 * Written against the intended behaviour and skipped, like the JNG-5777 case,
 * so it runs unchanged once `minValueBy`/`maxValueBy` are honoured. Until then
 * the legacy `SpaceShipReadonly` spec keeps this coverage on React.
 */
test.skip("enforces the modeled numeric range of the space ship attributes", async ({
  page,
}) => {
  const names = {
    ship: unique("ship"),
    crew: unique("crew"),
    engine: unique("engine"),
  };
  await createCrew(page, names.crew);
  await createEngine(page, names.engine);
  await openShipCreateForm(page);
  await fillShipBasics(page, names.ship);
  await setBothRelations(page, names.crew, names.engine);

  // Each bound is reported on the offending field itself, not page-wide.
  const diameterField = byTestId(
    page,
    testIds.field(shipFormAttrs.diameter.id),
  );
  await forms.setValue(page, shipFormAttrs.diameter.id, "1");
  await expect(diameterField).toContainText("The value must be at least (5).");

  await forms.setValue(page, shipFormAttrs.diameter.id, "1000");
  await expect(diameterField).toContainText("The value cannot exceed (125.5).");

  // An out-of-range value must also block the save rather than reach the API.
  await byTestId(page, testIds.button(ShipForm.actions.create)).click();
  await expect(diameterField).toContainText("The value cannot exceed (125.5).");

  await forms.setValue(page, shipFormAttrs.diameter.id, "5");
  await forms.setValue(page, shipFormAttrs.lenght.id, "125.5");
  await forms.setValue(page, shipFormAttrs.mass.id, "15");
  const created = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ShipForm.actions.create)).click(),
    /.*create$/,
  );
  expect(created.status()).toBe(200);

  // The accepted boundary values survive the round trip, decimals included.
  await openSpaceShip(page, names.ship);
  await expect(forms.getInput(page, viewAttrs.diameter.id)).toHaveValue("5");
  await expect(forms.getInput(page, viewAttrs.lenght.id)).toHaveValue("125.5");
  await expect(forms.getInput(page, viewAttrs.mass.id)).toHaveValue("15");
});

/**
 * Preserved from the legacy file, which skipped it: while a view is dirty the
 * relation table's own actions are expected to be disabled. Kept skipped so the
 * coverage gap stays visible rather than silently disappearing in the
 * migration.
 */
test.skip("disables a relation table's actions while the view is in edit mode", async () => {
  // See the legacy `SpaceShipReadonly` spec: Filter/Create are expected to be
  // disabled while Add/Clear stay enabled during edit mode.
});
