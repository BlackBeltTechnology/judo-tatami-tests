import { test, expect, type Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import { openAddAndApplyFilters, TEST_DATA_PREFIX } from '../helpers/utils';

test.describe('Test Florists row operations', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, floristsName: string): Promise<void> => {

        await apiHelper.gotoWithWait(page);
        await page.getByRole('button', { name: 'Florists' }).click();

        // Florist
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create', exact: true }), /.*template$/);
        await page.getByLabel('Name', { exact: true }).nth(0).click();
        await page.getByLabel('Name', { exact: true }).nth(0).fill(floristsName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create', exact: true }), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: floristsName, type: 'text' },
            ]);
    }

   test('Create Bouquet Plan row operation (output type is unmapped transfer object 0..1)', async ({ page }) => {
        const floristsName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, floristsName);
        await page.waitForTimeout(300);

        await page.getByRole('button', { name: '󰍝' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('menuitem', { name: '󰅂 CreateBouquetPlan' }), /.*list$/);

        await expect(page.getByRole('grid').nth(0)).toContainText('Rose');

        await expect(page.getByRole('grid').nth(1)).toContainText('Dandelion');
        await expect(page.getByRole('grid').nth(1)).toContainText('Calendula');
        await expect(page.getByRole('grid').nth(1)).toContainText('Tulip');
        await expect(page.getByLabel('WrapperColour')).toHaveValue('silver');

        await page.getByRole('button', { name: '󰁍 Back'}).click();
        
    });

    test('Create Bouquet row operation (output type is entity type 0..1)', async ({ page }) => {
        const floristsName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, floristsName);
        await page.waitForTimeout(300);

        await page.getByRole('button', { name: '󰍝' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('menuitem', { name: '󰅂 CreateBouquet', exact : true }), /.*get$/);

       await expect(page.getByLabel('Pretty')).toBeChecked();
       await expect(page.getByLabel('Decoration')).toHaveValue('ribbon');
       await expect(page.getByRole('button', { name: '󰎏 Origin' })).toBeEnabled();

       await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 RedFlowers', exact: true }), /.*list$/);
       await expect(tableHelper.getRows(page)).toHaveCount(1);
       await expect(page.getByRole('grid')).toContainText('red');

       await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰁍 Back', exact: true }), /.*get$/);
       await expect(tableHelper.getRows(page)).toHaveCount(5);

       await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰁍 Back', exact: true }), /.*list$/);
        
    });

    test('Decorate Garden row operation (output type is mapped transfer object 0..1)', async ({ page }) => {
        const floristsName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, floristsName);
        await page.waitForTimeout(300);

        await page.getByRole('button', { name: '󰍝' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('menuitem', { name: '󰅂 DecorateGarden', exact : true }), /.*get$/);
 
        await expect(page.getByLabel('Address')).toHaveValue('52 Silk Road, Rainbow City');
        await expect(page.getByLabel('Pretty')).toBeChecked();
        await expect(page.getByLabel('Gnome', { exact : true })).toHaveValue('red');
        await expect(page.getByLabel('Type', { exact: true })).toHaveValue('japanese');
        await expect(page.getByLabel('Lawn')).toHaveValue('11 Silver Square, Orchid Town');

        await expect(page.getByRole('grid').nth(0).getByRole('row')).toHaveCount(3);
        await expect(page.getByRole('grid').nth(1).getByRole('row')).toHaveCount(2);
        await expect(page.getByRole('grid').nth(2).getByRole('row')).toHaveCount(9);
        
        await page.getByRole('button', { name: '󰁍 Back' }).click();
    });

});
