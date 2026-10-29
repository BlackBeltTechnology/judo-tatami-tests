import { expect, type Page } from "@playwright/test";
import { ApiHelper } from "./ApiHelper";
import { FormHelper } from "./FormHelper";
import { openRow } from "./GalaxyFlows";
import { TableHelper } from "./TableHelper";
import { byTestId, testIds } from "./TestIdHelper";
import {
  NavigationItems,
  ReadOnlyTestCrewTransferCrewTransfer_Form as CrewForm,
  ReadOnlyTestCrewTransferCrewTransfer_Table as CrewTable,
  ReadOnlyTestEngineTransferEngineTransfer_Form as EngineForm,
  ReadOnlyTestEngineTransferEngineTransfer_Table as EngineTable,
  ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Form as ShipForm,
  ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Table as ShipTable,
} from "./visualElementIds/VisualElementIds";

/**
 * Setup shared by the specs migrated from `SpaceShipReadonly`.
 *
 * The ReadOnlyTest pages model the conditional-behaviour features: `requiredBy`
 * and `enabledBy` attributes that decide, from live data, whether another
 * element is mandatory or editable. Every affordance is addressed through its
 * generated id.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

export const shipForm = ShipForm.spaceShipTransfer_Form;
export const shipFormAttrs = shipForm.attributes;
export const shipFormRelations = shipForm.relations;
export const shipListTable =
  ShipTable.spaceShipTransfer_Table.spaceShipTransfer_Table;

/** Navigates to a table page through its modeled menu item. */
async function openList(
  page: Page,
  navItemId: string,
  tableId: string,
): Promise<void> {
  await api.gotoWithWait(page);
  await byTestId(page, testIds.navigation(navItemId)).click();
  await expect(byTestId(page, testIds.table(tableId))).toHaveCount(1);
}

export async function openSpaceShipList(page: Page): Promise<void> {
  await page.setViewportSize({ width: 1920, height: 1080 });
  await openList(page, NavigationItems.spaceShips.id, shipListTable._id);
}

/** Creates a Crew, whose only modeled attribute is its name. */
export async function createCrew(page: Page, name: string): Promise<void> {
  await openList(
    page,
    NavigationItems.crews.id,
    CrewTable.crewTransfer_Table.crewTransfer_Table._id,
  );
  await byTestId(
    page,
    testIds.button(
      CrewTable.crewTransfer_Table.crewTransfer_Table.toolbarActions.create,
    ),
  ).click();
  await forms.setValue(page, CrewForm.crewTransfer_Form.crewName.id, name);
  await byTestId(page, testIds.button(CrewForm.actions.create)).click();
  await expect(
    byTestId(page, testIds.field(CrewForm.crewTransfer_Form.crewName.id)),
  ).toHaveCount(0);
}

/** Creates an Engine, which additionally carries a numeric performance. */
export async function createEngine(page: Page, name: string): Promise<void> {
  await openList(
    page,
    NavigationItems.engines.id,
    EngineTable.engineTransfer_Table.engineTransfer_Table._id,
  );
  await byTestId(
    page,
    testIds.button(
      EngineTable.engineTransfer_Table.engineTransfer_Table.toolbarActions
        .create,
    ),
  ).click();
  const engine = EngineForm.engineTransfer_Form;
  await forms.setValue(page, engine.name.id, name);
  await forms.setValue(page, engine.enginePerformance.id, "242");
  await byTestId(page, testIds.button(EngineForm.actions.create)).click();
  await expect(byTestId(page, testIds.field(engine.name.id))).toHaveCount(0);
}

/**
 * Opens a single relation's action menu when the field collapses its actions
 * into one (the view page does; the create form renders them inline).
 */
export async function openRelationMenu(
  page: Page,
  fieldId: string,
): Promise<void> {
  const dropdown = byTestId(page, testIds.fieldRole(fieldId, "dropdown"));
  if ((await dropdown.count()) > 0) {
    await dropdown.click();
  }
}

/**
 * Sets a single relation from its selector. The selector's offered rows belong
 * to the link itself, so they are addressed through the field's own id — the
 * same protocol the migrated astronomer relation uses.
 */
export async function setRelationFromSelector(
  page: Page,
  fieldId: string,
  column: string,
  value: string,
): Promise<void> {
  await openRelationMenu(page, fieldId);
  await byTestId(page, testIds.fieldRole(fieldId, "button", "set")).click();
  const selector = byTestId(page, testIds.fieldRole(fieldId, "selector"));
  await expect(selector).toHaveCount(1);

  const rowId = await tables.resolveRenderedRowId(page, fieldId, column, value);
  await byTestId(page, `${rowId}::cell::__check__`)
    .locator('input[type="checkbox"]')
    .check();
  await byTestId(
    page,
    testIds.fieldRole(fieldId, "selector", "confirm"),
  ).click();
  await expect(selector).toHaveCount(0);
  await expect(forms.getInput(page, fieldId)).toHaveValue(new RegExp(value));
}

/** Opens a space ship's view page from the list by filtering on its name. */
export async function openSpaceShip(page: Page, name: string): Promise<void> {
  await openSpaceShipList(page);
  await tables.applyFilter(
    page,
    api,
    shipListTable._id,
    byTestId(page, testIds.button(shipListTable.toolbarActions.filter)),
    name,
    { column: "name" },
  );
  await expect(tables.getRows(page, shipListTable._id)).toHaveCount(1);
  await openRow(page, shipListTable._id, "name", name);
}
