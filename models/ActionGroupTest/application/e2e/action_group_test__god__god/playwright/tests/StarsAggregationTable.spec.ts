import { test, expect } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { assertRows, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from './utils';

test.describe('Stars Aggregation Composition Table on Galaxies Access View Page (Create, Update, Delete)', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const GALAXY_NAME_0 = TEST_DATA_PREFIX + faker.string.alpha(10);
    const GALAXY_NAME_1 = TEST_DATA_PREFIX + faker.string.alpha(10);
    const GALAXY_NAME_2 = TEST_DATA_PREFIX + faker.string.alpha(10);

    test('Aggregation Table {C,U,D}', async ({ page }) => {
        await page.goto('');

        // Create test galaxy

        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill(GALAXY_NAME_0);
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill(GALAXY_NAME_0 + '-Cons');
        await page.getByRole('textbox', { name: 'Magnitude' }).click();
        await page.getByRole('textbox', { name: 'Magnitude' }).fill('3.2');
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Create' }));

        // Work with galaxy

        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'like', value: GALAXY_NAME_0, type: 'text' },
        ], false);

        await page.getByRole('cell', { name: GALAXY_NAME_0, exact: true }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('A');
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('B');
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('C');
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(3);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'A' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'B' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'C' }],
        ]);

        await page.getByRole('cell', { name: 'A' }).click();

        await page.getByRole('textbox', { name: 'name' }).click();
        await page.getByRole('textbox', { name: 'name' }).fill('A1');
        await page.getByRole('button', { name: '󰆓 Update' }).click();

        await page.getByRole('button', { name: '󰁍 Back' }).click();

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'A1' }],
        ]);

        // do not wait a backend call, table is eager
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'equal', value: 'A1', type: 'text' },
        ], false);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'A1' }],
        ]);

        // do not wait a backend call, table is eager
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
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'B' }],
        ]);

        await page.getByRole('cell', { name: 'B' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox').click();
        await page.getByRole('textbox').fill('CC');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*get$/);

        await expect(tableHelper.getRows(page)).toHaveCount(1);

        await expect(page.locator('#God\\/\\(esm\\/_GuuWAE7vEeycO-gUAWxcVg\\)\\/TabularReferenceFieldRelationDefinedTable .MuiDataGrid-row > div[data-field="name"]').nth(0)).toContainText('CC');

        await page.getByRole('button', { name: '󰁍 Back' }).click();

        await page.getByLabel('Select all rows').check();
        await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
    });

    test('Paging Aggregation Table', async ({ page }) => {
        await page.goto('');

        // Create test galaxy

        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();

        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill(GALAXY_NAME_1);
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill(GALAXY_NAME_1 + '-Cons');
        await page.getByRole('textbox', { name: 'Magnitude' }).click();
        await page.getByRole('textbox', { name: 'Magnitude' }).fill('3.2');

        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Create' }));

        // Work with galaxy

        const nameList = ["a", 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm']

        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'like', value: GALAXY_NAME_1, type: 'text' },
        ]);

        await page.getByRole('cell', { name: GALAXY_NAME_1, exact: true }).click();

        for (let name of nameList) {
            await page.getByRole('button', { name: '󱪝 Create' }).click();
            await page.getByRole('textbox', { name: 'Name' }).fill(name);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*get$/);
        }

        await page.getByLabel('Go to next page').click();

        await expect(tableHelper.getRows(page)).toHaveCount(3);

        await page.getByLabel('Go to previous page').click();

        await expect(tableHelper.getRows(page)).toHaveCount(10);

        await page.getByLabel('Go to next page').click();

        await page.getByLabel('10').click();
        await page.getByRole('option', { name: '25' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(13);

        await page.getByLabel('25').click();
        await page.getByRole('option', { name: '50' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(13);

        await page.getByLabel('50').click();
        await page.getByRole('option', { name: '5', exact: true }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(5);

        await page.getByLabel('Select all rows').check();
        await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
    });

    test('Sorting on Aggregation Table', async ({ page }) => {
        await page.goto('');

        // Create test galaxy

        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();

        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill(GALAXY_NAME_2);
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill(GALAXY_NAME_2 + '-Cons');
        await page.getByRole('textbox', { name: 'Magnitude' }).click();
        await page.getByRole('textbox', { name: 'Magnitude' }).fill('3.2');

        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Create' }));

        // Work with galaxy

        const nameList = ["a", 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm']

        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'like', value: GALAXY_NAME_2, type: 'text' },
        ]);

        await page.getByRole('cell', { name: GALAXY_NAME_2, exact: true }).click();

        for (const name of nameList) {
            await page.getByRole('button', { name: '󱪝 Create' }).click();
            await page.getByRole('textbox', { name: 'Name' }).fill(name);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*get$/);
        }

        await page.getByText('Name', { exact: true }).click();

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'a' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'b' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'c' }],
        ]);

        // await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('a');
        // await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "name")).toContainText('b');
        // await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "name")).toContainText('c');

        await page.getByText('Name', { exact: true }).click();

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'm' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'l' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'k' }],
        ]);

        await page.getByText('Name', { exact: true }).click();

        await page.getByLabel('Select all rows').check();
        await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
    });
});
