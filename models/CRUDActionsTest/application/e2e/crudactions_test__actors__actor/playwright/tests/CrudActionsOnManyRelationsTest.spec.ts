import { test, expect, Page, Locator } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import {
    addFilter,
    applyFilters,
    navigateToAnAccessListElement,
    navigateToCollectionRelationButton,
    openAddAndApplyFilters,
    openClearAndApplyFilters,
    openFilter,
    TEST_DATA_PREFIX
} from '../helpers/utils';
import {
    BoxManyRelationsBoxManyRelations,
    BoxManyRelationsView,
    ItemInfoItemInfo,
    ThingInfoForm,
    ThingInfoThingInfo,
} from '../helpers/visualElementIds/VisualElementIds';

// Workaround: the scoped "Select all rows" checkbox does not toggle its
// state on .check() in this build (MUI's onChange does not fire through the
// hidden input). DataTestIdValidation proves row-level checkboxes behave
// correctly, so iterate the visible row checkboxes and check each one.
// The leading wait lets MUI DataGrid re-render after a preceding
// filter/clear — otherwise we can snapshot a stale (still-filtered) row set
// and bulk-delete entities the test didn't intend to touch.
async function selectAllRows(page: Page, table: Locator) {
    await page.waitForTimeout(500);
    const rowCheckboxes = await table.getByLabel('Select row').all();
    for (const cb of rowCheckboxes) {
        await cb.check();
    }
    await page.waitForTimeout(200);
}

test.describe('Test CRUD actions on many relations', () => {
    const SIZE_OPTIONS = ['big', 'medium', 'small', 'tiny', 'huge'];
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    test('Create an instance (BoxManyRelations)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const size0 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const size1 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Many' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Colour', { exact: true }).click();
        await page.getByLabel('Colour', { exact: true }).fill(color);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: size0 }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).first().click();
        await page.getByLabel('Name', { exact: true }).fill(name);
        await page.waitForTimeout(200);        
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: size1 }).click();
        await page.getByRole('button', { name: '󰄬 Ok' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: 'pillow', type: 'text' },
        ]);
        await page.getByRole('row', { name: 'Select row pillow huge' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();

        // need to wait for the table to update, lol
        await page.waitForTimeout(500);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
        await openClearAndApplyFilters(page, apiHelper, 1, false);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: 'pen', type: 'text' },
        ]);
        await page.getByRole('row', { name: 'Select row pen tiny' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();

        await expect(page.getByLabel('Form')).toContainText('pen');
        await expect(page.getByLabel('Form')).toContainText('pillow');

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('gridcell', { name: color }), /.*get$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: 'book', type: 'text' },
        ], false, 0);

        await expect(page.getByRole('main')).toContainText('book');
        await expect(page.getByRole('main')).toContainText('small');
        await expect(page.getByRole('main')).toContainText(name);
        await expect(page.getByLabel('Size').first()).toHaveValue(size0);

        await expect(page.getByRole('main')).toContainText(size1);
        await expect(page.getByRole('main')).toContainText('pen');
        await expect(page.getByRole('main')).toContainText('tiny');
        await expect(page.getByRole('main')).toContainText('pillow');
        await expect(page.getByRole('main')).toContainText('huge');

    });

    test('Check values of derived association and test update (BigThings)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const size0 = faker.helpers.arrayElement(SIZE_OPTIONS);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Many' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Colour', { exact: true }).click();
        await page.getByLabel('Colour', { exact: true }).fill(color);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: size0 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('gridcell', { name: color }), /.*get$/);

        await navigateToCollectionRelationButton(page, page, '󰠷 BigThings');

        await expect(page.getByRole('grid')).toContainText('fork');
        await expect(page.getByRole('grid')).toContainText('big');

        await page.getByRole('gridcell', { name: 'fork' }).click();
        await page.getByLabel('Name').click();
        await page.getByLabel('Name').fill('for');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByLabel('Name')).toHaveValue('for');

        await page.getByLabel('Name').click();
        await page.getByLabel('Name').fill('fork');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByLabel('Name')).toHaveValue('fork');
        await expect(page.getByLabel('Size')).toHaveValue('big');
    });

    //https://blackbelt.atlassian.net/browse/JNG-5777
    test.skip('Check values of derived association aggregation and test update and delete (SmallItems)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const size0 = faker.helpers.arrayElement(SIZE_OPTIONS);

        const name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const name_update = name + '_update';

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Many' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Colour', { exact: true }).click();
        await page.getByLabel('Colour', { exact: true }).fill(color);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: size0 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('gridcell', { name: color }), /.*get$/);

        await page.getByRole('button', { name: '󱪝 Create' }).nth(1).click();
        await page.getByLabel('Name', { exact: true }).fill(name);
        await page.getByRole('combobox', { name: 'Size ​' }).click();
        await page.getByRole('option', { name: 'small' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByRole('main')).toContainText(name);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('gridcell', { name: name }).first(), /.*get$/);

        await page.getByLabel('Name').click();
        await page.getByLabel('Name').fill(name_update);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByLabel('Name')).toHaveValue(name_update);
        await expect(page.getByLabel('Size')).toHaveValue("small");

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰁍 Back' }), /.*get$/);

        await page.getByRole('row', { name: `Select row ${name_update} small` }).first().getByRole('button').click();

        await page.getByRole('button', { name: 'Yes' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).nth(1).click();
        await page.getByLabel('Name', { exact: true }).fill(name_update);
        await page.getByRole('combobox', { name: 'Size ​' }).click();
        await page.getByRole('option', { name: 'small' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByRole('main')).toContainText(name_update);

        await page.getByRole('button', { name: '󰗨 Delete' }).first().click();

        await page.getByRole('button', { name: 'Yes' }).click();
    });

    test('Test Create, Update, Delete on Composition/Association (Things)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const thingName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const thingName_update = TEST_DATA_PREFIX + faker.string.alpha(10);
        const thingName1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const size0 = faker.helpers.arrayElement(SIZE_OPTIONS);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Many' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Colour', { exact: true }).click();
        await page.getByLabel('Colour', { exact: true }).fill(color);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: size0 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('gridcell', { name: color }), /.*get$/);

        await navigateToCollectionRelationButton(page, page, '󰠷 Things');

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Name', { exact: true }).fill(thingName);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'big' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Name', { exact: true }).fill(thingName1);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'huge' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await expect(page.getByRole('grid')).toContainText(thingName);
        await expect(page.getByRole('grid')).toContainText('big');
        await expect(page.getByRole('grid')).toContainText(thingName1);
        await expect(page.getByRole('grid')).toContainText('huge');

        await page.getByRole('row', { name: `Select row ${thingName1} huge` }).getByTestId(ThingInfoThingInfo.thingInfo.thingInfo.rowActions.delete.id).click();

        await page.getByRole('button', { name: 'Yes' }).click();

        await expect(page.getByRole('grid')).toContainText(thingName);
        await expect(page.getByRole('grid')).toContainText('big');
        await expect(page.getByRole('grid')).not.toContainText(thingName1);
        await expect(page.getByRole('grid')).not.toContainText('huge');

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Name', { exact: true }).fill(thingName1);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ThingInfoForm.actions.create.id), /.*list$/);

        await selectAllRows(page, page.getByTestId(ThingInfoThingInfo.thingInfo._id));

        await page.getByTestId(ThingInfoThingInfo.thingInfo.thingInfo.toolbarActions.bulkDelete.id).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Name', { exact: true }).fill(thingName);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'big' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await page.getByRole('gridcell', { name: thingName, exact: true }).click();

        await page.getByLabel('Name').click();
        await page.getByLabel('Name').fill(thingName_update);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByLabel('Name')).toHaveValue(thingName_update);
        await expect(page.getByLabel('Size')).toHaveValue('big');

        await page.getByLabel('Name').press('Alt+ArrowLeft');
        await page.getByLabel('Name').press('ArrowRight');
        await page.getByLabel('Name').fill(thingName);
        await page.getByLabel('Size').click();
        await page.getByRole('option', { name: 'huge' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByLabel('Name')).toHaveValue(thingName);
        await expect(page.getByLabel('Size')).toHaveValue('huge');

        await page.getByRole('button').getByText('Delete').click();
        await page.getByRole('button', { name: 'Yes' }).click();
    });

    test('Test Create, Update, Delete on Composition/Aggregation (Items)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const name0 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const name0_update = TEST_DATA_PREFIX + faker.string.alpha(10);
        const size0 = faker.helpers.arrayElement(SIZE_OPTIONS);


        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Many' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Colour', { exact: true }).click();
        await page.getByLabel('Colour', { exact: true }).fill(color);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: size0 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await page.waitForTimeout(500);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('gridcell', { name: color }), /.*get$/);

        await page.getByTestId(BoxManyRelationsView.view.storedContainmentRelations.items._id).first().getByRole('button', {name: /.*Create/}).click();

        await page.getByLabel('Name', { exact: true }).fill(name0);
        await page.waitForTimeout(200);        
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: 'huge' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByRole('main')).toContainText(name0);
        await expect(page.getByRole('main')).toContainText('huge');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: name0 }), /.*get$/);

        await page.getByLabel('Name', { exact: true }).click();
        await page.getByLabel('Name', { exact: true }).fill(name0_update);
        await page.getByLabel('Name', { exact: true }).press('Tab');
        await page.waitForTimeout(200);
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'tiny' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByLabel('Name', { exact: true })).toHaveValue(name0_update);
        await expect(page.getByLabel('Size', { exact: true })).toHaveValue('tiny');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰁍 Back' }), /.*get$/);

        await expect(page.getByRole('main')).toContainText(name0_update, { timeout: 15000 });
        await expect(page.getByRole('main')).toContainText('tiny');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: name0_update }), /.*get$/);
        
        await page.getByRole('button').getByText('Delete').click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes' }), /.*get$/);
    });

    test('Test Create, Update, Delete, Add, Remove on Association/Aggregation (RecycledItems)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const size0 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const nameInternal0 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const sizeInternal0 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const nameInternal1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const sizeInternal1 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const nameInternal2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const sizeInternal2 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const nameInternal3 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const sizeInternal3 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const nameInternal3_2 = nameInternal3 + 't';
        const sizeInternal3_2 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const nameInternal4 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const sizeInternal4 = faker.helpers.arrayElement(SIZE_OPTIONS);

        const recycledItems = page.getByTestId(BoxManyRelationsView.view.storedAssociationRelations.recycledItems._id);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Many' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Colour', { exact: true }).click();
        await page.getByLabel('Colour', { exact: true }).fill(color);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: size0 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('gridcell', { name: color }), /.*get$/);

        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: 'pillow', type: 'text' },
        ]);
        await page.getByRole('row', { name: 'Select row pillow huge' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();

        await page.waitForTimeout(500);

        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await openClearAndApplyFilters(page, apiHelper, 1, false);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: 'pen', type: 'text' },
        ]);
        await page.getByRole('row', { name: 'Select row pen tiny' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();

        await expect(page.getByRole('main')).toContainText('pen');
        await expect(page.getByRole('main')).toContainText('tiny');
        await expect(page.getByRole('main')).toContainText('pillow');
        await expect(page.getByRole('main')).toContainText('huge');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByRole('main')).toContainText('pen');
        await expect(page.getByRole('main')).toContainText('tiny');
        await expect(page.getByRole('main')).toContainText('pillow');
        await expect(page.getByRole('main')).toContainText('huge');

        await page.getByRole('button', { name: '󱪝 Create' }).nth(1).click();
        await page.getByLabel('Name', { exact: true }).fill(nameInternal0);
        await page.waitForTimeout(200);        
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: sizeInternal0 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(recycledItems.getByRole('grid')).toContainText(nameInternal0);
        await expect(recycledItems.getByRole('grid')).toContainText(sizeInternal0);

        await page.getByRole('button', { name: '󱪝 Create' }).nth(1).click();
        await page.getByLabel('Name', { exact: true }).fill(nameInternal1);
        await page.waitForTimeout(200);        
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: sizeInternal1 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(recycledItems.getByRole('grid')).toContainText(nameInternal1);
        await expect(recycledItems.getByRole('grid')).toContainText(sizeInternal1);

        await recycledItems.getByRole('row', { name: `Select row ${nameInternal0} ${sizeInternal0}` }).getByLabel('Select row').check();
        await recycledItems.getByRole('row', { name: `Select row ${nameInternal1} ${sizeInternal1}` }).getByLabel('Select row').check();
        await page.waitForTimeout(500);
        await page.getByRole('button', { name: '󰗨 Delete selected' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/)
        await page.waitForTimeout(500);
        await expect(recycledItems.getByRole('grid')).not.toContainText(nameInternal0);
        await expect(recycledItems.getByRole('grid')).not.toContainText(nameInternal1);

        await page.getByRole('button', { name: '󱪝 Create' }).nth(1).click();
        await page.getByLabel('Name', { exact: true }).fill(nameInternal2);
        await page.waitForTimeout(200);        
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: sizeInternal2 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await recycledItems.getByRole('row', { name: `Select row ${nameInternal2} ${sizeInternal2}` }).getByRole('button', { name: '󰍝' }).click();
        await page.waitForTimeout(500);
        await page.getByRole('menuitem').getByText('Delete').click();
        await page.getByRole('button', { name: 'Yes' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(recycledItems.getByRole('grid')).not.toContainText(nameInternal2);

        await page.getByRole('button', { name: '󱪝 Create' }).nth(1).click();
        await page.getByLabel('Name', { exact: true }).fill(nameInternal3);
        await page.waitForTimeout(200);        
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: sizeInternal3 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(recycledItems.getByRole('grid')).toContainText(nameInternal3);

        await recycledItems.getByRole('button', { name: '󰈲 Filter' }).click();
        await addFilter(page, 'NAME', 'Like', 'Equal', nameInternal3, 'text');
        await applyFilters(page, apiHelper, 1, false);

        await page.getByRole('button', { name: '󰌸 Remove' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        // wait for derived table to surely update
        await page.waitForTimeout(300);

        await expect(recycledItems.first()).not.toContainText(nameInternal3);

        await openClearAndApplyFilters(page, apiHelper, 1, false);

        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await openClearAndApplyFilters(page, apiHelper, 1, false);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: nameInternal3, type: 'text' },
        ]);
        await page.getByRole('row', { name: `Select row ${nameInternal3} ${sizeInternal3}` }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await recycledItems.getByRole('button', { name: '󰈲 Filter' }).click();
        await addFilter(page, 'NAME', 'Like', 'Equal', nameInternal3, 'text');
        await applyFilters(page, apiHelper, 1, false);

        await page.getByRole('button', { name: '󰌸 Remove' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(recycledItems.first()).not.toContainText(nameInternal3);

        await openClearAndApplyFilters(page, apiHelper, 1, false);

        await page.getByRole('button', { name: '󱪝 Create' }).nth(1).click();
        await page.getByLabel('Name', { exact: true }).fill(nameInternal4);
        await page.waitForTimeout(200);        
        await page.getByRole('button', { name: 'Open' }).click();
        await page.getByRole('option', { name: sizeInternal4 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(recycledItems.getByRole('grid')).toContainText(nameInternal4);
        await expect(recycledItems.getByRole('grid')).toContainText(sizeInternal4);

        await recycledItems.getByRole('button', { name: '󰈲 Filter' }).click();
        await addFilter(page, 'NAME', 'Like', 'Equal', nameInternal4, 'text');
        await applyFilters(page, apiHelper, 1, false);

        await recycledItems.getByRole('button', { name: '󰍝' }).first().click();
        await page.getByRole('menuitem').getByText('Delete').click();
        await page.getByRole('button', { name: 'Yes' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(recycledItems.getByRole('grid')).not.toContainText('Ball');

        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.getByRole('row', { name: `Select row ${nameInternal3} ${sizeInternal3}` }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await openClearAndApplyFilters(page, apiHelper, 1, false);

        await apiHelper.triggerAndWaitWithRegex(page, recycledItems.getByRole('gridcell', { name: nameInternal3 }), /.*get$/);

        await page.getByLabel('Name').click();
        await page.getByLabel('Name').press('Alt+ArrowRight');
        await page.getByLabel('Name').fill(nameInternal3_2);
        await page.getByLabel('Size').click();
        await page.getByRole('option', { name: sizeInternal3_2 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByLabel('Name')).toHaveValue(nameInternal3_2);
        await expect(page.getByLabel('Size')).toHaveValue(sizeInternal3_2);

        await page.getByLabel('Name').fill(nameInternal3);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: sizeInternal3 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByLabel('Name')).toHaveValue(nameInternal3);
        await expect(page.getByLabel('Size')).toHaveValue(sizeInternal3);

        await page.getByRole('button', { name: 'Delete' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();
    });

    test('Test Create, Update, Delete, Add, Remove on Association/Association (RecycledThings)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const size0 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const name0 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const name0_update = TEST_DATA_PREFIX + faker.string.alpha(10);
        const name1 = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Many' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Colour', { exact: true }).click();
        await page.getByLabel('Colour', { exact: true }).fill(color);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: size0 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('gridcell', { name: color }), /.*get$/);

        await navigateToCollectionRelationButton(page, page, '󰠷 RecycledThings');

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Name', { exact: true }).fill(name0);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'medium' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: 'needle', type: 'text' },
        ]);
        await page.getByRole('row', { name: 'Select row needle tiny' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();

        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: 'picture', type: 'text' },
        ]);
        await page.getByRole('row', { name: 'Select row picture medium' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();

        await expect(page.getByRole('grid')).toContainText(name0);
        await expect(page.getByRole('grid')).toContainText('medium');
        await expect(page.getByRole('grid')).toContainText('needle');
        await expect(page.getByRole('grid')).toContainText('tiny');
        await expect(page.getByRole('grid')).toContainText('picture');
        await expect(page.getByRole('grid')).toContainText('medium');

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: name0, type: 'text' },
        ]);

        await page.getByRole('button', { name: '󰍝' }).first().click();
        await page.getByRole('menuitem').getByText('Delete').click();
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Yes' }), /.*list$/);


        await openClearAndApplyFilters(page, apiHelper, 1);

        await selectAllRows(page, page.getByTestId(ThingInfoThingInfo.thingInfo._id));
        await page.getByTestId(ThingInfoThingInfo.thingInfo.thingInfo.toolbarActions.bulkRemove.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }), /.*remove$/);

        await expect(page.getByRole('grid')).not.toContainText(name0);
        await expect(page.getByRole('grid')).not.toContainText('medium');
        await expect(page.getByRole('grid')).not.toContainText('needle');
        await expect(page.getByRole('grid')).not.toContainText('tiny');
        await expect(page.getByRole('grid')).not.toContainText('picture');
        await expect(page.getByRole('grid')).not.toContainText('medium');
        await expect(page.getByRole('grid')).toContainText('No results found.');

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Name', { exact: true }).fill(name0);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'big' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Name', { exact: true }).fill(name1);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'tiny' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: 'needle', type: 'text' },
        ]);
        await page.getByRole('row', { name: 'Select row needle tiny' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();

        await expect(page.getByRole('grid')).toContainText(name0);
        await expect(page.getByRole('grid')).toContainText('big');
        await expect(page.getByRole('grid')).toContainText(name1);
        await expect(page.getByRole('grid')).toContainText('tiny');
        await expect(page.getByRole('grid')).toContainText('needle');
        await expect(page.getByRole('grid')).toContainText('tiny');

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: 'needle', type: 'text' },
        ]);
        // we need to wait for the remove to update before we delete afterwards :D
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ThingInfoThingInfo.thingInfo.thingInfo.rowActions.remove.id).first(), /.*list$/);

        await openClearAndApplyFilters(page, apiHelper, 1);
        // Ensure the grid has settled to the post-removal state before
        // selectAllRows — otherwise a stale render can include the removed
        // needle/tiny row and the bulk-delete will delete it from the system.
        await expect(page.getByRole('grid')).toContainText(name0);
        await expect(page.getByRole('grid')).toContainText(name1);
        await expect(page.getByRole('grid')).not.toContainText('needle');
        await selectAllRows(page, page.getByTestId(ThingInfoThingInfo.thingInfo._id));
        await page.getByTestId(ThingInfoThingInfo.thingInfo.thingInfo.toolbarActions.bulkDelete.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰐊 Execute Operation(s)' }), /.*delete$/);

        await expect(page.getByRole('grid')).not.toContainText(name0);
        await expect(page.getByRole('grid')).not.toContainText('big');
        await expect(page.getByRole('grid')).not.toContainText(name1);
        await expect(page.getByRole('grid')).not.toContainText('tiny');
        await expect(page.getByRole('grid')).not.toContainText('needle');
        await expect(page.getByRole('grid')).not.toContainText('tiny');
        await expect(page.getByRole('grid')).toContainText('No results found.');

        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: 'needle', type: 'text' },
        ]);
        await page.getByRole('row', { name: 'Select row needle tiny' }).getByLabel('Select row').check();
        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: 'picture', type: 'text' },
        ]);
        await page.getByRole('row', { name: 'Select row picture medium' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();

        await expect(page.getByRole('grid')).toContainText('needle');
        await expect(page.getByRole('grid')).toContainText('tiny');
        await expect(page.getByRole('grid')).toContainText('picture');
        await expect(page.getByRole('grid')).toContainText('medium');

        await page.getByRole('button', { name: '󰌸 Clear' }).click();

        await expect(page.getByRole('grid')).not.toContainText('needle');
        await expect(page.getByRole('grid')).not.toContainText('tiny');
        await expect(page.getByRole('grid')).not.toContainText('picture');
        await expect(page.getByRole('grid')).not.toContainText('medium');

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Name', { exact: true }).fill(name0);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'big' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('gridcell', { name: name0 }).click();

        await page.getByLabel('Name').click();
        await page.getByLabel('Name').press('Alt+ArrowRight');
        await page.getByLabel('Name').fill(name0_update);
        await page.getByLabel('Size').click();
        await page.getByRole('option', { name: 'medium' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByLabel('Name')).toHaveValue(name0_update);
        await expect(page.getByLabel('Size')).toHaveValue('medium');

        await page.getByRole('button').getByText('Delete').click();
        await page.getByRole('button', { name: 'Yes' }).click();
    });


    test('Test Create, Update, Delete, Add, Remove on Association/Association (CreateSmallItems)', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const size0 = faker.helpers.arrayElement(SIZE_OPTIONS);
        const name0 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const name0_update = TEST_DATA_PREFIX + faker.string.alpha(10);
        const name1 = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: 'Many' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Colour', { exact: true }).click();
        await page.getByLabel('Colour', { exact: true }).fill(color);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: size0 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('gridcell', { name: color }), /.*get$/);

        await page.getByRole('button', { name: '󰠷 CreateSmallItems' }).click();

        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: 'book', type: 'text' },
        ]);
        await expect(page.getByRole('grid')).toContainText('book');
        await expect(page.getByRole('grid')).toContainText('small');
        await page.getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Name', { exact: true }).fill(name0);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'big' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await expect(page.getByRole('grid')).toContainText(name0);
        await expect(page.getByRole('grid')).toContainText('big');
        await expect(page.getByRole('grid')).toContainText('book');
        await expect(page.getByRole('grid')).toContainText('small');


        await page.getByTestId(ItemInfoItemInfo.itemInfo._id).getByRole('button', { name: '󰈲 Filter' }).click();
        await addFilter(page, 'NAME', 'Like', 'Equal', name0, 'text');
        await applyFilters(page, apiHelper, 1, false);

        await page.getByTestId(ItemInfoItemInfo.itemInfo._id).getByRole('button', { name: '󰍝' }).first().click();
        await page.getByRole('menuitem').getByText('Delete').click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes' }), /.*list$/);


        await openClearAndApplyFilters(page, apiHelper, 1);

        await selectAllRows(page, page.getByTestId(ItemInfoItemInfo.itemInfo._id));
        await page.getByTestId(ItemInfoItemInfo.itemInfo.itemInfo.toolbarActions.bulkRemove.id).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

        await expect(page.getByRole('grid')).toContainText('No results found.');

        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Like', value: 'book', type: 'text' },
        ]);
        await page.getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Name', { exact: true }).fill(name0);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'big' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Name', { exact: true }).fill(name1);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'small' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await expect(page.getByRole('grid')).toContainText(name0);
        await expect(page.getByRole('grid')).toContainText('big');
        await expect(page.getByRole('grid')).toContainText(name1);
        await expect(page.getByRole('grid')).toContainText('small');
        await expect(page.getByRole('grid')).toContainText('book');
        await expect(page.getByRole('grid')).toContainText('small');

        await page.getByRole('row', { name: `Select row ${name1} small` }).getByLabel('Select row').check();
        await page.getByRole('row', { name: `Select row ${name0} big` }).getByLabel('Select row').check();
        await page.getByTestId(ItemInfoItemInfo.itemInfo.itemInfo.toolbarActions.bulkDelete.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰐊 Execute Operation(s)' }), /.*delete$/);

        await page.getByRole('gridcell', { name: 'book' }).click();
        await page.getByRole('button', { name: '󰁍 Back' }).click();


        await page.getByRole('button', { name: '󰌸 Remove', exact:true }).click();

        await expect(page.getByRole('grid')).toContainText('No results found.');

        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Name', { exact: true }).fill(name0);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'big' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await openClearAndApplyFilters(page, apiHelper, 1);

        await expect(page.getByRole('grid')).toContainText(name0);
        await expect(page.getByRole('grid')).toContainText('big');
        await expect(page.getByRole('grid')).toContainText('book');
        await expect(page.getByRole('grid')).toContainText('small');

        await page.getByRole('button', { name: '󰌸 Clear' }).click();

        await expect(page.getByRole('grid')).toContainText('No results found.');

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Name', { exact: true }).fill(name0);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: 'medium' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('gridcell', { name: name0 }).click();

        await page.getByLabel('Name').click();
        await page.getByLabel('Name').press('Alt+ArrowRight');
        await page.getByLabel('Name').fill(name0_update);
        await page.getByLabel('Size').click();
        await page.getByRole('option', { name: 'small' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByLabel('Name')).toHaveValue(name0_update);
        await expect(page.getByLabel('Size')).toHaveValue('small');

        await page.getByRole('button', { name: '󰁍 Back' }).click();

        await page.getByRole('button', { name: '󰍝' }).click();
        await page.getByRole('menuitem').getByText('Delete').click();
        await page.getByRole('button', { name: 'Yes' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰁍 Back' }), /.*get$/);

        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'NAME', startOption: 'Like', option: 'Equal', value: name0, type: 'text' },
        ]);
        await page.getByRole('row', { name: `Select row ${name0} big` }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await page.getByRole('button', { name: '󰍝' }).first().click();
        await page.getByRole('menuitem').getByText('Delete').click();
        await page.getByRole('button', { name: 'Yes' });

    });

    test('Delete created item', async ({ page }) => {
        const color = TEST_DATA_PREFIX + faker.string.alpha(10);
        const size0 = faker.helpers.arrayElement(SIZE_OPTIONS);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Many' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Colour', { exact: true }).click();
        await page.getByLabel('Colour', { exact: true }).fill(color);
        await page.waitForTimeout(200);        
        await page.getByLabel('Size', { exact: true }).click();
        await page.getByRole('option', { name: size0 }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'COLOUR', startOption: 'Like', option: 'Equal', value: color, type: 'text' },
        ]);

        await selectAllRows(page, page.getByTestId(BoxManyRelationsBoxManyRelations.boxManyRelations._id));
        await page.getByTestId(BoxManyRelationsBoxManyRelations.boxManyRelations.boxManyRelations.toolbarActions.bulkDelete.id).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
    });
});
