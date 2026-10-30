import { expect, test, type Page } from "@playwright/test";
import { ApiHelper } from "../helpers/ApiHelper";
import { FormHelper } from "../helpers/FormHelper";
import { TableHelper } from "../helpers/TableHelper";
import {
  createCrew,
  createEngine,
  openSpaceShip,
  openRelationMenu,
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
 * Migrated from `SpaceShipReadonly` (deleted), which drove these pages through
 * icon glyphs (`󰆓 Create`, `󰌷`, `󰅀`) and MUI-internal label lookups.
 *
 * The pages model JUDO's conditional-behaviour features:
 *
 * - `requiredBy` — a boolean attribute decides whether another element is
 *   mandatory, so the requirement changes while the form is open.
 * - `enabledBy` — a boolean attribute decides whether a relation may be edited.
 * - `minValueBy`/`maxValueBy` — attributes carry a numeric range.
 *
 * Each is asserted through observable state (the input's `required` flag, the
 * disabled state of the relation and its actions) and through the message the
 * offending field itself reports.
 */

const MISSING = "Missing required attribute.";
const AT_LEAST = "The value must be at least (5).";
const AT_MOST = "The value cannot exceed (125.5).";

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

/** Collects the actor requests whose URL matches, to prove a save was blocked. */
function recordRequests(page: Page, pattern: RegExp): string[] {
  const seen: string[] = [];
  page.on("request", (request) => {
    if (request.method() === "POST" && pattern.test(request.url())) {
      seen.push(request.url());
    }
  });
  return seen;
}

/** Saves the open space ship view and expects the update to be accepted. */
async function updateShip(page: Page): Promise<void> {
  const updated = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ShipView.actions.update)).click(),
    /.*update$/,
  );
  expect(updated.status()).toBe(200);
}

/** Runs one of a view relation's collapsed actions. */
async function runRelationAction(
  page: Page,
  fieldId: string,
  action: string,
): Promise<void> {
  await openRelationMenu(page, fieldId);
  await byTestId(page, testIds.fieldRole(fieldId, "button", action)).click();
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

  // requiredBy also drives a relation: `requiredCrew` makes the crew link
  // mandatory, so its input is flagged required like an attribute's.
  const crewInput = forms.getInput(page, shipFormRelations.crew.id);
  await byTestId(page, testIds.input(shipFormAttrs.updateCrew.id)).check();
  await expect(crewInput).not.toHaveAttribute("required", /.*/);
  await byTestId(page, testIds.input(shipFormAttrs.requiredCrew.id)).check();
  await expect(crewInput).toHaveAttribute("required", /.*/);
});

test("reports requiredBy attributes and relations on the create form", async ({
  page,
}) => {
  test.setTimeout(180_000);
  const names = {
    ship: unique("ship"),
    crew: unique("crew"),
    engine: unique("engine"),
  };
  await createCrew(page, names.crew);
  await createEngine(page, names.engine);
  await openShipCreateForm(page);

  for (const flag of [
    shipFormAttrs.requiredName,
    shipFormAttrs.requiredCrew,
    shipFormAttrs.updateEngine,
    shipFormAttrs.updateCrew,
  ]) {
    await byTestId(page, testIds.input(flag.id)).check();
  }

  // Submitting the empty form is refused on the client: the name and the crew
  // required through requiredBy each report the gap on their own field.
  const creates = recordRequests(page, /create$/);
  await byTestId(page, testIds.button(ShipForm.actions.create)).click();
  await expect(byTestId(page, testIds.field(shipFormAttrs.name.id))).toContainText(MISSING);
  await expect(
    byTestId(page, testIds.field(shipFormRelations.crew.id)),
  ).toContainText(MISSING);
  expect(creates).toHaveLength(0);

  await fillShipBasics(page, names.ship);
  await setRelationFromSelector(page, shipFormRelations.engine.id, "name", names.engine);
  await setRelationFromSelector(page, shipFormRelations.crew.id, "crewName", names.crew);
  const created = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ShipForm.actions.create)).click(),
    /.*create$/,
  );
  expect(created.status()).toBe(200);
});

test("refuses a space ship without its required engine relation", async ({
  page,
}) => {
  const names = { ship: unique("ship") };
  await openShipCreateForm(page);
  await fillShipBasics(page, names.ship);

  // The engine relation is required by the model itself, so leaving it unset
  // must be refused.
  await byTestId(page, testIds.button(ShipForm.actions.create)).click();

  // Asserted through the outcome: the form stays open and no record exists.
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

test("reports requiredBy attributes and relations on a saved space ship", async ({
  page,
}) => {
  test.setTimeout(240_000);
  const names = {
    ship: unique("ship"),
    crew: unique("crew"),
    engine: unique("engine"),
  };
  await createShip(page, names);
  await openSpaceShip(page, names.ship);

  const nameField = byTestId(page, testIds.field(viewAttrs.name.id));
  const crewField = byTestId(page, testIds.field(viewRelations.crew.id));
  const crewInput = forms.getInput(page, viewRelations.crew.id);
  await byTestId(page, testIds.input(viewAttrs.updateEngine.id)).check();
  await byTestId(page, testIds.input(viewAttrs.updateCrew.id)).check();
  await byTestId(page, testIds.input(viewAttrs.requiredName.id)).check();

  // A cleared required name blocks the update and is reported on the field.
  await forms.setValue(page, viewAttrs.name.id, "");
  const updates = recordRequests(page, /update$/);
  await byTestId(page, testIds.button(ShipView.actions.update)).click();
  await expect(nameField).toContainText(MISSING);
  expect(updates).toHaveLength(0);

  await forms.setValue(page, viewAttrs.name.id, names.ship);
  await updateShip(page);
  await expect(forms.getInput(page, viewAttrs.name.id)).toHaveValue(names.ship);

  // While the crew is optional it can be unset and saved empty.
  await runRelationAction(page, viewRelations.crew.id, "unset");
  await expect(crewInput).toHaveValue("");
  await updateShip(page);
  await expect(crewInput).toHaveValue("");

  // Making it required through requiredCrew turns the empty link into a
  // reported gap, alongside a cleared name.
  await byTestId(page, testIds.input(viewAttrs.requiredCrew.id)).check();
  await byTestId(page, testIds.button(ShipView.actions.update)).click();
  await expect(crewField).toContainText(MISSING);

  await forms.setValue(page, viewAttrs.name.id, "");
  await byTestId(page, testIds.button(ShipView.actions.update)).click();
  // `requiredCrew` is a UI-model requirement the backend does not know, so the
  // update may be sent; what matters is that both gaps are reported.
  await expect(nameField).toContainText(MISSING);
  await expect(crewField).toContainText(MISSING);

  await forms.setValue(page, viewAttrs.name.id, names.ship);
  await setRelationFromSelector(page, viewRelations.crew.id, "crewName", names.crew);
  await updateShip(page);
  await expect(crewInput).toHaveValue(new RegExp(names.crew));

  // A required link offers no way to empty it: only Set stays in its menu.
  await expect(crewInput).toHaveAttribute("required", /.*/);
  await openRelationMenu(page, viewRelations.crew.id);
  await expect(
    byTestId(page, testIds.fieldRole(viewRelations.crew.id, "button", "set")),
  ).toBeVisible();
  for (const action of ["unset", "delete"]) {
    await expect(
      byTestId(page, testIds.fieldRole(viewRelations.crew.id, "button", action)),
    ).toHaveCount(0);
  }
});

test("disables read-only relations and their actions through enabledBy", async ({
  page,
}) => {
  test.setTimeout(180_000);
  const names = {
    ship: unique("ship"),
    crew: unique("crew"),
    engine: unique("engine"),
  };
  await createShip(page, names);
  await openSpaceShip(page, names.ship);

  const relations = [viewRelations.crew.id, viewRelations.engine.id];
  const flags = [viewAttrs.updateCrew.id, viewAttrs.updateEngine.id];
  /** Expects each relation's input, view action and action menu state. */
  const expectRelations = async (
    input: boolean,
    view: boolean,
    menu: boolean,
  ): Promise<void> => {
    for (const field of relations) {
      for (const [locator, enabled] of [
        [forms.getInput(page, field), input],
        [byTestId(page, testIds.fieldRole(field, "button", "view")), view],
        [byTestId(page, testIds.fieldRole(field, "dropdown")), menu],
      ] as const) {
        await (enabled
          ? expect(locator).toBeEnabled()
          : expect(locator).toBeDisabled());
      }
    }
  };

  for (const flag of flags) {
    await expect(byTestId(page, testIds.input(flag))).not.toBeChecked();
  }
  // Locked: nothing editable, but navigating to the target stays offered.
  await expectRelations(false, true, false);

  for (const flag of flags) {
    await byTestId(page, testIds.input(flag)).check();
  }
  await updateShip(page);
  await expectRelations(true, true, true);

  // Locking again while the owner holds unsaved changes: the links lock at
  // once, and leaving through a relation's view action is not offered until
  // the change is saved.
  for (const flag of flags) {
    await byTestId(page, testIds.input(flag)).uncheck();
  }
  await expectRelations(false, false, false);
  await updateShip(page);
  await expectRelations(false, true, false);
});

/**
 * The modeled range lives in the UI model as `minValueBy`/`maxValueBy`, which
 * point at *attributes* carrying the bounds (here 5 and 125.5) — so it is a
 * client-side constraint by construction and the backend accepts out-of-range
 * values. Both engines enforce it on the create form and on the view (E2).
 */
test("enforces the modeled numeric range of the space ship attributes", async ({
  page,
}) => {
  test.setTimeout(240_000);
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
  const creates = recordRequests(page, /create$/);
  for (const [attr, low, high] of [
    [shipFormAttrs.diameter, "1", "1000"],
    [shipFormAttrs.lenght, "4.99", "125.51"],
    [shipFormAttrs.mass, "-2", "25000"],
  ] as const) {
    const field = byTestId(page, testIds.field(attr.id));
    await forms.setValue(page, attr.id, low);
    await expect(field).toContainText(AT_LEAST);
    await forms.setValue(page, attr.id, high);
    await expect(field).toContainText(AT_MOST);
  }

  // An out-of-range value blocks the save rather than reaching the API.
  await byTestId(page, testIds.button(ShipForm.actions.create)).click();
  await expect(
    byTestId(page, testIds.field(shipFormAttrs.mass.id)),
  ).toContainText(AT_MOST);
  expect(creates).toHaveLength(0);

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

  // An in-range edit is saved as usual.
  for (const [attr, value] of [
    [viewAttrs.diameter, "7"],
    [viewAttrs.lenght, "8"],
    [viewAttrs.mass, "9"],
  ] as const) {
    await forms.setValue(page, attr.id, value);
  }
  await updateShip(page);
  await expect(forms.getInput(page, viewAttrs.diameter.id)).toHaveValue("7");
  await expect(forms.getInput(page, viewAttrs.lenght.id)).toHaveValue("8");
  await expect(forms.getInput(page, viewAttrs.mass.id)).toHaveValue("9");

  // The view enforces the same range on update; an in-range value is saved.
  const updates = recordRequests(page, /update$/);
  for (const [attr, low, high, valid] of [
    [viewAttrs.diameter, "2", "2225", "125.5"],
    [viewAttrs.lenght, "4.99", "125.51", "5"],
    [viewAttrs.mass, "-10", "100000", "10"],
  ] as const) {
    const field = byTestId(page, testIds.field(attr.id));
    for (const [value, message] of [
      [low, AT_LEAST],
      [high, AT_MOST],
    ] as const) {
      await forms.setValue(page, attr.id, value);
      await expect(field).toContainText(message);
      await byTestId(page, testIds.button(ShipView.actions.update)).click();
      await expect(field).toContainText(message);
    }
    expect(updates).toHaveLength(0);
    await forms.setValue(page, attr.id, valid);
    await updateShip(page);
    updates.length = 0;
    await expect(forms.getInput(page, attr.id)).toHaveValue(valid);
  }

  await expect(forms.getInput(page, viewAttrs.diameter.id)).toHaveValue("125.5");
  await expect(forms.getInput(page, viewAttrs.lenght.id)).toHaveValue("5");
  await expect(forms.getInput(page, viewAttrs.mass.id)).toHaveValue("10");
});

/**
 * Preserved from the legacy file, which skipped it: while a view is dirty the
 * relation table's own actions are expected to be disabled. Kept skipped so the
 * coverage gap stays visible rather than silently disappearing in the
 * migration.
 */
test.skip("disables a relation table's actions while the view is in edit mode", async () => {
  // Legacy `SpaceShipReadonly` (skipped there too): on the ship view's
  // Mission table, Filter/Create are expected to be disabled while Add/Clear
  // stay enabled during edit mode, and all four enabled after Update.
});
