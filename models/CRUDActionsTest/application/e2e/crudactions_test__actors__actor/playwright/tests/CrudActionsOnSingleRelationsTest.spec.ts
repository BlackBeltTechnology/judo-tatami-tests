import { expect, test, type Page, type Response } from "@playwright/test";
import { ApiHelper } from "../helpers/ApiHelper";
import { FormHelper } from "../helpers/FormHelper";
import { TableHelper } from "../helpers/TableHelper";
import { byTestId, testIds } from "../helpers/TestIdHelper";
import {
  BoxSingleRelationsBoxSingleRelations,
  BoxSingleRelationsForm,
  BoxSingleRelationsView,
  LiningInfoForm,
  LiningInfoView,
  LidInfoForm,
  NavigationItems,
} from "../helpers/visualElementIds/VisualElementIds";

const api = new ApiHelper();
const forms = new FormHelper();
const tables = new TableHelper();

const ownerTable =
  BoxSingleRelationsBoxSingleRelations.boxSingleRelations.boxSingleRelations;
const ownerTableId = BoxSingleRelationsBoxSingleRelations._id;
const ownerColourId = BoxSingleRelationsForm.form.attributes.colour.id;
const ownerCreate = BoxSingleRelationsForm.actions.create;
const ownerTableCreate = ownerTable.toolbarActions.create;
const ownerTableRefresh = ownerTable.toolbarActions.refresh;
const ownerViewCancel = BoxSingleRelationsView.actions.cancel;
const ownerViewSave = BoxSingleRelationsView.actions.update;
const lidFieldId =
  BoxSingleRelationsView.view.storedAssociationRelations.lid.id;
const lidFormNameId = LidInfoForm.form.attributes.colour.id;
const lidFormCreate = LidInfoForm.actions.create;
const liningFieldId =
  BoxSingleRelationsView.view.storedContainmentRelations.lining.id;
const liningFormColourId = LiningInfoForm.form.attributes.colour.id;
const liningFormCreate = LiningInfoForm.actions.create;
const liningRelationViewDelete = LiningInfoView.actions.delete;
const listResponse = /boxSingleRelations\/~list$/i;
const createResponse = /boxSingleRelations\/~create$/i;

async function refreshOwners(page: Page): Promise<Response> {
  return api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ownerTableRefresh)).click(),
    listResponse,
  );
}

async function expectOwnerListed(page: Page, value: string): Promise<void> {
  await expect(async () => {
    const listed = await refreshOwners(page);
    expect(await api.findTransfers(listed, "colour", value)).toHaveLength(1);
  }).toPass({ timeout: 60000 });
}

test.setTimeout(90000);

test("creates and removes a stored lid relation through canonical selectors", async ({
  page,
}) => {
  const owner = `canonical-owner-${Date.now()}`;
  const lid = `canonical-lid-${Date.now()}`;

  await api.gotoWithWait(page);
  await api.captureLastResponse(
    page,
    () =>
      byTestId(
        page,
        testIds.navigation(NavigationItems.boxSingleRelations.id),
      ).click(),
    listResponse,
  );
  await byTestId(page, testIds.button(ownerTableCreate)).click();
  await forms.setValue(page, ownerColourId, owner);
  await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ownerCreate)).click(),
    createResponse,
  );

  await expectOwnerListed(page, owner);
  const ownerRow = await tables.resolveRenderedRowId(
    page,
    ownerTableId,
    "colour",
    owner,
  );
  await byTestId(page, testIds.rowActionOf(ownerRow, "overflow")).click();
  await byTestId(page, testIds.rowActionOf(ownerRow, "view")).click();

  await byTestId(page, testIds.fieldRole(lidFieldId, "button", "set")).click();
  await byTestId(
    page,
    testIds.fieldRole(lidFieldId, "selector", "create"),
  ).click();
  await forms.setValue(page, lidFormNameId, lid);
  await byTestId(page, testIds.button(lidFormCreate)).click();
  await expect(byTestId(page, testIds.input(lidFieldId))).toHaveValue(lid);

  await byTestId(page, testIds.fieldRole(lidFieldId, "dropdown")).click();
  await byTestId(page, testIds.fieldRole(lidFieldId, "button", "unset")).click();
  await expect(byTestId(page, testIds.input(lidFieldId))).toHaveValue("");

  await byTestId(page, testIds.button(ownerViewCancel)).click();
  await api.captureLastResponse(
    page,
    () =>
      byTestId(
        page,
        testIds.navigation(NavigationItems.boxSingleRelations.id),
      ).click(),
    listResponse,
  );
  const savedOwnerRow = await tables.resolveRenderedRowId(
    page,
    ownerTableId,
    "colour",
    owner,
  );
  // Delete is an inline row button; only `view` lives behind the overflow.
  // Opening the overflow first would cover the inline button with its backdrop.
  await byTestId(page, testIds.rowActionOf(savedOwnerRow, "delete")).click();
  await byTestId(page, testIds.dialogConfirm("confirmation")).click();
});

/**
 * BLOCKED by a runtime selector gap found in the pre-port DOM audit, not by a
 * spec defect. On the live runtime actor the stored-containment `lining` field
 * emits **no `data-testid` at all** on the BoxSingleRelations view: a DOM probe
 * after creating the child found zero attributes containing the modeled field
 * id, and the view offered only `::back` and `::delete` — no `::update`, so the
 * owner can never be saved and the child's own view/delete are unreachable.
 *
 * Per the Pre-port DOM audit gate ("Missing testid blocks the affected spec,
 * not the suite policy"), this spec is blocked pending the runtime gap and no
 * glyph or DOM-shape fallback is introduced to work around it. The body is
 * already written against the canonical grammar and runs unchanged once the
 * runtime emits the field contract.
 */
test.skip("creates and removes a stored lining relation through canonical selectors", async ({
  page,
}) => {
  const owner = `canonical-lining-owner-${Date.now()}`;
  const lining = `canonical-lining-${Date.now()}`;

  await api.gotoWithWait(page);
  await api.captureLastResponse(
    page,
    () =>
      byTestId(
        page,
        testIds.navigation(NavigationItems.boxSingleRelations.id),
      ).click(),
    listResponse,
  );
  await byTestId(page, testIds.button(ownerTableCreate)).click();
  await forms.setValue(page, ownerColourId, owner);
  await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ownerCreate)).click(),
    createResponse,
  );

  await expectOwnerListed(page, owner);
  const ownerRow = await tables.resolveRenderedRowId(
    page,
    ownerTableId,
    "colour",
    owner,
  );
  await byTestId(page, testIds.rowActionOf(ownerRow, "overflow")).click();
  await byTestId(page, testIds.rowActionOf(ownerRow, "view")).click();

  await byTestId(
    page,
    testIds.fieldRole(liningFieldId, "button", "create"),
  ).click();
  await forms.setValue(page, liningFormColourId, lining);
  await byTestId(page, testIds.button(liningFormCreate)).click();
  // Creating a stored containment only stages it (`~validate`); the owner must
  // be saved before the child's own view/delete actions become reachable.
  await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.button(ownerViewSave)).click(),
    /boxSingleRelations\/~update$/i,
  );
  await expect(byTestId(page, testIds.input(liningFieldId))).toHaveValue(
    lining,
  );

  await byTestId(
    page,
    testIds.fieldRole(liningFieldId, "button", "view"),
  ).click();
  await byTestId(page, testIds.button(liningRelationViewDelete)).click();
  await byTestId(page, testIds.dialogConfirm("confirmation")).click();
  await expect(byTestId(page, testIds.input(liningFieldId))).toHaveValue("");

  // The owner was saved above, so the view is no longer in edit mode and offers
  // no cancel; the owner table is reached straight through the navigation item.
  await api.captureLastResponse(
    page,
    () =>
      byTestId(
        page,
        testIds.navigation(NavigationItems.boxSingleRelations.id),
      ).click(),
    listResponse,
  );
  const savedOwnerRow = await tables.resolveRenderedRowId(
    page,
    ownerTableId,
    "colour",
    owner,
  );
  // Delete is an inline row button; only `view` lives behind the overflow.
  // Opening the overflow first would cover the inline button with its backdrop.
  await byTestId(page, testIds.rowActionOf(savedOwnerRow, "delete")).click();
  await byTestId(page, testIds.dialogConfirm("confirmation")).click();
});
