import { test, expect, type Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';


test.describe('Test List Association Relation Table Page', () => {
    const tableHelper: TableHelper = new TableHelper();

    test('Open matters view and loads data', async ({ page }) => {
      await page.goto('http://localhost:5173/');
      await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
      await page.getByRole('cell', { name: 'Acallaris' }).click();
      await page.getByRole('button', { name: 'Matter 󰁔' }).click();
      const firstRow = tableHelper.getRow(page, 1);
      const secondRow = tableHelper.getRow(page, 2);
      const thirdRow = tableHelper.getRow(page, 3);
        await expect(tableHelper.getCell(firstRow, "type")).toContainText('intergalacticDust');
        await expect(tableHelper.getCell(firstRow, "mass")).toHaveText('5');
        await expect(tableHelper.getCell(secondRow, "type")).toHaveText('interstellarMedium');
        await expect(tableHelper.getCell(secondRow, "mass")).toHaveText('12');
        await expect(tableHelper.getCell(thirdRow, "type")).toHaveText('dark');
        await expect(tableHelper.getCell(thirdRow, "mass")).toHaveText('12');
    });

    test('Test sort matters', async ({ page }) => {
      await page.goto('http://localhost:5173/');
      await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
      await page.getByRole('cell', { name: 'Acallaris' }).click();
      await page.getByRole('button', { name: 'Matter 󰁔' }).click();
      const firstRow = tableHelper.getRow(page, 1);
      const secondRow = tableHelper.getRow(page, 2);
      const thirdRow = tableHelper.getRow(page, 3);
        await expect(tableHelper.getCell(firstRow, "type")).toContainText('intergalacticDust');
        await expect(tableHelper.getCell(firstRow, "mass")).toHaveText('5');
        await expect(tableHelper.getCell(secondRow, "type")).toHaveText('interstellarMedium');
        await expect(tableHelper.getCell(secondRow, "mass")).toHaveText('12');
        await expect(tableHelper.getCell(thirdRow, "type")).toHaveText('dark');
        await expect(tableHelper.getCell(thirdRow, "mass")).toHaveText('12');
        await page.getByLabel('Sort', { exact: true }).click();
        await expect(tableHelper.getCell(firstRow, "type")).toContainText('intergalacticDust');
        await expect(tableHelper.getCell(firstRow, "mass")).toHaveText('444');
        await expect(tableHelper.getCell(secondRow, "type")).toHaveText('intergalacticDust');
        await expect(tableHelper.getCell(secondRow, "mass")).toHaveText('444');
        await expect(tableHelper.getCell(thirdRow, "type")).toHaveText('intergalacticDust');
        await expect(tableHelper.getCell(thirdRow, "mass")).toHaveText('333');
    });

    test('Filter matters', async ({ page }) => {
      await page.goto('http://localhost:5173/');
      await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
      await page.getByRole('cell', { name: 'Acallaris' }).click();
      await page.getByRole('button', { name: 'Matter 󰁔' }).click();
      const firstRow = tableHelper.getRow(page, 1);
      const secondRow = tableHelper.getRow(page, 2);
      const thirdRow = tableHelper.getRow(page, 3);
      const fourthRow = tableHelper.getRow(page, 4);
        await expect(tableHelper.getCell(firstRow, "type")).toContainText('intergalacticDust');
        await expect(tableHelper.getCell(firstRow, "mass")).toHaveText('5');
        await expect(tableHelper.getCell(secondRow, "type")).toHaveText('interstellarMedium');
        await expect(tableHelper.getCell(secondRow, "mass")).toHaveText('12');
        await expect(tableHelper.getCell(thirdRow, "type")).toHaveText('dark');
        await expect(tableHelper.getCell(thirdRow, "mass")).toHaveText('12');

        await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('type').click();
        await page.getByLabel('equals').click();
        await page.getByRole('option', { name: 'notEquals' }).click();
        await page.getByLabel('​', { exact: true }).click();
        await page.getByRole('option', { name: 'dark' }).click();
        await page.getByRole('button', { name: 'Apply (1)' }).click();

        await expect(tableHelper.getCell(firstRow, "type")).toContainText('intergalacticDust');
        await expect(tableHelper.getCell(firstRow, "mass")).toHaveText('5');
        await expect(tableHelper.getCell(secondRow, "type")).toHaveText('interstellarMedium');
        await expect(tableHelper.getCell(secondRow, "mass")).toHaveText('12');
        await expect(tableHelper.getCell(thirdRow, "type")).toHaveText('intergalacticDust');
        await expect(tableHelper.getCell(thirdRow, "mass")).toHaveText('22');

        await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
        await page.getByLabel('Operation').click();
        await page.getByRole('option', { name: 'equals', exact: true }).click();
        await page.getByRole('button', { name: 'Apply (1)' }).click();
        
        await expect(tableHelper.getCell(firstRow, "type")).toContainText('dark');
        await expect(tableHelper.getCell(firstRow, "mass")).toHaveText('12');
        await expect(tableHelper.getCell(secondRow, "type")).toHaveText('dark');
        await expect(tableHelper.getCell(secondRow, "mass")).toHaveText('12');
        await expect(tableHelper.getCell(thirdRow, "type")).toHaveText('dark');
        await expect(tableHelper.getCell(thirdRow, "mass")).toHaveText('15');

        await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
        await page.getByRole('button', { name: 'Clear all' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('mass').click();
        await page.getByRole('spinbutton', { name: 'mass' }).click();
        await page.getByRole('spinbutton', { name: 'mass' }).fill('12');
        await page.getByRole('button', { name: 'Apply (1)' }).click();
        
        await expect(tableHelper.getRows(page)).toHaveCount(3);
        await expect(tableHelper.getCell(firstRow, "type")).toContainText('interstellarMedium');
        await expect(tableHelper.getCell(firstRow, "mass")).toHaveText('12');
        await expect(tableHelper.getCell(secondRow, "type")).toHaveText('dark');
        await expect(tableHelper.getCell(secondRow, "mass")).toHaveText('12');
        await expect(tableHelper.getCell(thirdRow, "type")).toHaveText('dark');
        await expect(tableHelper.getCell(thirdRow, "mass")).toHaveText('12');

        await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
        await page.getByLabel('equal').click();
        await page.getByRole('option', { name: 'lessThan' }).click();
        await page.getByRole('button', { name: 'Apply (1)' }).click();
        
        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(tableHelper.getCell(firstRow, "type")).toContainText('intergalacticDust');
        await expect(tableHelper.getCell(firstRow, "mass")).toHaveText('5');

        await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
        await page.getByLabel('Operation').click();
        await page.getByRole('option', { name: 'greaterThan' }).click();
        await page.getByRole('button', { name: 'Apply (1)' }).click();

        await expect(tableHelper.getCell(firstRow, "type")).toContainText('dark');
        await expect(tableHelper.getCell(firstRow, "mass")).toHaveText('15');
        await expect(tableHelper.getCell(secondRow, "type")).toHaveText('intergalacticDust');
        await expect(tableHelper.getCell(secondRow, "mass")).toHaveText('22');
        await expect(tableHelper.getCell(thirdRow, "type")).toHaveText('dark');
        await expect(tableHelper.getCell(thirdRow, "mass")).toHaveText('22');

      await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
      await page.getByLabel('Operation').click();
      await page.getByRole('option', { name: 'lessOrEqual' }).click();
      await page.getByRole('button', { name: 'Apply (1)' }).click();
        
      await expect(tableHelper.getRows(page)).toHaveCount(4);
      await expect(tableHelper.getCell(firstRow, "type")).toContainText('intergalacticDust');
      await expect(tableHelper.getCell(firstRow, "mass")).toHaveText('5');
      await expect(tableHelper.getCell(secondRow, "type")).toHaveText('interstellarMedium');
      await expect(tableHelper.getCell(secondRow, "mass")).toHaveText('12');
      await expect(tableHelper.getCell(thirdRow, "type")).toHaveText('dark');
      await expect(tableHelper.getCell(thirdRow, "mass")).toHaveText('12');

      await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
      await page.getByLabel('Operation').click();
      await page.getByRole('option', { name: 'greaterOrEqual' }).click();
      await page.getByRole('button', { name: 'Apply (1)' }).click();
        
      await expect(tableHelper.getCell(firstRow, "type")).toContainText('intergalacticDust');
      await expect(tableHelper.getCell(firstRow, "mass")).toHaveText('12');
      await expect(tableHelper.getCell(secondRow, "type")).toHaveText('dark');
      await expect(tableHelper.getCell(secondRow, "mass")).toHaveText('12');
      await expect(tableHelper.getCell(thirdRow, "type")).toHaveText('dark');
      await expect(tableHelper.getCell(thirdRow, "mass")).toHaveText('12');
      await expect(tableHelper.getCell(fourthRow, "type")).toHaveText('dark');
      await expect(tableHelper.getCell(fourthRow, "mass")).toHaveText('15');
    });

    test('Add and clear works on matters', async ({ page }) => {
      await page.goto('http://localhost:5173/');
      await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
      const firstRow = tableHelper.getRow(page, 1);
      const secondRow = tableHelper.getRow(page, 2);
      const thirdRow = tableHelper.getRow(page, 3);
      const fourthRow = tableHelper.getRow(page, 4);
      const fifthRow = tableHelper.getRow(page, 5);

      await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
      await page.getByRole('button', { name: '󱪝 Create' }).click();
      await page.getByLabel('Name *').fill('AAA');
      await page.getByLabel('Constellation *').click();
      await page.getByLabel('Constellation *').fill('AAA');
      await page.getByRole('button', { name: '󰆓 Create' }).click();
      await page.getByRole('cell', { name: 'AAA' }).first().click();
      await page.getByRole('button', { name: 'Matter 󰁔' }).click();

      await expect(tableHelper.getRows(page)).toHaveCount(0);

      await page.getByRole('button', { name: '󱫄 Add' }).click();
      await page.getByRole('row', { name: 'Select row intergalacticDust 5' }).getByLabel('Select row').check();
      await page.getByRole('row', { name: 'Select row interstellarMedium' }).getByLabel('Select row').check();
      await page.locator('div:nth-child(3) > .MuiDataGrid-cellCheckbox > .MuiButtonBase-root > .PrivateSwitchBase-input').check();
      await page.getByRole('button', { name: '󱫄 Add' }).click();

      await expect(tableHelper.getRows(page)).toHaveCount(3);
      await expect(tableHelper.getCell(firstRow, "type")).toContainText('intergalacticDust');
      await expect(tableHelper.getCell(firstRow, "mass")).toHaveText('5');
      await expect(tableHelper.getCell(secondRow, "type")).toHaveText('interstellarMedium');
      await expect(tableHelper.getCell(secondRow, "mass")).toHaveText('12');
      await expect(tableHelper.getCell(thirdRow, "type")).toHaveText('dark');
      await expect(tableHelper.getCell(thirdRow, "mass")).toHaveText('12');

      await page.getByRole('button', { name: '󱫄 Add' }).click();
      await page.getByRole('row', { name: 'Select row intergalacticDust 22' }).getByLabel('Select row').check();
      await page.getByRole('row', { name: 'Select row dark 22' }).getByLabel('Select row').check();
      await page.getByRole('button', { name: '󱫄 Add' }).click();

      await expect(tableHelper.getRows(page)).toHaveCount(5);
      await expect(tableHelper.getCell(firstRow, "type")).toContainText('intergalacticDust');
      await expect(tableHelper.getCell(firstRow, "mass")).toHaveText('5');
      await expect(tableHelper.getCell(secondRow, "type")).toHaveText('interstellarMedium');
      await expect(tableHelper.getCell(secondRow, "mass")).toHaveText('12');
      await expect(tableHelper.getCell(thirdRow, "type")).toHaveText('dark');
      await expect(tableHelper.getCell(thirdRow, "mass")).toHaveText('12');
      await expect(tableHelper.getCell(fourthRow, "type")).toHaveText('intergalacticDust');
      await expect(tableHelper.getCell(fourthRow, "mass")).toHaveText('22');
      await expect(tableHelper.getCell(fifthRow, "type")).toHaveText('dark');
      await expect(tableHelper.getCell(fifthRow, "mass")).toHaveText('22');

      await page.getByRole('button', { name: '󰌸 Clear' }).click();

      await expect(tableHelper.getRows(page)).toHaveCount(0);

      await page.getByRole('button', { name: '󰁍 Back' }).click();
      await page.getByRole('button', { name: '󰗨 Delete' }).click();
      await page.getByRole('button', { name: 'Yes' }).click();
      // BUG
      await page.getByRole('button', { name: 'Yes' }).click();
    });
})



