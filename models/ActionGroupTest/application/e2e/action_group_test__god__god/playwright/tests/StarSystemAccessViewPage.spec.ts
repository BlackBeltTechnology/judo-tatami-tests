import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker, HelpersModule, pl } from '@faker-js/faker';
import { assertRows, formatNumber, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from '../helpers/utils';

test.describe('Test the Star Systems Access View Page', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

   test('Test Stars Composition Association Table {C,D}', async ({ page }) => {
        const systemName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const starName1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const starName2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const starName3 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const starName4 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const starName5 = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        await page.getByRole('button', { name: '󰙴 Star Systems' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill(systemName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByLabel('Name *').fill(starName1);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰌷' }), /.*range$/);
        await page.getByRole('gridcell', { name: 'Observation1' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
        await page.getByRole('gridcell', { name: 'Observation1' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);

        await page.getByRole('button', { name: '󰄬 Ok' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝', exact: true }), /.*template$/);
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill(starName2);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰌷' }), /.*range$/);
        await page.getByRole('gridcell', { name: 'Observation1' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
        await page.getByRole('gridcell', { name: 'Observation1' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'Name', startOption: 'Like', option: 'Like', value: systemName, type: 'text' },
        ]);
        
        await page.getByRole('gridcell', { name: systemName }).click();

        await page.getByRole('button', { name: '󰁔 Stars', exact: true }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill(starName3);
        await page.getByRole('button', { name: '󰌷' }).click();
        await page.getByRole('gridcell', { name: 'Observation2' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
        await page.getByRole('gridcell', { name: 'Observation2' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(page.getByRole('grid')).toContainText(starName3);

        await page.getByRole('gridcell', { name: starName3 }).click();
        await page.getByRole('button', { name: '󰗨 Delete' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);
        await expect(page.getByRole('grid')).not.toContainText(starName3);
        
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill(starName4);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰌷' }), /.*range$/);
        await page.getByRole('gridcell', { name: 'Observation1' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
        await page.getByRole('gridcell', { name: 'Observation2' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(page.getByRole('grid')).toContainText(starName4);

        await page.getByRole('button', { name: '󰗨 Delete' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);
        await expect(page.getByRole('grid')).not.toContainText(starName4);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByLabel('Name *').fill(starName5);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰌷' }), /.*range$/);
        await page.getByRole('gridcell', { name: 'Observation1' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
        await page.getByRole('gridcell', { name: 'Observation1' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(page.getByRole('grid')).toContainText(starName5);

        await page.getByLabel('Select row').check();
        await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);
        await expect(page.getByRole('grid')).not.toContainText(starName5);

    });

});
