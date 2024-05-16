import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker, HelpersModule, pl } from '@faker-js/faker';
import { assertRows, formatNumber, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from './utils';

test.describe('Test Florists operations ()', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, floristsName: string): Promise<void> => {

        await page.goto('');
        await page.getByRole('button', { name: 'Florists' }).click();

        // Gardner
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create', exact: true }), /.*template$/);
        await page.getByLabel('Name', { exact: true }).click();
        await page.getByLabel('Name', { exact: true }).fill(floristsName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create', exact: true }), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'like', value: floristsName, type: 'text' },
            ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: floristsName }), /.*get$/);

    }


   test('Create Bouquet Plan operation (output type is unmapped transfer object 0..1)', async ({ page }) => {
        const floristsName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, floristsName);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'CreateBouquetPlan', exact: true }), /.*get$/);

        await expect(page.getByRole('grid').nth(0)).toContainText('Rose');

        await expect(page.getByRole('grid').nth(1)).toContainText('Dandelion');
        await expect(page.getByRole('grid').nth(1)).toContainText('Calendula');
        await expect(page.getByRole('grid').nth(1)).toContainText('Tulip');
        await expect(page.getByLabel('WrapperColour')).toHaveValue('silver');

        await page.getByRole('button', { name: '󰁍 Back'}).click();
        
    });

    test('Create Bouquet operation (output type is entity type 0..1)', async ({ page }) => {
        const floristsName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, floristsName);

       await page.getByRole('button', { name: 'Florists' }).click();
       await page.getByRole('gridcell', { name: floristsName }).click();
       await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'CreateBouquet', exact: true }), /.*get$/);

       await expect(page.getByLabel('Pretty')).toBeChecked();
       await expect(page.getByLabel('Decoration')).toHaveValue('ribbon');
       await expect(page.getByRole('button', { name: 'Origin' })).toBeEnabled();

       await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'RedFlowers 󰁔', exact: true }), /.*list$/);
       await expect(tableHelper.getRows(page)).toHaveCount(1);
       await expect(page.getByRole('grid')).toContainText('red');

       await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰁍 Back', exact: true }), /.*get$/);
       await expect(tableHelper.getRows(page)).toHaveCount(5);

       await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰁍 Back', exact: true }), /.*get$/);
        
    });

    test('Decorate Garden operation (output type is mapped transfer object 0..1)', async ({ page }) => {
        const floristsName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, floristsName);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰎏 DecorateGarden' }), /.*get$/);
 
        await expect(page.getByLabel('Address')).toHaveValue('52 Silk Road, Rainbow City');
        await expect(page.getByLabel('Pretty')).toBeChecked();
        await expect(page.getByLabel('Gnome', { exact : true })).toHaveValue('red');
        await expect(page.getByLabel('Type', { exact: true })).toContainText('japanese');
        await expect(page.getByLabel('Lawn')).toHaveValue('11 Silver Square, Orchid Town');

        await expect(page.getByRole('grid').nth(0).getByRole('row')).toHaveCount(3);
        await expect(page.getByRole('grid').nth(1).getByRole('row')).toHaveCount(2);
        await expect(page.getByRole('grid').nth(2).getByRole('row')).toHaveCount(9);
        
        await page.getByRole('button', { name: '󰁍 Back' }).click();
    });

});
