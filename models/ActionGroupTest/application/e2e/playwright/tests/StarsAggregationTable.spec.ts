import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';

test.describe('Stars Aggregation Composition Table on Galaxie Access View Page (Create, Update, Delete)', () => {
    const tableHelper: TableHelper = new TableHelper();

    test('Aggregation Table {C,U,D}', async ({ page }) => {
        await page.goto('');

        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('Name').click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('Acallaris');
        await page.getByRole('button', { name: 'Apply (1)' }).click();
        await page.getByRole('cell', { name: 'Acallaris' }).click();

        // Delete before the test
        try {
            await page.getByLabel('Select all rows').check();
            await page.getByRole('button', { name: '󰗨 Delete' }).nth(1).click();
            await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
            await page.getByRole('button', { name: 'Close', exact: true }).click();
        } catch (error) {

        }
        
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

        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('A');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "name")).toContainText('B');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "name")).toContainText('C');

        await page.getByRole('cell', { name: 'A' }).click();
        await page.getByRole('textbox', { name: 'name' }).click();
        await page.getByRole('textbox', { name: 'name' }).fill('A1');
        await page.getByRole('button', { name: '󰆓 Save' }).click();
        await page.getByRole('button', { name: '󰁍 Back' }).click();

        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('A1');

        await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menuitem').getByText('Name').click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('A');
        await page.getByRole('button', { name: 'Apply (1)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(1);

        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('A');

        await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
        await page.getByRole('button', { name: 'Clear all' }).click();
        await page.getByRole('button', { name: 'Apply (0)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(3);

        await page.getByRole('row', { name: 'Select row A1' }).getByRole('button').click();
        await page.getByRole('button', { name: 'Yes' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(2);

        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('B');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "name")).toContainText('C');

        await page.getByRole('row', { name: 'Select row C' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󰗨 Delete' }).nth(1).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
        await page.getByRole('button', { name: 'Close', exact: true }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(1);

        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('B');

        await page.getByRole('cell', { name: 'B' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox').click();
        await page.getByRole('textbox').fill('CC');
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(1);

        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('CC');

        await page.getByRole('button', { name: '󰁍 Back' }).click();
        await page.getByLabel('Select all rows').check();
        await page.getByRole('button', { name: '󰗨 Delete' }).nth(1).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
        await page.getByRole('button', { name: 'Close', exact: true }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);

    });
})