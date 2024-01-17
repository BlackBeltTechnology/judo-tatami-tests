import { test, expect } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';

test.describe('Purge', () => {
    const tableHelper: TableHelper = new TableHelper();

    test('Purge form me', async ({ page }) => {
        await page.goto('http://localhost:8181/ActionGroupTest/God/');
        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('Name').click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('TestGalaxy');
        await page.getByRole('button', { name: 'Apply (1)' }).click();

        await page.getByLabel('Select all rows').check();
        await page.getByRole('button', { name: '󰗨 Delete' }).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
        await page.getByRole('button', { name: 'Close', exact: true }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);

        await page.getByRole('button', { name: '󱗃 Creatures' }).click();
        await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('Name').click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('Creature');
        await page.getByRole('button', { name: 'Apply (1)' }).click();
        await page.getByLabel('Select all rows').check();
        await page.getByRole('button', { name: '󰗨 Delete' }).first().click();
        await page.getByText('CloseExecute Operation(s)').click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
        await page.getByRole('button', { name: 'Close', exact: true }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);
    });
})
