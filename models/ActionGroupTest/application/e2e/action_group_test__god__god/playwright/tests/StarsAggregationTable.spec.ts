import {test, expect, Page} from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { assertRows, navigateToAccess, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from '../helpers/utils';
import { ViewStarView } from '../helpers/visualElementIds/VisualElementIds';

test.describe('Stars Aggregation Composition Table on Galaxies Access View Page (Create, Update, Delete)', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, galaxyName: string): Promise<void> => {
        await apiHelper.gotoWithWait(page);
        await page.getByRole('button', {name: '󰵲 Galaxies'}).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill(galaxyName);
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill(galaxyName + '-Cons');
        await page.getByRole('textbox', { name: 'Magnitude' }).click();
        await page.getByRole('textbox', { name: 'Magnitude' }).fill('3.2');
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Create' }));
    };

    test('Aggregation Table {C,U,D}', async ({ page }) => {
        const GALAXY_NAME_0 = TEST_DATA_PREFIX + faker.string.alpha(10);

        // Create test galaxy
        await prepareTest(page, GALAXY_NAME_0);
        // Work with galaxy
        await navigateToAccess(page, '󰵲 Galaxies');

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: GALAXY_NAME_0, type: 'text' },
        ], false);
        await page.waitForTimeout(200);

        await page.getByRole('gridcell', { name: GALAXY_NAME_0, exact: true }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByRole('textbox', { name: 'Name' }).fill('A');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
          await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByRole('textbox', { name: 'Name' }).fill('B');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
          await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('C');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
          await page.waitForTimeout(200);


        await expect(tableHelper.getRows(page)).toHaveCount(3);

        await tableHelper.getCell(tableHelper.getRow(page, 0), "name").click();
    
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'A' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'B' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'C' }],
        ]);

        await page.getByRole('gridcell', { name: 'A' }).click();

        await page.getByRole('textbox', { name: 'name' }).click();
        await page.getByRole('textbox', { name: 'name' }).fill('A1');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Ok' }), /.*~validate$/);


        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'A1' }],
        ]);

        // do not wait for backend call, table is eager
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: 'A1', type: 'text' },
        ], false);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'A1' }],
        ]);

        // do not wait for backend call, table is eager
        await openClearAndApplyFilters(page, apiHelper, 1, false);

        await expect(tableHelper.getRows(page)).toHaveCount(3);

        await page.getByRole('row', { name: 'Select row A1' }).getByRole('button', { name: '󰗨 Delete' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(2);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'B' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'C' }],
        ]);

        await page.getByRole('row', { name: 'Select row C' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󰗨 Delete selected' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'B' }],
        ]);

        await page.getByRole('gridcell', { name: 'B' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByRole('textbox').click();
        await page.getByRole('textbox').fill('CC');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);

        await page.waitForTimeout(200);

        await expect(tableHelper.getRows(page.getByRole('dialog'))).toHaveCount(1);


        const planets = page.getByTestId(ViewStarView.planets._id).first();

        await expect(planets).toContainText('CC');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await page.getByLabel('Select all rows').check();
        await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
    });

    test('Aggregation Compositon Table missing required elements', async ({ page }) => {
        const GALAXY_NAME_0 = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, GALAXY_NAME_0);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: GALAXY_NAME_0, type: 'text' },
        ], false);
        await page.waitForTimeout(200);

        await page.getByRole('gridcell', { name: GALAXY_NAME_0, exact: true }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);

        await expect(page.getByText('Missing required attribute.')).toBeVisible();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('A');
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(tableHelper.getRows(page)).toHaveCount(1);

        // Create more at once
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByRole('textbox', { name: 'Name' }).fill('B');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await expect(page.getByText('Missing required attribute.')).toBeVisible();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('C');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(tableHelper.getRows(page)).toHaveCount(3);

    });

    test('Paging Aggregation Table', async ({ page }) => {
        // Create test galaxy
        const GALAXY_NAME_1 = TEST_DATA_PREFIX + faker.string.alpha(10);


        await prepareTest(page, GALAXY_NAME_1);

        // Work with galaxy

        const nameList = ["a", 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm']

        await navigateToAccess(page, '󰵲 Galaxies');
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: GALAXY_NAME_1, type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: GALAXY_NAME_1, exact: true }).click();

        for (let name of nameList) {
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
            await page.getByRole('textbox', { name: 'Name' }).fill(name);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        }

        await page.getByLabel('Go to next page').click();

        await expect(tableHelper.getRows(page)).toHaveCount(3);

        await page.getByLabel('Go to previous page').click();

        await expect(tableHelper.getRows(page)).toHaveCount(10);

        await page.getByLabel('Go to next page').click();

        await page.getByLabel('10').first().click();
        await page.getByRole('option', { name: '25' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(13);

        await page.getByLabel('25').first().click();
        await page.getByRole('option', { name: '50' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(13);

        await page.getByLabel('50').first().click();
        await page.getByRole('option', { name: '5', exact: true }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(5);

        await page.getByLabel('Select all rows').check();
        await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

    });

    test('Sorting on Aggregation Table', async ({ page }) => {
        // Create test galaxy
        const GALAXY_NAME_2 = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, GALAXY_NAME_2);

        // Work with galaxy

        const nameList = ["a", 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm']

        await navigateToAccess(page, '󰵲 Galaxies');
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: GALAXY_NAME_2, type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: GALAXY_NAME_2, exact: true }).click();

        for (const name of nameList) {
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
            await page.getByRole('textbox', { name: 'Name' }).fill(name);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        }

        await page.locator('div').filter({ hasText: /^Name$/ }).nth(2).click();

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'a' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'b' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'c' }],
        ]);

        await page.locator('div').filter({ hasText: /^Name$/ }).nth(2).click();

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'm' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'l' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'k' }],
        ]);

        await page.locator('div').filter({ hasText: /^Name$/ }).nth(2).click();

        await page.getByLabel('Select all rows').check();
        await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
    });


});
