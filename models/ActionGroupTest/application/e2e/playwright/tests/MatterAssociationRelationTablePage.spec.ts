import { test, expect, type Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';

test.describe('Test List Association Relation Table Page', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    test('Open matters view and loads data', async ({ page }) => {
      await page.goto('');
      await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
      await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
      await page.getByRole('button', { name: 'Add new filter' }).click();
      await page.getByRole('menu').getByText('Name').click();
      await page.getByRole('textbox', { name: 'Name' }).click();
      await page.getByRole('textbox', { name: 'Name' }).fill('Milky');
      await page.getByRole('textbox', { name: 'Name' }).press('Enter');
      await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: 'Apply (1)' }));


      await page.getByText('Milky Way').click();
      await page.getByRole('button', { name: 'Matter 󰁔' }).click();

      await expect(tableHelper.getRows(page)).toHaveCount(3);
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toContainText('intergalacticDust');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('85');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "type")).toHaveText('interstellarMedium');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "mass")).toHaveText('123');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "type")).toHaveText('dark');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "mass")).toHaveText('5,678');
    });

    test.skip('Test sort matters', async ({ page }) => {
      await page.goto('');
      await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
      await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
      await page.getByRole('button', { name: 'Add new filter' }).click();
      await page.getByRole('menu').getByText('Name').click();
      await page.getByRole('textbox', { name: 'Name' }).click();
      await page.getByRole('textbox', { name: 'Name' }).fill('Milky');
      await page.getByRole('textbox', { name: 'Name' }).press('Enter');
      await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: 'Apply (1)' }));
      await page.getByText('Milky Way').click();
      await page.getByRole('button', { name: 'Matter 󰁔' }).click();
      await page.getByRole('columnheader', { name: 'mass' }).click();

      await expect(tableHelper.getRows(page)).toHaveCount(3);
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toContainText('intergalacticDust');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('85');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "type")).toHaveText('interstellarMedium');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "mass")).toHaveText('123');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "type")).toHaveText('dark');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "mass")).toHaveText('5,678');

      await page.getByRole('columnheader', { name: 'mass' }).click();

      await expect(tableHelper.getRows(page)).toHaveCount(3);
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toHaveText('dark');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('5,678');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "type")).toHaveText('interstellarMedium');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "mass")).toHaveText('123');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "type")).toContainText('intergalacticDust');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "mass")).toHaveText('85');
        
    });

    test('Filter matters', async ({ page }) => {
      await page.goto('');
      await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
      await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
      await page.getByRole('button', { name: 'Add new filter' }).click();
      await page.getByRole('menu').getByText('Name').click();
      await page.getByRole('textbox', { name: 'Name' }).click();
      await page.getByRole('textbox', { name: 'Name' }).fill('Milky');
      await page.getByRole('textbox', { name: 'Name' }).press('Enter');
      await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: 'Apply (1)' }));
      await page.getByText('Milky Way').click();
      await page.getByRole('button', { name: 'Matter 󰁔' }).click();

      await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
      await page.getByRole('button', { name: 'Add new filter' }).click();
      await page.getByRole('menu').getByText('type').click(); 
      await page.getByLabel('​', { exact: true }).click();
      await page.getByRole('option', { name: 'dark' }).click();
      await page.getByRole('button', { name: 'Apply (1)' }).click();


      await expect(tableHelper.getRows(page)).toHaveCount(1);
      
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toHaveText('dark');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('5,678');

      await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
      await page.getByLabel('dark').click();
      await page.getByRole('option', { name: 'interstellarMedium' }).click();
      await page.getByRole('button', { name: 'Apply (1)' }).click();

      await expect(tableHelper.getRows(page)).toHaveCount(1);
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toHaveText('interstellarMedium');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('123');


      await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
      await page.getByLabel('interstellarMedium').click();
      await page.getByRole('option', { name: 'intergalacticDust' }).click();
      await page.getByRole('button', { name: 'Apply (1)' }).click();

      await expect(tableHelper.getRows(page)).toHaveCount(1);
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toContainText('intergalacticDust');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('85');

      await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
      await page.getByRole('button', { name: 'Clear all' }).click();
      await page.getByRole('button', { name: 'Add new filter' }).click();
      await page.getByRole('menu').getByText('type').click();
      await page.getByLabel('equals').click();
      await page.getByRole('option', { name: 'notEquals' }).click();
      await page.getByLabel('​', { exact: true }).click();
      await page.getByRole('option', { name: 'dark' }).click();
      await page.getByRole('button', { name: 'Apply (1)' }).click();

      await expect(tableHelper.getRows(page)).toHaveCount(2);
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toContainText('intergalacticDust');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('85');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "type")).toHaveText('interstellarMedium');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "mass")).toHaveText('123');

      await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
      await page.getByText('Clear all').click();
      await page.getByRole('button', { name: 'Add new filter' }).click();
      await page.getByRole('menu').getByText('mass').click();
      await page.getByRole('spinbutton', { name: 'mass' }).click();
      await page.getByRole('spinbutton', { name: 'mass' }).fill('123');
      await page.getByRole('button', { name: 'Apply (1)' }).click();

      await expect(tableHelper.getRows(page)).toHaveCount(1);
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toHaveText('interstellarMedium');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('123');


      await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
      await page.getByLabel('equal').click();
      await page.getByRole('option', { name: 'notEqual' }).click();
      await page.getByRole('button', { name: 'Apply (1)' }).click();


      await expect(tableHelper.getRows(page)).toHaveCount(2);
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toContainText('intergalacticDust');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('85');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "type")).toHaveText('dark');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "mass")).toHaveText('5,678');

      await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
      await page.getByLabel('Operation').click();
      await page.getByRole('option', { name: 'lessThan' }).click();
      await page.getByRole('button', { name: 'Apply (1)' }).click();

      await expect(tableHelper.getRows(page)).toHaveCount(1);
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toContainText('intergalacticDust');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('85');

      await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
      await page.getByLabel('Operation').click();
      await page.getByRole('option', { name: 'greaterThan' }).click();
      await page.getByRole('button', { name: 'Apply (1)' }).click();

      await expect(tableHelper.getRows(page)).toHaveCount(1);
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toHaveText('dark');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('5,678');

      await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
      await page.getByLabel('Operation').click();
      await page.getByRole('option', { name: 'lessOrEqual' }).click();
      await page.getByRole('button', { name: 'Apply (1)' }).click();

      await expect(tableHelper.getRows(page)).toHaveCount(2);
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toContainText('intergalacticDust');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('85');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "type")).toHaveText('interstellarMedium');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "mass")).toHaveText('123');

      await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
      await page.getByLabel('Operation').click();
      await page.getByRole('option', { name: 'greaterOrEqual' }).click();
      await page.getByRole('button', { name: 'Apply (1)' }).click();
    
      await expect(tableHelper.getRows(page)).toHaveCount(2);
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toHaveText('interstellarMedium');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('123');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "type")).toHaveText('dark');
      await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "mass")).toHaveText('5,678');

      });

      test('Add and clear works on matters', async ({ page }) => {

        try {
          await page.goto('');
          await page.getByRole('button', { name: '󰻉 Matter' }).click();
          await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
          await page.getByRole('button', { name: 'Add new filter' }).click();
          await page.getByRole('menu').getByText('mass').click();
          await page.getByRole('spinbutton', { name: 'mass' }).click();
          await page.getByLabel('equal').click();
          await page.getByRole('option', { name: 'greaterOrEqual' }).click();
          await page.getByRole('spinbutton', { name: 'mass' }).click();
          await page.getByRole('spinbutton', { name: 'mass' }).fill('530');
          await page.getByRole('button', { name: 'Add new filter' }).click();
          await page.getByRole('menu').getByText('mass').click();
          await page.getByLabel('equal', { exact: true }).click();
          await page.getByRole('option', { name: 'lessOrEqual' }).click();
          await page.getByLabel('mass').nth(2).click();
          await page.getByLabel('mass').nth(2).fill('532');
          await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: 'Apply (2)' }));
  
          await page.getByLabel('Select all rows').check();
          await page.getByRole('button', { name: '󰗨 Delete' }).first().click();
          await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
          await expect(page.getByRole('paragraph')).toContainText('100%');
          await page.getByRole('button', { name: 'Close', exact: true }).click();
        } catch {

        }

        await page.goto('');
        await page.getByRole('button', { name: '󰻉 Matter' }).click();
        
        await page.getByRole('button', { name: '󰈲 Set Filters (2)' }).click();
        await page.getByRole('button', { name: 'Clear all' }).click();
        await page.getByRole('button', { name: 'Apply (0)' }).click();

        await page.goto('');
        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        await page.getByRole('cell', { name: 'Apus Euthenia' }).click();
        await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
        await page.getByText('Create Dark Matter').click();
        await page.getByLabel('Mass').fill('530');
        await page.getByLabel('ShortNote').click();
        await page.getByLabel('ShortNote').fill('T01_Dark');
        await page.getByRole('button', { name: '󰅂 Submit' }).click();
        await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
        await page.getByText('Create Intergalactic Dust').click();
        await page.getByLabel('Mass').fill('531');
        await page.getByLabel('ShortNote').click();
        await page.getByLabel('ShortNote').fill('T01_InterG');
        await page.getByRole('button', { name: '󰅂 Submit' }).click();
        await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
        await page.getByText('Create Interstellar Medium').click();
        await page.getByLabel('Mass').fill('532');
        await page.getByLabel('ShortNote').click();
        await page.getByLabel('ShortNote').fill('T01_InterS');
        await page.getByRole('button', { name: '󰅂 Submit' }).click();

        await page.getByRole('button', { name: 'Matter 󰁔' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(3);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toContainText('dark');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('530');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "type")).toHaveText('intergalacticDust');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "mass")).toHaveText('531');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "type")).toHaveText('interstellarMedium');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "mass")).toHaveText('532');


        await page.getByRole('row', { name: 'Select row dark' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󰌸 Remove' }).first().click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
        await expect(page.getByRole('paragraph')).toContainText('100%');
        await page.getByRole('button', { name: 'Close', exact: true }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(2);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toHaveText('intergalacticDust');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('531');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "type")).toHaveText('interstellarMedium');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "mass")).toHaveText('532');

        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.getByRole('row', { name: 'Select row dark 530' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(3);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toContainText('dark');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('530');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "type")).toHaveText('intergalacticDust');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "mass")).toHaveText('531');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "type")).toHaveText('interstellarMedium');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "mass")).toHaveText('532');

        await page.getByRole('row', { name: 'Select row intergalacticDust' }).getByLabel('Select row').check();
        await page.getByRole('row', { name: 'Select row interstellarMedium' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󰌸 Remove' }).first().click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
            await expect(page.getByRole('paragraph')).toContainText('100%');
        await page.getByRole('button', { name: 'Close', exact: true }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toContainText('dark');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('530');

        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.getByRole('row', { name: 'Select row intergalacticDust 531' }).getByLabel('Select row').check();
        await page.getByRole('row', { name: 'Select row interstellarMedium 532' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();


        await expect(tableHelper.getRows(page)).toHaveCount(3);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toContainText('dark');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('530');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "type")).toHaveText('intergalacticDust');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "mass")).toHaveText('531');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "type")).toHaveText('interstellarMedium');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "mass")).toHaveText('532');


        await page.getByRole('button', { name: '󰌸 Clear' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);

        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.getByRole('row', { name: 'Select row dark 530' }).getByLabel('Select row').check();
        await page.getByRole('row', { name: 'Select row intergalacticDust 531' }).getByLabel('Select row').check();
        await page.getByRole('row', { name: 'Select row interstellarMedium 532' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(3);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toContainText('dark');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('530');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "type")).toHaveText('intergalacticDust');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 2), "mass")).toHaveText('531');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "type")).toHaveText('interstellarMedium');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 3), "mass")).toHaveText('532');

        await page.getByRole('button', { name: '󰻉 Matter' }).click();
        await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('mass').click();
        await page.getByRole('spinbutton', { name: 'mass' }).click();
        await page.getByLabel('equal').click();
        await page.getByRole('option', { name: 'greaterOrEqual' }).click();
        await page.getByRole('spinbutton', { name: 'mass' }).click();
        await page.getByRole('spinbutton', { name: 'mass' }).fill('530');
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('mass').click();
        await page.getByLabel('equal', { exact: true }).click();
        await page.getByRole('option', { name: 'lessOrEqual' }).click();
        await page.getByLabel('mass').nth(2).click();
        await page.getByLabel('mass').nth(2).fill('532');
        await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: 'Apply (2)' }));

        await page.getByLabel('Select all rows').check();
        await page.getByRole('button', { name: '󰗨 Delete' }).first().click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
            await expect(page.getByRole('paragraph')).toContainText('100%');
        await page.getByRole('button', { name: 'Close', exact: true }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);

      });
    
})


