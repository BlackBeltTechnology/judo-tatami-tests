import { test, expect } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { TableHelper } from '../helpers/TableHelper';

test.describe('Operation Input Modal', async () => {
  const tableHelper : TableHelper = new TableHelper();
  const apiHelper : ApiHelper = new ApiHelper();


  test('Default values coming from backend are filled in', async ({ page }) => {
    await page.goto('');
    await page.getByRole('button', { name: '󰇧 Earth' }).click();
    await page.getByRole('button', { name: '󱗃 Create Creature' }).click();
    await expect(page.getByLabel('Id *')).not.toBeEmpty();
    await expect(page.getByRole('textbox', { name: 'Name' })).toHaveValue('Creature');
  });

  test('Missing required attributes trigger validation errors', async ({ page }) => {
    await page.goto('');
    await page.getByRole('button', { name: '󰇧 Earth' }).click();
    await page.getByRole('button', { name: '󱗃 Create Creature' }).click();
    await page.getByLabel('Id *').click();
    await page.getByLabel('Id *').fill('');
    await page.getByRole('button', { name: '󱗃 Submit' }).click();
    await expect(page.getByLabel('Create a Creature')).toContainText('Missing required attribute.');
  });

  test('After the create operation, the created item appeared', async ({ page }) => {
    await page.goto('');

    let galaxyName='T04_TestGalaxy';
    let creatureName='T03_Creature';

    try {
      await page.goto('');
      await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
      await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
      await page.getByRole('button', { name: 'Add new filter' }).click();
      await page.getByRole('menu').getByText('Name').click();
      await page.getByRole('textbox', { name: 'Name' }).click();
      await page.getByRole('textbox', { name: 'Name' }).fill(galaxyName);
      await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: 'Apply (1)' }));
      await page.getByLabel('Select all rows').check();
      await page.getByRole('button', { name: '󰗨 Delete' }).click();
      await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
      await expect(page.getByRole('paragraph')).toContainText('100%');
      await page.getByRole('button', { name: 'Close', exact: true }).click();
    }
    catch {
    }

    try {
          await page.goto('');
          await page.getByRole('button', { name: '󱗃 Creatures' }).click();
          await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
          await page.getByRole('button', { name: 'Add new filter' }).click();
          await page.getByRole('menu').getByText('Name').click();
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(creatureName);
          await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: 'Apply (1)' }));
          await page.getByLabel('Select all rows').check();
          await page.getByRole('button', { name: '󰗨 Delete' }).first().click();
          await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
          await expect(page.getByRole('paragraph')).toContainText('100%');
          await page.getByRole('button', { name: 'Close', exact: true }).click();
    }
    catch {   
    }

    await page.goto('');
    await page.getByRole('button', { name: '󰝵 Galaxies' }).click();

    await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
    await page.getByRole('button', { name: 'Clear all' }).click();
    await page.getByRole('button', { name: 'Apply (0)' }).click();

    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByLabel('Name *').fill(galaxyName);
    await page.getByLabel('Constellation *').click();
    await page.getByLabel('Constellation *').fill('Test');
    await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: '󰆓 Create' }));

    await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
    await page.getByRole('button', { name: 'Add new filter' }).click();
    await page.getByRole('menu').getByText('Name').click();
    await page.getByRole('textbox', { name: 'Name' }).click();
    await page.getByRole('textbox', { name: 'Name' }).fill(galaxyName);
    await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: 'Apply (1)' }));

    await page.getByRole('cell', { name: galaxyName }).click();
    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByRole('textbox', { name: 'Name' }).fill('Test');
    await page.getByRole('button', { name: '󰆓 Create' }).click();
    await page.getByRole('cell', { name: 'Test' }).click();
    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByRole('textbox').fill('Test');
    await page.getByRole('button', { name: '󰆓 Create' }).click();
    await page.getByRole('cell', { name: 'Test' }).click();
    await page.getByRole('button', { name: '󰖕 Create Life' }).click();
    await page.getByRole('button', { name: '󱗃 Create Creature' }).click();
    await page.getByRole('textbox', { name: 'Name' }).click();
    await page.getByLabel('Id *').click();
    await page.getByLabel('Id *').fill('500');
    await page.getByRole('textbox', { name: 'Name' }).click();
    await page.getByRole('textbox', { name: 'Name' }).fill(creatureName);
    await page.getByRole('textbox', { name: 'Name' }).click();
    await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: '󱗃 Submit' }));

    //Clear elements
    await page.goto('');
    await page.getByRole('button', { name: '󰝵 Galaxies' }).click();

    await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
    await page.getByRole('button', { name: 'Clear all' }).click();
    await page.getByRole('button', { name: 'Apply (0)' }).click();

    await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
    await page.getByRole('button', { name: 'Add new filter' }).click();
    await page.getByRole('menu').getByText('Name').click();
    await page.getByRole('textbox', { name: 'Name' }).click();
    await page.getByRole('textbox', { name: 'Name' }).fill(galaxyName);
    await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: 'Apply (1)' }));

    await page.getByLabel('Select all rows').check();
    await page.getByRole('button', { name: '󰗨 Delete' }).click();
    await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
    await expect(page.getByRole('paragraph')).toContainText('100%');
    await page.getByRole('button', { name: 'Close', exact: true }).click();

    await page.goto('');
    await page.getByRole('button', { name: '󱗃 Creatures' }).click();

    await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
    await page.getByRole('button', { name: 'Clear all' }).click();
    await page.getByRole('button', { name: 'Apply (0)' }).click();

    await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
    await page.getByRole('button', { name: 'Add new filter' }).click();
    await page.getByRole('menu').getByText('Name').click();
    await page.getByRole('textbox', { name: 'Name' }).click();
    await page.getByRole('textbox', { name: 'Name' }).fill(creatureName);
    await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: 'Apply (1)' }));

    await page.getByLabel('Select all rows').check();
    await page.getByRole('button', { name: '󰗨 Delete' }).first().click();
    await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
    await expect(page.getByRole('paragraph')).toContainText('100%');
    await page.getByRole('button', { name: 'Close', exact: true }).click();

  });


});
