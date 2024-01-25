import { test, expect, type Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';


test.describe('Test Aggregation Tables', () => {
    const tableHelper: TableHelper = new TableHelper();
    test('Values are fine', async ({ page }) => {
        await page.goto('http://localhost:5173/');
        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        await page.getByRole('cell', { name: 'Acallaris' }).click();
        const firstRow = tableHelper.getRow(page, 1);
        const secondRow = tableHelper.getRow(page, 2);
        const thirdRow = tableHelper.getRow(page, 3);
        await expect(tableHelper.getCell(firstRow,'name')).toContainText('aaa');
        await expect(tableHelper.getCell(secondRow,'name')).toContainText('bbb');
        await expect(tableHelper.getCell(thirdRow,'name')).toContainText('ccc');
        tableHelper.getCell(firstRow,'name').click();
        await expect(tableHelper.getCell(firstRow,'name')).toContainText('asd dfff');
        await expect(tableHelper.getCell(secondRow,'name')).toContainText('bbb');
    });
})



