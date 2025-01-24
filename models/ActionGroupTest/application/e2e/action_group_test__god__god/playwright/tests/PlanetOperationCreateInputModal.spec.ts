import { test, expect, Page } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX, assertRows, formatNumber } from './utils';

test.describe('Operation Create Input Modal (Transient Input)', async () => {
  const tableHelper : TableHelper = new TableHelper();
  const apiHelper : ApiHelper = new ApiHelper();

  const prepareTest = async (page: Page, galaxyName: string, starName: string, planetName: string): Promise<void> => {
    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);
    
    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByLabel('Name *').click();
    await page.getByLabel('Name *').fill(galaxyName);
    await page.getByRole('checkbox', { name: 'Real' }).check();
    await page.getByLabel('Constellation *').click();
    await page.getByLabel('Constellation *').fill('Aries');
    await page.getByLabel('OriginOfName').click();
    await page.getByLabel('OriginOfName').fill('Origin...');
    await page.getByRole('checkbox', { name: 'Naked Eye' }).check();
    await page.getByRole('textbox', { name: 'Magnitude' }).click();
    await page.getByRole('textbox', { name: 'Magnitude' }).fill('2.34');
    await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').click();
    await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').fill('11/05/2024 12:12:12');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByLabel('Astronomer'), /.*range$/);
    await page.getByRole('option', { name: 'Max Tegmark' }).click();
    page.waitForTimeout(200);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

    await openAddAndApplyFilters(page, apiHelper, [
         { attributeName: 'name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
    ]);

    await apiHelper.triggerAndWaitWithRegex(page, page.getByText(galaxyName), /.*~get$/);

    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByRole('textbox', { name: 'Name' }).click();
    await page.getByRole('textbox', { name: 'Name' }).fill(starName);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
          await page.waitForTimeout(200);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*~get$/);


    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
         [{ cellName: 'name', textOperation: 'Contain', value: starName }],
    ]);

    await page.getByText(starName).click();

    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByRole('textbox').fill(planetName);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
    
    await page.waitForTimeout(200);
    await expect(tableHelper.getRows(page.getByRole('dialog'))).toHaveCount(1);
    await assertRows(tableHelper, page, [
         [{ cellName: 'name', textOperation: 'Contain', value: planetName }],
    ]);
    
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Ok' }), /.*~validate$/);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

    await page.getByRole('gridcell', { name: starName }).click();

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: planetName }), /.*get$/);
    await page.waitForTimeout(200);

  };

  test('Default values coming from backend are filled in', async ({ page }) => {
    await apiHelper.gotoWithWait(page);

    await page.getByRole('button', { name: '󰇧 Planet' }).click();

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createCreature' }), /.*template$/);

    await expect(page.getByLabel('Id *')).not.toBeEmpty();
    await expect(page.getByRole('textbox', { name: 'Name' })).toHaveValue('Creature');
  });

  test('Missing required attributes trigger validation errors', async ({ page }) => {
    await apiHelper.gotoWithWait(page);

    await page.getByRole('button', { name: '󰇧 Planet' }).click();

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createCreature' }), /.*template$/);
    await page.getByLabel('Id *').click();
    await page.getByLabel('Id *').fill('');
    await page.getByRole('button', { name: '󰅂 Submit' }).click();

    await expect(page.getByLabel('Create a Creature')).toContainText('Missing required attribute.');
  });

  test('Sings table add, remove, bulk operations (add, remove) (Transient add, remove)', async ({ page }) => {

    const galaxyName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const creatureName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const starName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const planetName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const id = faker.number.int({min: 1000, max: 1000000})

    await prepareTest(page, galaxyName, starName, planetName)

    await page.getByRole('button', { name: '󰖕 Create Life' }).click();

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createCreature' }), /.*template$/);
    await page.getByLabel('Id *').click();
    await page.getByLabel('Id *').fill(id.toString());
    await page.getByRole('textbox', { name: 'Name' }).click();
    await page.getByRole('textbox', { name: 'Name' }).fill(creatureName);

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Sign', startOption: 'Like', option: 'Like', value: 'burning bush', type: 'text' },
    ]);
    
    await page.getByRole('row', { name: 'Select row burning bush 󰅙' }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await page.waitForTimeout(200);

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await expect(page.getByRole('grid')).toContainText('burning bush');
    await expect(page.getByRole('grid')).not.toContainText('burning bush 2');

    await page.getByRole('button', { name: '󰌸 Remove' }).click();

    apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);

    await page.getByRole('row', { name: 'Select row burning bush 󰅙' }).getByLabel('Select row').check();
    await page.getByRole('row', { name: 'Select row burning bush 2 󰅙' }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await page.waitForTimeout(200);

    await expect(tableHelper.getRows(page)).toHaveCount(2);
    await expect(page.getByRole('grid')).toContainText('burning bush');
    await expect(page.getByRole('grid')).toContainText('burning bush 2');

    await page.getByRole('row', { name: 'Select row burning bush 2 󰅙' }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󰌸 Remove selected' }).click();

    await page.waitForTimeout(200);
    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await expect(page.getByRole('grid')).toContainText('burning bush');
    await expect(page.getByRole('grid')).not.toContainText('burning bush 2');

    await page.getByRole('checkbox', { name: 'Select all rows' }).check();
    await page.getByRole('button', { name: '󰌸 Remove selected' }).click();

    await expect(tableHelper.getRows(page)).toHaveCount(0);
    await expect(page.getByRole('grid')).not.toContainText('burning bush');
    await expect(page.getByRole('grid')).not.toContainText('burning bush 2');

    apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
    await page.getByRole('row', { name: 'Select row burning bush 󰅙' }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await page.waitForTimeout(200);

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await expect(page.getByRole('grid')).toContainText('burning bush');
    await expect(page.getByRole('grid')).not.toContainText('burning bush 2');

    apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

    await page.getByRole('gridcell', { name: creatureName }).click();

    await expect(page.getByLabel('Name').first()).toHaveValue(creatureName);
    await expect(page.getByLabel('ID *')).toHaveValue(formatNumber(id));
    await expect(page.getByLabel('Rewarded')).toHaveValue('0');
    await expect(page.getByLabel('Punished')).toHaveValue('0');

  });

  test('After the create operation, the created item appeared', async ({ page }) => {
    const galaxyName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const creatureName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const starName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const planetName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const id = faker.number.int({min: 1000, max: 1000000})

    await prepareTest(page, galaxyName, starName, planetName);

    await page.getByRole('button', { name: '󰖕 Create Life' }).click();

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createCreature' }), /.*template$/);
    await page.getByLabel('Id *').click();
    await page.getByLabel('Id *').fill(id.toString());
    await page.getByRole('textbox', { name: 'Name' }).click();
    await page.getByRole('textbox', { name: 'Name' }).fill(creatureName);
    await page.getByRole('textbox', { name: 'Name' }).click();
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*~get$/);

    //Clear elements
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

    await openClearAndApplyFilters(page, apiHelper, 1);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'name', startOption: 'Like', option: 'Matches', value: galaxyName, type: 'text' },
    ]);

    await page.getByRole("row", { name : galaxyName}).getByRole('gridcell').first().click();
    await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
    await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

    await page.getByRole('button', { name: '󱗃 Creatures' }).click();

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'name', startOption: 'Like', option: 'Matches', value: creatureName, type: 'text' },
    ])

    await page.getByRole("row", { name : creatureName}).getByRole('gridcell').first().click();
    await page.getByRole('button', { name: '󰗨 Delete selected' }).first().click();
    await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
  });
});
