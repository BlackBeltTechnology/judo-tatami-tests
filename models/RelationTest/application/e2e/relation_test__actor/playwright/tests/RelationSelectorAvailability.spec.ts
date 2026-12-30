import { expect, test, type Page } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { TableHelper } from '../helpers/TableHelper';
import { ANY, byTestId, matchingTestIds, testIds } from '../helpers/TestIdHelper';
import {
  NavigationItems,
  InlineSingleAssociationsInlineSingleAssociations_Form,
  InlineSingleAssociationsInlineSingleAssociations_Table,
  TransferObjectATransferObject_Form,
  TransferObjectATransferObject_Table
} from '../helpers/visualElementIds/VisualElementIds';

/**
 * Which relations may be picked from a selector is a property of the model, not
 * of a rendering engine: an association can point at an existing record, while a
 * composition owns its target and a derived relation is computed. This is the
 * canonical form of the legacy `SelectedTargetTest` "no selector list for
 * …" cases, expressed through canonical roles instead of icon glyphs.
 */

const api = new ApiHelper();
const tables = new TableHelper();

const tablePage = InlineSingleAssociationsInlineSingleAssociations_Table;
const table = tablePage.inlineSingleAssociations_Table.inlineSingleAssociations_Table;
const form = InlineSingleAssociationsInlineSingleAssociations_Form.inlineSingleAssociations_Form;

const listResponse = /inlineSingleAssociations\/~list$/;

/** Relations that point at an existing record, so a selector must be offered. */
const selectableRelations = [
  { name: 'SingleOpAssAssB', field: form.singleOpAssAssB },
  { name: 'SingleReqAssAssB', field: form.singleReqAssAssB }
];

/** Relations the owner defines or computes itself, so no selector may appear. */
const nonSelectableRelations = [
  { name: 'SingleDerivedAssAssB', field: form.singleDerivedAssAssB },
  { name: 'SingleOptCompAssD', field: form.singleOpCompAssD },
  { name: 'singleDerivedCompAssB', field: form.singleDerivedCompAssB }
];

const transferAForm = TransferObjectATransferObject_Form.transferObject_Form;
const transferATable =
  TransferObjectATransferObject_Table.transferObject_Table.transferObject_Table;

async function openCreateForm(page: Page): Promise<void> {
  await page.goto('');
  await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.navigation(NavigationItems.inlineSingleAssociations.id)).click(),
    listResponse
  );
  await byTestId(page, testIds.button(table.toolbarActions.create)).click();
  await expect(byTestId(page, testIds.input(form.singleOpAssAssB.id))).toHaveCount(1);
}

/**
 * The same model property holds on another transfer: an aggregation association
 * points at an existing record while an aggregation composition owns its target.
 * This is the canonical form of the legacy "no selector list for Single
 * Composition Aggregation" case.
 */
test('applies the same selector rule to aggregation relations', async ({ page }) => {
  await page.goto('');
  await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.navigation(NavigationItems.transferObjectA.id)).click(),
    /transferObjectA\/~list$/
  );
  await byTestId(page, testIds.button(transferATable.toolbarActions.create)).click();

  const association = transferAForm.singleAggregationAssociation;
  const composition = transferAForm.singleAggregationComposition;

  await expect(byTestId(page, testIds.input(association.id))).toHaveCount(1);
  await expect(
    byTestId(page, testIds.fieldRole(association.id, 'button', 'set')),
    'SingleAggregationAssociation must offer its selector'
  ).toHaveCount(1);

  await expect(byTestId(page, testIds.input(composition.id))).toHaveCount(1);
  await expect(
    byTestId(page, testIds.fieldRole(composition.id, 'button', 'set')),
    'SingleAggregationComposition owns its target, so no selector may be offered'
  ).toHaveCount(0);
});

/**
 * Collections follow the same rule: an association collection can adopt existing
 * records through its add selector, a composition collection cannot. This is the
 * canonical form of the legacy "no selector list for Many Composition …"
 * cases.
 */
test('applies the same selector rule to collection relations', async ({ page }) => {
  await page.goto('');
  await api.captureLastResponse(
    page,
    () => byTestId(page, testIds.navigation(NavigationItems.transferObjectA.id)).click(),
    /transferObjectA\/~list$/
  );
  await byTestId(page, testIds.button(transferATable.toolbarActions.create)).click();

  const association = transferAForm.manyAggregationAssociation;
  const composition = transferAForm.manyAggregationComposition;
  // Any add-selector button inside one relation's table. The association finds
  // its own, which shows the locator can match, so the composition's 0 is real.
  const addSelectors = (relationId: string) =>
    tables
      .getTable(page, relationId)
      .locator(matchingTestIds(testIds.button({ id: ANY, actionType: 'OpenAddSelectorActionDefinition' })));

  await expect(
    byTestId(page, testIds.button(association.toolbarActions.add)),
    'ManyAggregationAssociation must offer its add selector'
  ).toHaveCount(1);
  // A composition collection creates its own targets instead of adopting
  // existing ones, so it declares Create but no add selector at all.
  await expect(
    byTestId(page, testIds.button(composition.toolbarActions.create)),
    'ManyAggregationComposition creates its own targets'
  ).toHaveCount(1);
  await expect(addSelectors(association._id), 'the locator finds the association add selector').toHaveCount(1);
  await expect(addSelectors(composition._id), 'ManyAggregationComposition must not offer an add selector').toHaveCount(0);
});

test('offers a selector for every association relation', async ({ page }) => {
  await openCreateForm(page);

  for (const relation of selectableRelations) {
    await expect(
      byTestId(page, testIds.fieldRole(relation.field.id, 'button', 'set')),
      `${relation.name} must offer its selector`
    ).toHaveCount(1);
  }
});

test('offers no selector for derived or composition relations', async ({ page }) => {
  await openCreateForm(page);

  for (const relation of nonSelectableRelations) {
    await expect(
      byTestId(page, testIds.input(relation.field.id)),
      `${relation.name} must still be rendered`
    ).toHaveCount(1);
    await expect(
      byTestId(page, testIds.fieldRole(relation.field.id, 'button', 'set')),
      `${relation.name} owns or computes its target, so no selector may be offered`
    ).toHaveCount(0);
    await expect(
      byTestId(page, testIds.fieldRole(relation.field.id, 'dropdown')),
      `${relation.name} has no actions to collapse`
    ).toHaveCount(0);
  }
});

/**
 * A relation with no actions must not leave an empty action bar behind: an
 * addressable landmark that never holds a control is a false affordance for any
 * spec reading the page.
 */
test('renders an action bar only for relations that have actions', async ({ page }) => {
  await openCreateForm(page);

  for (const relation of selectableRelations) {
    await expect(byTestId(page, testIds.fieldRole(relation.field.id, 'actions'))).toHaveCount(1);
  }

  for (const relation of nonSelectableRelations) {
    await expect(
      byTestId(page, testIds.fieldRole(relation.field.id, 'actions')),
      `${relation.name} has no actions, so it must not render an action bar`
    ).toHaveCount(0);
  }
});
