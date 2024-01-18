import { test, expect, type Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';

test.describe('Test Single Association View Page', () => {
    const tableHelper: TableHelper = new TableHelper();

    test('Can navigate from creature view page to planet view page', async ({ page }) => {
      const firstRow = tableHelper.getRow(page, 1);
      await page.goto('http://localhost:5173/');
      await page.getByRole('button', { name: '󱗃 Creatures' }).click();
      await expect(tableHelper.getCell(firstRow, "name")).toContainText('Adam');
      await expect(tableHelper.getCell(firstRow, "id")).toContainText('3');
      await page.getByRole('cell', { name: 'Adam' }).click();
      await page.getByRole('button', { name: 'Planet 󰁔' }).click();
      await expect(tableHelper.getCell(firstRow, "name")).toContainText('Adam');
      await expect(tableHelper.getCell(firstRow, "id")).toContainText('3');
    });
})



