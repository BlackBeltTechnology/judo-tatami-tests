import { test, expect, type Page } from '@playwright/test';
import { TableHelper } from '../../../action_group_test__god/playwright/helpers/TableHelper';

test.describe('Test Single Association View Page', () => {
    const tableHelper: TableHelper = new TableHelper();

    test('Can navigate from creature view page to planet view page', async ({ page }) => {
      await page.goto('');
      await page.getByRole('button', { name: '󱗃 Creatures' }).click();
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('Adam');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "id")).toContainText('1');
      await page.getByRole('cell', { name: 'Adam' }).click();
      await page.getByRole('button', { name: 'Planet 󰁔' }).click();
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('Adam');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "id")).toContainText('1');
    });
});
