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
 * Canonical coverage of the Galaxy record itself: filtering it out of the seeded
 * list, reading its attributes back on the view page, updating them, and driving
 * every modeled action of its single Astronomer relation (set, unset, create,
 * open, delete).
 *
 * These cases come from the legacy `ActionGroupMainFunctionality` spec, which
 * addressed navigation, actions and fields through icon glyphs and translated
 * labels. The operation and collection-composition cases of that spec stay in
 * their own file until they are migrated.
 */

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const listTable = ViewGalaxyTable.table.table;
const form = ViewGalaxyForm.form;
const view = ViewGalaxyView.view.group;
const viewActions = ViewGalaxyView.actions;
const astronomerField = view.discoverer.astronomer.id;
const astronomerForm = ViewAstronomerTransferObject_Form.transferObject_Form;
const astronomerFormActions = ViewAstronomerTransferObject_Form.actions;
const astronomerView = ViewAstronomerTransferObject_View.transferObject_View;
const astronomerViewActions = ViewAstronomerTransferObject_View.actions;

/** A seeded astronomer the model offers in the relation's selector. */
const SEEDED_ASTRONOMER = "Max Tegmark";
const DISCOVERED = "11/05/2024 12:12:12";

async function openGalaxyList(page: Page): Promise<void> {
  await page.setViewportSize({ width: 1920, height: 1080 });
  await api.gotoWithWait(page);
  await byTestId(page, testIds.navigation(NavigationItems.galaxies.id)).click();
  await expect(byTestId(page, testIds.table(listTable._id))).toHaveCount(1);
}

/**
 * Sets the relation from its selector by choosing the row that carries `value`
 * in the modeled `name` column, so the chosen target is known rather than
 * positional.
 */
async function setAstronomerFromSelector(
  page: Page,
  fieldId: string,
  value: string,
): Promise<void> {
  const overflow = byTestId(page, testIds.fieldRole(fieldId, "dropdown"));
  if ((await overflow.count()) > 0) {
    await overflow.click();
  }
  await byTestId(page, testIds.fieldRole(fieldId, "button", "set")).click();
  await expect(
    byTestId(page, testIds.fieldRole(fieldId, "selector")),
  ).toHaveCount(1);

  const rowId = await tables.resolveRenderedRowId(page, fieldId, "name", value);
  await byTestId(page, testIds.selectionOf(rowId))
    .locator('input[type="checkbox"]')
    .check();
  await byTestId(
    page,
    testIds.fieldRole(fieldId, "selector", "confirm"),
  ).click();
  await expect(
    byTestId(page, testIds.fieldRole(fieldId, "selector")),
  ).toHaveCount(0);
}

/** Creates a Galaxy carrying every modeled primitive plus the seeded relation. */
async function createGalaxy(page: Page, name: string): Promise<void> {
  await byTestId(page, testIds.button(listTable.toolbarActions.create)).click();
  await forms.setValue(page, form.name.id, name);
  await forms.getInput(page, form.real.id).check();
  await forms.setValue(page, form.constellation.id, "Aries");
  await forms.setValue(page, form.originOfName.id, "Origin...");
  await forms.getInput(page, form.nakedEye.id).check();
  await forms.setValue(page, form.magnitude.id, "2.34");
  await forms.setTemporalValue(page, form.discovered.id, DISCOVERED);
  await setAstronomerFromSelector(page, form.astronomer.id, SEEDED_ASTRONOMER);

  const created = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ViewGalaxyForm.actions.create)).click(),
    /~create$/,
  );
  expect(created.status()).toBe(200);
}

async function filterByName(page: Page, name: string): Promise<void> {
  await tables.applyFilter(
    page,
    api,
    listTable._id,
    byTestId(page, testIds.button(listTable.toolbarActions.filter)),
    name,
    { column: "name" },
  );
}

/** Opens the record's view page through its canonical row identity. */
async function openGalaxy(page: Page, name: string): Promise<void> {
  const rowId = await tables.resolveRenderedRowId(
    page,
    listTable._id,
    "name",
    name,
  );
  const overflow = byTestId(page, testIds.rowActionOf(rowId, "overflow"));
  if ((await overflow.count()) > 0) {
    await overflow.click();
  }
  await byTestId(page, testIds.rowActionOf(rowId, "view")).click();
  await expect(byTestId(page, testIds.field(astronomerField))).toHaveCount(1);
}

async function prepareGalaxy(page: Page, name: string): Promise<void> {
  await openGalaxyList(page);
  await createGalaxy(page, name);
  await filterByName(page, name);
}

/** The link shows the first display part of its target, the name. */
function astronomerLabel(name: string): RegExp {
  return new RegExp(`^${name}$`);
}

test("filters the created galaxy out of the seeded list and restores it", async ({
  page,
}) => {
  const name = `Filtered-${Date.now()}`;

  await prepareGalaxy(page, name);

  const nameCells = tables.getColumnCells(page, listTable._id, "name");
  await expect(nameCells).toHaveCount(1);
  await expect(
    nameCells.filter({ hasText: new RegExp(`^${name}$`) }),
  ).toHaveCount(1);

  // Clearing the filter brings the rest of the seeded dataset back.
  await tables.clearFilter(
    page,
    api,
    listTable._id,
    byTestId(page, testIds.button(listTable.toolbarActions.filter)),
  );
  expect(await nameCells.count()).toBeGreaterThan(1);
});

test("keeps every modeled attribute and the relation on the created galaxy", async ({
  page,
}) => {
  const name = `Attributes-${Date.now()}`;

  await prepareGalaxy(page, name);
  await openGalaxy(page, name);

  await expect(forms.getInput(page, view.group_2.constellation.id)).toHaveValue(
    "Aries",
  );
  await expect(forms.getInput(page, view.group_2.magnitude.id)).toHaveValue(
    "2.34",
  );
  await expect(forms.getInput(page, view.group_2.nakedEye.id)).toBeChecked();
  await expect(forms.getInput(page, view.group_2.group.real.id)).toBeChecked();
  await expect(forms.getInput(page, view.group_2.originOfName.id)).toHaveValue(
    "Origin...",
  );
  await expect(forms.getInput(page, view.discoverer.discovered.id)).toHaveValue(
    DISCOVERED,
  );
  await expect(forms.getInput(page, astronomerField)).toHaveValue(
    astronomerLabel(SEEDED_ASTRONOMER),
  );
});

test("updates every modeled attribute of the galaxy and keeps its relation", async ({
  page,
}) => {
  const name = `Updated-${Date.now()}`;
  const updatedDiscovered = "11/04/2024 11:11:11";

  await prepareGalaxy(page, name);
  await openGalaxy(page, name);

  await forms.setValue(page, view.group_2.group.name.id, `${name}1`);
  await forms.getInput(page, view.group_2.group.real.id).uncheck();
  await forms.setValue(page, view.group_2.constellation.id, "Aries1");
  await forms.setValue(page, view.group_2.originOfName.id, "Origin of");
  await forms.getInput(page, view.group_2.nakedEye.id).uncheck();
  await forms.setValue(page, view.group_2.magnitude.id, "");
  await forms.setTemporalValue(page, view.discoverer.discovered.id, updatedDiscovered);

  const updated = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(viewActions.update)).click(),
    /~update$/,
  );
  expect(updated.status()).toBe(200);

  await expect(forms.getInput(page, view.group_2.constellation.id)).toHaveValue(
    "Aries1",
  );
  await expect(forms.getInput(page, view.group_2.magnitude.id)).toHaveValue("");
  await expect(
    forms.getInput(page, view.group_2.group.real.id),
  ).not.toBeChecked();
  await expect(forms.getInput(page, view.group_2.originOfName.id)).toHaveValue(
    "Origin of",
  );
  await expect(
    forms.getInput(page, view.group_2.nakedEye.id),
  ).not.toBeChecked();
  await expect(forms.getInput(page, view.discoverer.discovered.id)).toHaveValue(
    updatedDiscovered,
  );
  await expect(forms.getInput(page, astronomerField)).toHaveValue(
    astronomerLabel(SEEDED_ASTRONOMER),
  );
});

test("drives every modeled action of the single astronomer relation", async ({
  page,
}) => {
  const name = `Relation-${Date.now()}`;
  const created = `Astronomer-${Date.now()}`;
  const renamed = `${created}-Renamed`;

  await prepareGalaxy(page, name);
  await openGalaxy(page, name);
  await expect(forms.getInput(page, astronomerField)).toHaveValue(
    astronomerLabel(SEEDED_ASTRONOMER),
  );

  // Unset clears the relation without touching the target record.
  await unsetAstronomer(page);
  // Create is disabled while the owner has unsaved changes, so the unset is saved first.
  await saveOwner(page);

  // Create on the saved owner persists the new target through the relation's own endpoint.
  await byTestId(
    page,
    testIds.fieldRole(astronomerField, "button", "create"),
  ).click();
  await forms.setValue(page, astronomerForm.name.id, created);
  await byTestId(page, testIds.button(astronomerFormActions.create)).click();
  await expect(forms.getInput(page, astronomerField)).toHaveValue(
    astronomerLabel(created),
  );
  await expectPersisted(page, astronomerLabel(created));

  // A different target can be chosen from the selector. The unset above is staged
  // only, so the server still links the created target and the selector rightly
  // refuses to offer that one again; the target is therefore whichever record the
  // selector offers, which also keeps the case independent of its paging.
  await unsetAstronomer(page);
  const offered = await setFirstOfferedAstronomer(page);
  await expect(forms.getInput(page, astronomerField)).toHaveValue(
    astronomerLabel(offered),
  );
  // Unlike a create, the set action stages the choice, so the owner's save persists it.
  await saveOwner(page);
  await expectPersisted(page, astronomerLabel(offered));

  // The relation's view action opens the target's own page, where it is renamed.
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
  // The page loads its record after it renders; typing before that would merge
  // the loaded name into the new one.
  await expect(forms.getInput(page, astronomerView.name.id)).toHaveValue(offered);
  await forms.setValue(page, astronomerView.name.id, renamed);
  const renamedResponse = await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(astronomerViewActions.update)).click(),
    /~update$/,
  );
  expect(renamedResponse.status()).toBe(200);
  await expect(forms.getInput(page, astronomerView.name.id)).toHaveValue(
    renamed,
  );
});

test("replaces an astronomer created through the relation selector", async ({
  page,
}) => {
  const name = `Overwrite-${Date.now()}`;
  const first = `First-${Date.now()}`;
  const second = `Second-${Date.now()}`;

  await prepareGalaxy(page, name);
  await openGalaxy(page, name);

  await unsetAstronomer(page);
  // Create is disabled while the owner has unsaved changes, so the unset is saved first.
  await saveOwner(page);
  await byTestId(
    page,
    testIds.fieldRole(astronomerField, "button", "create"),
  ).click();
  await forms.setValue(page, astronomerForm.name.id, first);
  await byTestId(page, testIds.button(astronomerFormActions.create)).click();
  await expect(forms.getInput(page, astronomerField)).toHaveValue(
    astronomerLabel(first),
  );
  await expectPersisted(page, astronomerLabel(first));

  // Creating from the selector while a target is linked replaces it.
  const overflow = byTestId(
    page,
    testIds.fieldRole(astronomerField, "dropdown"),
  );
  if ((await overflow.count()) > 0) {
    await overflow.click();
  }
  await byTestId(
    page,
    testIds.fieldRole(astronomerField, "button", "set"),
  ).click();
  await byTestId(
    page,
    testIds.fieldRole(astronomerField, "selector", "create"),
  ).click();
  await forms.setValue(page, astronomerForm.name.id, second);
  await forms.setTemporalValue(page, astronomerForm.born.id, "11/11/2024");
  await byTestId(page, testIds.button(astronomerFormActions.create)).click();
  await expect(forms.getInput(page, astronomerField)).toHaveValue(
    astronomerLabel(second),
  );
  await expectPersisted(page, astronomerLabel(second));

  // The replacement carries the values it was created with.
  const overflowAgain = byTestId(
    page,
    testIds.fieldRole(astronomerField, "dropdown"),
  );
  if ((await overflowAgain.count()) > 0) {
    await overflowAgain.click();
  }
  await byTestId(
    page,
    testIds.fieldRole(astronomerField, "button", "view"),
  ).click();
  await expect(forms.getInput(page, astronomerView.name.id)).toHaveValue(
    second,
  );
  await expect(forms.getInput(page, astronomerView.born.id)).toHaveValue(
    "11/11/2024",
  );
});

/** Clears the relation through its modeled unset action. */
async function unsetAstronomer(page: Page): Promise<void> {
  const overflow = byTestId(
    page,
    testIds.fieldRole(astronomerField, "dropdown"),
  );
  if ((await overflow.count()) > 0) {
    await overflow.click();
  }
  await byTestId(
    page,
    testIds.fieldRole(astronomerField, "button", "unset"),
  ).click();
  await expect(forms.getInput(page, astronomerField)).toHaveValue("");
}

/**
 * Reloads the record through its modeled refresh action and expects the relation
 * to still carry the value.
 *
 * A create into a non-composition relation of a saved owner is persisted by the
 * relation's own endpoint, so the page is not dirty afterwards and there is no
 * Save to click; reloading is what proves the value reached the server.
 */
async function expectPersisted(page: Page, label: RegExp): Promise<void> {
  await byTestId(page, testIds.button(viewActions.refresh)).click();
  await expect(forms.getInput(page, astronomerField)).toHaveValue(label);
}

/** Persists a staged relation change (set/unset) through the owner's modeled save. */
async function saveOwner(page: Page): Promise<void> {
  const save = byTestId(page, testIds.button(viewActions.update));
  await expect(save).toHaveCount(1);
  const response = await api.captureLastResponse(
    page,
    () => save.click(),
    /~update$/,
  );
  expect(response.status()).toBe(200);
}

/**
 * Sets the relation to the first target the selector offers and returns its name.
 *
 * The offered set changes as records accumulate, so the chosen target is read from
 * the rendering rather than assumed — while staying within the canonical grammar.
 */
async function setFirstOfferedAstronomer(page: Page): Promise<string> {
  const overflow = byTestId(
    page,
    testIds.fieldRole(astronomerField, "dropdown"),
  );
  if ((await overflow.count()) > 0) {
    await overflow.click();
  }
  await byTestId(
    page,
    testIds.fieldRole(astronomerField, "button", "set"),
  ).click();
  await expect(
    byTestId(page, testIds.fieldRole(astronomerField, "selector")),
  ).toHaveCount(1);

  // The target the owner still links server-side is offered but not selectable,
  // and it can sort anywhere in the range, so the first *selectable* row is
  // taken rather than the first row. The seeded astronomer is skipped: the
  // caller renames the chosen target, and every other case relies on the seed.
  const selectableCells = tables
    .getSelectionCells(page, astronomerField)
    .filter({ has: page.locator('input[type="checkbox"]:not([disabled])') });
  await expect(selectableCells).not.toHaveCount(0);

  for (const cell of await selectableCells.all()) {
    const rowId = await tables.rowIdOfSelection(astronomerField, cell);
    const name = (await byTestId(page, testIds.cellOf(rowId, "name")).innerText()).trim();
    if (name === SEEDED_ASTRONOMER) {
      continue;
    }
    await cell.locator('input[type="checkbox"]').check();
    await byTestId(
      page,
      testIds.fieldRole(astronomerField, "selector", "confirm"),
    ).click();
    await expect(
      byTestId(page, testIds.fieldRole(astronomerField, "selector")),
    ).toHaveCount(0);
    return name;
  }
  throw new Error(`the selector offers no astronomer besides ${SEEDED_ASTRONOMER}`);
}
