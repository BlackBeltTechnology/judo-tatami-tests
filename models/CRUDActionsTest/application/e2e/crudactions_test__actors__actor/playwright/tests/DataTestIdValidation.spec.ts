import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import {
  openAddAndApplyFilters,
  navigateToAnAccessListElement,
  TEST_DATA_PREFIX,
} from '../helpers/utils';
import {
  BoxManyRelationsBoxManyRelations,
  BoxManyRelationsForm,
  BoxManyRelationsView,
  BoxSingleRelationsBoxSingleRelations,
  BoxSingleRelationsForm,
  BoxSingleRelationsView,
  ItemInfoForm,
} from '../helpers/visualElementIds/VisualElementIds';

test.describe('Data-testid validation for BoxManyRelations entity', () => {
  const tableHelper: TableHelper = new TableHelper();
  const apiHelper: ApiHelper = new ApiHelper();

  const navigateToManyTable = async (page: Page) => {
    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Many' }), /.*list$/);
  };

  /**
   * Creates a BoxManyRelations record and navigates back to the table.
   * Returns the colour value for filtering.
   */
  const prepareBoxManyRelations = async (page: Page): Promise<string> => {
    const colour = TEST_DATA_PREFIX + faker.string.alpha(10);
    const form = BoxManyRelationsForm.form;
    const actions = BoxManyRelationsForm.actions;
    await navigateToManyTable(page);
    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByTestId(form.attributes.colour.id).locator('input').click();
    await page.getByTestId(form.attributes.colour.id).locator('input').fill(colour);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(actions.create.id),
      /.*list$/,
    );
    return colour;
  };

  test('table container and toolbar testids are present', async ({ page }) => {
    await navigateToManyTable(page);
    const table = BoxManyRelationsBoxManyRelations;
    const toolbar = table.boxManyRelations.boxManyRelations.toolbarActions;

    await expect(page.getByTestId(table._id)).toBeVisible();
    await expect(page.getByTestId(table.boxManyRelations._id)).toBeVisible();
    await expect(page.getByTestId(table.boxManyRelations.boxManyRelations._id)).toBeVisible();

    await expect(page.getByTestId(toolbar.filter.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.refresh.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.create.id)).toBeVisible();
  });

  test('BoxManyRelations table bulk delete button has testid when rows selected', async ({ page }) => {
    const colour = await prepareBoxManyRelations(page);
    const toolbar = BoxManyRelationsBoxManyRelations.boxManyRelations.boxManyRelations.toolbarActions;

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'COLOUR', startOption: 'Like', option: 'Like', value: colour, type: 'text' },
    ]);

    await tableHelper.getRow(page, 1).locator('input[type="checkbox"]').check();
    await page.waitForTimeout(300);
    await expect(page.getByTestId(toolbar.bulkDelete.id)).toBeVisible();
  });

  test('BoxManyRelations table columns have testids', async ({ page }) => {
    await navigateToManyTable(page);
    const columns = BoxManyRelationsBoxManyRelations.boxManyRelations.boxManyRelations.columns;

    await expect(page.getByTestId(columns.colour.id)).toBeVisible();
    await expect(page.getByTestId(columns.size.id)).toBeVisible();
  });

  test('filter dialog testids work', async ({ page }) => {
    await navigateToManyTable(page);
    const toolbar = BoxManyRelationsBoxManyRelations.boxManyRelations.boxManyRelations.toolbarActions;
    const filterButtonId = toolbar.filter.id;

    await page.getByTestId(filterButtonId).click();
    await page.waitForTimeout(500);

    await expect(page.getByTestId(`${filterButtonId}-dialog-title`)).toBeVisible();
    await expect(page.getByTestId(`${filterButtonId}-action-apply`)).toBeVisible();

    // Add the Colour filter so "Clear all" appears
    await page.getByTestId(`${filterButtonId}-dropdown`).click();
    await page.waitForTimeout(200);
    await page.getByRole('menu').getByText('COLOUR', { exact: true }).click();
    await page.waitForTimeout(200);

    await expect(page.getByTestId(`${filterButtonId}-action-clear-all`)).toBeVisible();
  });

  test('BoxManyRelations table row actions have testids', async ({ page }) => {
    const colour = await prepareBoxManyRelations(page);
    const rowActions = BoxManyRelationsBoxManyRelations.boxManyRelations.boxManyRelations.rowActions;

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'COLOUR', startOption: 'Like', option: 'Like', value: colour, type: 'text' },
    ]);

    await expect(page.getByTestId(rowActions.delete.id)).toBeVisible();

    // View button is inside the row action dropdown
    await page.locator('[data-testid$="/ClassType"]').click();
    await page.waitForTimeout(300);
    await expect(page.getByTestId(rowActions.view.id)).toBeVisible();
  });

  test('form fields and actions have testids', async ({ page }) => {
    await navigateToManyTable(page);
    await page.getByRole('button', { name: '󱪝 Create' }).click();

    const form = BoxManyRelationsForm;
    await expect(page.getByTestId(form._id)).toBeVisible();
    await expect(page.getByTestId(form.form._id)).toBeVisible();
    await expect(page.getByTestId(form.form.attributes._id)).toBeVisible();
    await expect(page.getByTestId(form.form.attributes.colour.id)).toBeVisible();
    await expect(page.getByTestId(form.form.attributes.size.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.create.id)).toBeVisible();
  });

  test('create BoxManyRelations using testid selectors', async ({ page }) => {
    const colour = TEST_DATA_PREFIX + faker.string.alpha(10);
    const form = BoxManyRelationsForm.form;
    const actions = BoxManyRelationsForm.actions;

    await navigateToManyTable(page);
    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByTestId(form.attributes.colour.id).locator('input').click();
    await page.getByTestId(form.attributes.colour.id).locator('input').fill(colour);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(actions.create.id),
      /.*list$/,
    );

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'COLOUR', startOption: 'Like', option: 'Like', value: colour, type: 'text' },
    ]);
    await expect(page.getByText(colour)).toBeVisible();
  });

  test('view page containers and groups have testids', async ({ page }) => {
    const colour = await prepareBoxManyRelations(page);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'COLOUR', startOption: 'Like', option: 'Like', value: colour, type: 'text' },
    ]);
    await navigateToAnAccessListElement(page, page, colour);

    const view = BoxManyRelationsView;
    await expect(page.getByTestId(view._id)).toBeVisible();
    await expect(page.getByTestId(view.view._id)).toBeVisible();
    await expect(page.getByTestId(view.view.attributes._id)).toBeVisible();
    await expect(page.getByTestId(view.view.derivedRelations._id)).toBeVisible();
    await expect(page.getByTestId(view.view.storedContainmentRelations._id)).toBeVisible();
    await expect(page.getByTestId(view.view.storedAssociationRelations._id)).toBeVisible();
  });

  test('view page fields have testids', async ({ page }) => {
    const colour = await prepareBoxManyRelations(page);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'COLOUR', startOption: 'Like', option: 'Like', value: colour, type: 'text' },
    ]);
    await navigateToAnAccessListElement(page, page, colour);

    const view = BoxManyRelationsView.view;
    await expect(page.getByTestId(view.attributes.colour.id)).toBeVisible();
    await expect(page.getByTestId(view.attributes.size.id)).toBeVisible();
    await expect(page.getByTestId(view.derivedRelations.bigThings.id)).toBeVisible();
    await expect(page.getByTestId(view.storedContainmentRelations.things.id)).toBeVisible();
  });

  test('view page actions have testids', async ({ page }) => {
    const colour = await prepareBoxManyRelations(page);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'COLOUR', startOption: 'Like', option: 'Like', value: colour, type: 'text' },
    ]);
    await navigateToAnAccessListElement(page, page, colour);

    const actions = BoxManyRelationsView.actions;
    await expect(page.getByTestId(actions.back.id)).toBeVisible();
    await expect(page.getByTestId(actions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(actions.delete.id)).toBeVisible();
    // update button is conditional — only visible when form is dirty (tested in edit test)
  });

  test('embedded Items table has testids', async ({ page }) => {
    const colour = await prepareBoxManyRelations(page);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'COLOUR', startOption: 'Like', option: 'Like', value: colour, type: 'text' },
    ]);
    await navigateToAnAccessListElement(page, page, colour);

    const items = BoxManyRelationsView.view.storedContainmentRelations.items;
    await expect(page.getByTestId(items._id)).toBeVisible();
    await expect(page.getByTestId(items.toolbarActions.filter.id)).toBeVisible();
    await expect(page.getByTestId(items.toolbarActions.create.id)).toBeVisible();
  });

  test('Items embedded table filter dialog has testids', async ({ page }) => {
    const colour = await prepareBoxManyRelations(page);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'COLOUR', startOption: 'Like', option: 'Like', value: colour, type: 'text' },
    ]);
    await navigateToAnAccessListElement(page, page, colour);

    const items = BoxManyRelationsView.view.storedContainmentRelations.items;
    const filterButtonId = items.toolbarActions.filter.id;

    await page.getByTestId(filterButtonId).click();
    await page.waitForTimeout(500);

    await expect(page.getByTestId(`${filterButtonId}-dialog-title`)).toBeVisible();
    await expect(page.getByTestId(`${filterButtonId}-action-apply`)).toBeVisible();

    // Add the NAME filter so "Clear all" appears
    await page.getByTestId(`${filterButtonId}-dropdown`).click();
    await page.waitForTimeout(200);
    await page.getByRole('menu').getByText('NAME', { exact: true }).click();
    await page.waitForTimeout(200);

    await expect(page.getByTestId(`${filterButtonId}-action-clear-all`)).toBeVisible();
  });

  test('Items embedded table row actions have testids', async ({ page }) => {
    const colour = await prepareBoxManyRelations(page);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'COLOUR', startOption: 'Like', option: 'Like', value: colour, type: 'text' },
    ]);
    await navigateToAnAccessListElement(page, page, colour);

    const items = BoxManyRelationsView.view.storedContainmentRelations.items;

    // Create an Item so row actions appear
    await page.getByTestId(items.toolbarActions.create.id).click();
    await page.waitForTimeout(500);
    const itemName = TEST_DATA_PREFIX + faker.string.alpha(10);
    await page.getByTestId(ItemInfoForm.form.attributes.name.id).locator('input').fill(itemName);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWait(
      page,
      page.getByTestId(ItemInfoForm.actions.create.id),
    );
    await page.waitForTimeout(200);

    // rowDelete is inline
    const itemsTable = page.getByTestId(items._id);
    await expect(itemsTable.getByTestId(items.rowActions.rowDelete.id)).toBeVisible();

    // view is inside the row action dropdown
    await itemsTable.locator('[data-testid$="/RelationType"]').click();
    await page.waitForTimeout(300);
    await expect(page.getByTestId(items.rowActions.view.id)).toBeVisible();
  });

  test('ItemInfo sub-entity form has testids', async ({ page }) => {
    const colour = await prepareBoxManyRelations(page);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'COLOUR', startOption: 'Like', option: 'Like', value: colour, type: 'text' },
    ]);
    await navigateToAnAccessListElement(page, page, colour);

    const items = BoxManyRelationsView.view.storedContainmentRelations.items;
    await page.getByTestId(items.toolbarActions.create.id).click();
    await page.waitForTimeout(500);

    const form = ItemInfoForm;
    await expect(page.getByTestId(form._id)).toBeVisible();
    await expect(page.getByTestId(form.form._id)).toBeVisible();
    await expect(page.getByTestId(form.form.attributes._id)).toBeVisible();
    await expect(page.getByTestId(form.form.attributes.name.id)).toBeVisible();
    await expect(page.getByTestId(form.form.attributes.size.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.create.id)).toBeVisible();
  });

  test('RecycledItems association table add button has testid', async ({ page }) => {
    const colour = await prepareBoxManyRelations(page);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'COLOUR', startOption: 'Like', option: 'Like', value: colour, type: 'text' },
    ]);
    await navigateToAnAccessListElement(page, page, colour);

    const recycledItems = BoxManyRelationsView.view.storedAssociationRelations.recycledItems;
    await expect(page.getByTestId(recycledItems._id)).toBeVisible();
    await expect(page.getByTestId(recycledItems.toolbarActions.filter.id)).toBeVisible();
    await expect(page.getByTestId(recycledItems.toolbarActions.add.id)).toBeVisible();
  });

  test('edit BoxManyRelations using testid selectors', async ({ page }) => {
    const colour = await prepareBoxManyRelations(page);
    const newColour = TEST_DATA_PREFIX + faker.string.alpha(10);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'COLOUR', startOption: 'Like', option: 'Like', value: colour, type: 'text' },
    ]);
    await navigateToAnAccessListElement(page, page, colour);

    const view = BoxManyRelationsView.view;
    const actions = BoxManyRelationsView.actions;
    await page.getByTestId(view.attributes.colour.id).locator('input').click();
    await page.getByTestId(view.attributes.colour.id).locator('input').fill(newColour);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(actions.update.id),
      /.*get$/,
    );
    await expect(page.getByTestId(view.attributes.colour.id).locator('input')).toHaveValue(newColour);
  });
});

test.describe('Data-testid validation for BoxSingleRelations entity', () => {
  const tableHelper: TableHelper = new TableHelper();
  const apiHelper: ApiHelper = new ApiHelper();

  const navigateToSingleTable = async (page: Page) => {
    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Single' }), /.*list$/);
  };

  const prepareBoxSingleRelations = async (page: Page): Promise<string> => {
    const colour = TEST_DATA_PREFIX + faker.string.alpha(10);
    const form = BoxSingleRelationsForm.form;
    const actions = BoxSingleRelationsForm.actions;
    await navigateToSingleTable(page);
    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByTestId(form.attributes.colour.id).locator('input').click();
    await page.getByTestId(form.attributes.colour.id).locator('input').fill(colour);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(actions.create.id),
      /.*list$/,
    );
    return colour;
  };

  test('table container, toolbar, and columns have testids', async ({ page }) => {
    await navigateToSingleTable(page);
    const table = BoxSingleRelationsBoxSingleRelations;
    const toolbar = table.boxSingleRelations.boxSingleRelations.toolbarActions;
    const columns = table.boxSingleRelations.boxSingleRelations.columns;

    await expect(page.getByTestId(table._id)).toBeVisible();
    await expect(page.getByTestId(table.boxSingleRelations._id)).toBeVisible();
    await expect(page.getByTestId(table.boxSingleRelations.boxSingleRelations._id)).toBeVisible();

    await expect(page.getByTestId(toolbar.filter.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.refresh.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.create.id)).toBeVisible();

    await expect(page.getByTestId(columns.colour.id)).toBeVisible();
    await expect(page.getByTestId(columns.size.id)).toBeVisible();
  });

  test('create form fields, groups, relation links, and actions have testids', async ({ page }) => {
    await navigateToSingleTable(page);
    await page.getByRole('button', { name: '󱪝 Create' }).click();

    const form = BoxSingleRelationsForm;
    await expect(page.getByTestId(form._id)).toBeVisible();
    await expect(page.getByTestId(form.form._id)).toBeVisible();
    await expect(page.getByTestId(form.form.attributes._id)).toBeVisible();
    await expect(page.getByTestId(form.form.attributes.colour.id)).toBeVisible();
    await expect(page.getByTestId(form.form.attributes.size.id)).toBeVisible();
    await expect(page.getByTestId(form.form.derivedRelations._id)).toBeVisible();
    await expect(page.getByTestId(form.form.derivedRelations.redLid.id)).toBeVisible();
    await expect(page.getByTestId(form.form.storedContainmentRelations._id)).toBeVisible();
    await expect(page.getByTestId(form.form.storedContainmentRelations.lining.id)).toBeVisible();
    await expect(page.getByTestId(form.form.storedAssociationRelations._id)).toBeVisible();
    await expect(page.getByTestId(form.form.storedAssociationRelations.lid.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.create.id)).toBeVisible();
  });

  test('view page containers, groups, fields, links, and actions have testids', async ({ page }) => {
    const colour = await prepareBoxSingleRelations(page);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'COLOUR', startOption: 'Like', option: 'Like', value: colour, type: 'text' },
    ]);
    await navigateToAnAccessListElement(page, page, colour);

    const view = BoxSingleRelationsView;
    await expect(page.getByTestId(view._id)).toBeVisible();
    await expect(page.getByTestId(view.view._id)).toBeVisible();
    await expect(page.getByTestId(view.view.attributes._id)).toBeVisible();
    await expect(page.getByTestId(view.view.attributes.colour.id)).toBeVisible();
    await expect(page.getByTestId(view.view.attributes.size.id)).toBeVisible();
    await expect(page.getByTestId(view.view.derivedRelations._id)).toBeVisible();
    await expect(page.getByTestId(view.view.derivedRelations.redLid.id)).toBeVisible();
    await expect(page.getByTestId(view.view.storedContainmentRelations._id)).toBeVisible();
    await expect(page.getByTestId(view.view.storedContainmentRelations.lining.id)).toBeVisible();
    await expect(page.getByTestId(view.view.storedAssociationRelations._id)).toBeVisible();
    await expect(page.getByTestId(view.view.storedAssociationRelations.lid.id)).toBeVisible();

    await expect(page.getByTestId(view.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.delete.id)).toBeVisible();
    // cancel and update buttons are conditional — only visible when form is dirty
  });
});
