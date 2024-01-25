import { test, expect, type Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';

test.describe('Test Single Aggregation View Page', () => {
    const tableHelper: TableHelper = new TableHelper();

    test('Edit astronout', async ({ page }) => {
        await page.goto('http://localhost:5173/');
        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill('AAA');
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill('AAA');
        await page.getByRole('button', { name: '󰆓 Create' }).click();
        await page.getByRole('cell', { name: 'AAA' }).first().click();
        await page.getByTitle('Open search dialog').click();
        await page.getByRole('row', { name: 'Select row Michael E. Brown 10/04/' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await page.getByRole('button', { name: '󰆓 Save' }).click();
        await page.waitForTimeout(2000);
        await page.getByTitle('Navigate to element').click();
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').clear();
        await page.getByLabel('Name *').fill('Michael E. Brown Edited');
        await page.getByPlaceholder('MM/DD/YYYY').click();
        await page.getByPlaceholder('MM/DD/YYYY').fill('11/05/2022');
        await page.getByRole('button', { name: '󰆓 Save' }).click();
        await page.getByRole('button', { name: '󰁍 Back' }).click();
        await page.getByLabel('Open', { exact: true }).click();
        await page.locator('div').filter({ hasText: /^Discoverer$/ }).first().click();
        await page.getByRole('button', { name: '󰈈' }).click();
        await expect(page.getByLabel('Name *')).toHaveValue('Michael E. Brown Edited');
        await expect(page.getByPlaceholder('MM/DD/YYYY')).toHaveValue('11/05/2022');
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').clear();
        await page.getByLabel('Name *').fill('Michael E. Brown');
        await page.getByPlaceholder('MM/DD/YYYY').click();
        await page.getByPlaceholder('MM/DD/YYYY').fill('10/04/2023');
        await page.getByRole('button', { name: '󰆓 Save' }).click();
        await page.getByRole('button', { name: '󰁍 Back' }).click();
        await page.getByRole('button', { name: '󰗨 Delete' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();
    });
})



