import { test, expect } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from './utils';

test.describe('Operation Input Modal', async () => {
  const tableHelper : TableHelper = new TableHelper();
  const apiHelper : ApiHelper = new ApiHelper();


  test('Default values coming from backend are filled in', async ({ page }) => {
    await page.goto('');

    await page.getByRole('button', { name: '󰇧 Planet' }).click();

    await page.getByRole('button', { name: '󱗃 Create Creature' }).click();

    await expect(page.getByLabel('Id *')).not.toBeEmpty();
    await expect(page.getByRole('textbox', { name: 'Name' })).toHaveValue('Creature');
  });

  test('Missing required attributes trigger validation errors', async ({ page }) => {
    await page.goto('');

    await page.getByRole('button', { name: '󰇧 Planet' }).click();

    await page.getByRole('button', { name: '󱗃 Create Creature' }).click();
    await page.getByLabel('Id *').click();
    await page.getByLabel('Id *').fill('');
    await page.getByRole('button', { name: '󱗃 Submit' }).click();

    await expect(page.getByLabel('Create a Creature')).toContainText('Missing required attribute.');
  });

  test('After the create operation, the created item appeared', async ({ page }) => {
    await page.goto('');

    const galaxyName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const creatureName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const constellationName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const starName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const planetName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const id = faker.number.int({ min: 10, max: 5000 });

    await page.goto('');
    await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByLabel('Name *').fill(galaxyName);
    await page.getByLabel('Constellation *').click();
    await page.getByLabel('Constellation *').fill(constellationName);
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Create' }));

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'name', startOption: 'like', option: 'like', value: galaxyName, type: 'text' },
    ]);

    await page.getByRole('gridcell', { name: galaxyName }).click();

    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByRole('textbox', { name: 'Name' }).fill(starName);
    await page.getByRole('button', { name: '󰆓 Create' }).click();

    await page.getByRole('gridcell', { name: starName }).click();

    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByRole('textbox').fill(planetName);
    await page.getByRole('button', { name: '󰆓 Create' }).click();

    await page.getByRole('gridcell', { name: planetName }).click();

    await page.getByRole('button', { name: '󰖕 Create Life' }).click();

    await page.getByRole('button', { name: '󱗃 Create Creature' }).click();
    await page.getByLabel('Id *').click();
    await page.getByLabel('Id *').fill(id.toString());
    await page.getByRole('textbox', { name: 'Name' }).click();
    await page.getByRole('textbox', { name: 'Name' }).fill(creatureName);
    await page.getByRole('textbox', { name: 'Name' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󱗃 Submit' }));

    //Clear elements
    await page.goto('');
    await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

    await openClearAndApplyFilters(page, apiHelper, 1);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'name', startOption: 'like', option: 'matches', value: galaxyName, type: 'text' },
    ]);

    await page.getByLabel('Select all rows').check();
    await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
    await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

    await page.goto('');
    await page.getByRole('button', { name: '󱗃 Creatures' }).click();

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'name', startOption: 'like', option: 'matches', value: creatureName, type: 'text' },
    ]);

    await page.getByLabel('Select all rows').check();
    await page.getByRole('button', { name: '󰗨 Delete selected' }).first().click();
    await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
  });
});
