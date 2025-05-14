import { test, expect, Page } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { assertRows, formatNumber, openAddAndApplyFilters, TEST_DATA_PREFIX } from './utils';

test.describe('Test List Association Relation Table Page', () => {
  const tableHelper: TableHelper = new TableHelper();
  const apiHelper : ApiHelper = new ApiHelper();

  const GALAXY_NAME_0 = TEST_DATA_PREFIX + faker.string.alpha(10);
  const GALAXY_MAGNITUDE_0 = faker.number.int({ min: 10, max: 500 });
  const MASS_0 = faker.number.int({min: 1000, max: 1000000})
  const MASS_1 = MASS_0 + 1;
  const MASS_2 = MASS_1 + 1;

    const prepareTest = async (page: Page, galaxyName: string): Promise<void> => {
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
      await page.getByRole('option', { name: 'Jocelyn Bell Burnell' }).click();
      page.waitForTimeout(200);
      await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);
  };

  const createGalaxyWithMatters = async (page: Page, galaxyName: string): Promise<void> => {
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
    await page.getByRole('option', { name: 'Jocelyn Bell Burnell' }).click();
    page.waitForTimeout(200);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
    ]);

    await apiHelper.triggerAndWaitWithRegex(page, page.getByText(galaxyName), /.*~get$/);

    await page.getByRole('button', { name: '󰗣 Matter', exact: true }).click();

    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByLabel('Type *').click();
    await page.getByRole('option', { name: 'dark' }).click();
    await page.getByLabel('Mass').click();
    await page.getByLabel('Mass').fill('5678');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByLabel('Type *').click();
    await page.getByRole('option', { name: 'interstellarMedium' }).click();
    await page.getByLabel('Mass').click();
    await page.getByLabel('Mass').fill('123');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByLabel('Type *').click();
    await page.getByRole('option', { name: 'intergalacticDust' }).click();
    await page.getByLabel('Mass').click();
    await page.getByLabel('Mass').fill('85');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

    await page.waitForTimeout(200);

};


  test('Open matters view and loads data', async ({ page }) => {
    const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
    await createGalaxyWithMatters(page, galaxyName);

    await expect(tableHelper.getRows(page)).toHaveCount(3);

    await apiHelper.triggerAndWait(page, page.locator('.MuiDataGrid-columnHeaderTitle', { hasText: 'type' }));
  
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);
  });

  test('Test sort matters', async ({ page }) => {
    const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
    await createGalaxyWithMatters(page, galaxyName);

    // Sort by mass ascending
    await apiHelper.triggerAndWait(page, page.getByRole('columnheader', { name: 'mass' }));

    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
    ]);

    // Sort by mass descending
    await apiHelper.triggerAndWait(page, page.getByRole('columnheader', { name: 'mass' }));

    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);
  });

  test('Filter matters', async ({ page }) => {
    const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
    await createGalaxyWithMatters(page, galaxyName);

    // Filter type dark
    await page.getByRole('button', { name: '󰈲 Filter' }).click();
    await page.getByRole('button', { name: 'Add new filter' }).click();
    await page.getByRole('menu').getByText('type').click();
    await page.getByLabel('​', { exact: true }).click();
    await page.getByRole('option', { name: 'dark' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await apiHelper.triggerAndWait(page, page.locator('.MuiDataGrid-columnHeaderTitle', { hasText: 'type' }));

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
    ]);

    // Filter type interstellarMedium
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('dark', {exact: true}).click();
    await page.getByRole('option', { name: 'interstellarMedium' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toHaveText('interstellarMedium');
    await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toHaveText('123');

    // Filter type intergalacticDust
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('interstellarMedium').click();
    await page.getByRole('option', { name: 'intergalacticDust' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);

    // Filter type not dark
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByRole('button', { name: 'Clear all' }).click();
    await page.getByRole('button', { name: 'Add new filter' }).click();
    await page.getByRole('menu').getByText('type').click();
    await page.getByLabel('Equals').click();
    await page.getByRole('option', { name: 'Not equals' }).click();
    await page.getByLabel('​', { exact: true }).click();
    await page.getByRole('option', { name: 'dark' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(2);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);

    // Filter mass
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByText('Clear all').click();
    await page.getByRole('button', { name: 'Add new filter' }).click();
    await page.getByRole('menu').getByText('mass').click();
    await page.getByRole('spinbutton', { name: 'mass' }).click();
    await page.getByRole('spinbutton', { name: 'mass' }).fill('123');
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
    ]);

    // Filter mass not equal
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('Equal').click();
    await page.getByRole('option', { name: 'Not equal' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(2);

    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);

    // Filter mass Less than
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('Operation').click();
    await page.getByRole('option', { name: 'Less than' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);

    // Filter mass Greater than
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('Operation').click();
    await page.getByRole('option', { name: 'Greater than' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
    ]);

    // Filter mass Less or equal
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('Operation').click();
    await page.getByRole('option', { name: 'Less or equal' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(2);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: '85' }],
    ]);

    // Filter mass Greater or equal
    await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
    await page.getByLabel('Operation').click();
    await page.getByRole('option', { name: 'Greater or equal' }).click();
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

    await expect(tableHelper.getRows(page)).toHaveCount(2);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Have', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: '5,678' }],
      [{ cellName: 'type', textOperation: 'Have', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: '123' }],
    ]);
  });

  test('Add and clear works on matters', async ({ page }) => {
    await apiHelper.gotoWithWait(page);

    // Create test galaxy
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

    await page.getByRole('button', { name: '󱪝 Create' }).click();
    await page.getByLabel('Name *').click();
    await page.getByLabel('Name *').fill(GALAXY_NAME_0);
    await page.getByLabel('Constellation *').click();
    await page.getByLabel('Constellation *').fill(GALAXY_NAME_0 + '-Cons');
    await page.getByRole('textbox', { name: 'Magnitude' }).click();
    await page.getByRole('textbox', { name: 'Magnitude' }).fill(GALAXY_MAGNITUDE_0.toString());
    await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Create' }));

    // Navigate to Galaxy
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Like', value: GALAXY_NAME_0, type: 'text' },
    ]);

    await page.getByRole('gridcell', { name: GALAXY_NAME_0, exact: true }).click();

    // Create 3 different types of matter
    await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
    await page.getByText('Create Dark Matter').click();
    await page.getByLabel('Mass').click();
    await page.getByLabel('Mass').fill(MASS_0.toString());
              await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

    await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
    await page.getByText('Create Intergalactic Dust').click();
    await page.getByLabel('Mass').click();
    await page.getByLabel('Mass').fill(MASS_1.toString());
              await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

    await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
    await page.getByText('Create Interstellar Medium').click();
    await page.getByLabel('Mass').click();
    await page.getByLabel('Mass').fill(MASS_2.toString());
              await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

    // Navigate to matters table page
    await page.getByRole('button', { name: '󰗣 Matter', exact: true }).click();

    await apiHelper.triggerAndWait(page, page.locator('.MuiDataGrid-columnHeaderTitle', { hasText: 'type' }));

    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Contain', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_0) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_2) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_1) }],
    ]);

    // Remove "dark" row
    await page.getByRole('row', { name: 'Select row dark' }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󰌸 Remove' }).first().click();
    await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

    await expect(tableHelper.getRows(page)).toHaveCount(2);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Contain', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_2) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_1) }],
    ]);

    // Re-add "dark" matter
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'mass', startOption: 'Equal', option: 'Equal', value: MASS_0.toString(), type: 'numeric' },
    ]);
    await page.getByRole('row', { name: `Select row dark ${formatNumber(MASS_0)}` }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await page.waitForTimeout(200);

    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Contain', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_0) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_2) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_1) }],
    ]);

    // Remove intergalacticDust and interstellarMedium
    await page.getByRole('row', { name: 'Select row intergalacticDust' }).getByLabel('Select row').check();
    await page.getByRole('row', { name: 'Select row interstellarMedium' }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󰌸 Remove' }).first().click();
    await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Contain', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_0) }],
    ]);

    // Re-add intergalacticDust and interstellarMedium
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'mass', startOption: 'Equal', option: 'Equal', value: MASS_1.toString(), type: 'numeric' },
    ]);
    await page.getByRole('row', { name: `Select row intergalacticDust ${formatNumber(MASS_1)}` }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󱫄 Add' }).click();

    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'mass', startOption: 'Equal', option: 'Equal', value: MASS_2.toString(), type: 'numeric' },
    ]);
    await page.getByRole('row', { name: `Select row interstellarMedium ${formatNumber(MASS_2)}` }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await page.waitForTimeout(200);

    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Contain', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_0) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_2) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_1) }],
    ]);

    // Clear table
    await page.getByRole('button', { name: '󰌸 Clear' }).click();

    await expect(tableHelper.getRows(page)).toHaveCount(0);

    // Re-add all by selecting via range
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'mass', startOption: 'Equal', option: 'Greater or equal', value: MASS_0.toString(), type: 'numeric' },
      { attributeName: 'mass', startOption: 'Equal', option: 'Less or equal', value: MASS_2.toString(), type: 'numeric', valueNth: 1 },
    ]);
    await page.getByRole('row', { name: `Select row dark ${formatNumber(MASS_0)}` }).getByLabel('Select row').check();
    await page.getByRole('row', { name: `Select row intergalacticDust ${formatNumber(MASS_1)}` }).getByLabel('Select row').check();
    await page.getByRole('row', { name: `Select row interstellarMedium ${formatNumber(MASS_2)}` }).getByLabel('Select row').check();
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await page.waitForTimeout(200);
    
    await expect(tableHelper.getRows(page)).toHaveCount(3);
    await assertRows(tableHelper, page, [
      [{ cellName: 'type', textOperation: 'Contain', value: 'dark' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_0) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'interstellarMedium' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_2) }],
      [{ cellName: 'type', textOperation: 'Contain', value: 'intergalacticDust' }, { cellName: 'mass', textOperation: 'Have', value: formatNumber(MASS_1) }],
    ]);

    // Delete rows
    await page.getByLabel('Select all rows').check();
    await page.getByRole('button', { name: '󰗨 Delete selected' }).first().click();
    await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

    await expect(tableHelper.getRows(page)).toHaveCount(0);
  });

  test('Paging and count rows on matters (Association Association Table)', async ({ page }) => {
    const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);

    await prepareTest(page, galaxyName);

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

    await openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
    ]);
    await expect(tableHelper.getRows(page)).toHaveCount(1);

    await page.getByRole('gridcell', { name: galaxyName }).click();

  await page.getByRole('button', { name: '󰗣 Matter', exact: true }).click();

    for (let i = 0; i < 26; i++) {
      const num = faker.number.int({min: 1000, max:1000000});

      await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
      await page.getByLabel('Type *').click();
      await page.getByRole('option', { name: 'dark' }).click();
      await page.getByLabel('Mass', { exact: true }).click();
      await page.getByLabel('Mass', { exact: true }).fill(num.toString());
      await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);
    }

    await page.getByLabel('10').click();
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('option', { name: '5', exact: true }), /.*list$/);
    await expect(page.getByRole('main')).toContainText('1–5 / 26');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByLabel('Go to next page'), /.*list$/);
    await expect(page.getByRole('main')).toContainText('6–10 / 26');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByLabel('Go to next page'), /.*list$/);
    await expect(page.getByRole('main')).toContainText('11–15 / 26');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByLabel('Go to next page'), /.*list$/);
    await expect(page.getByRole('main')).toContainText('16–20 / 26');
    await page.getByLabel('5').click();
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('option', { name: '10', exact: true }), /.*list$/);
    await expect(page.getByRole('main')).toContainText('1–10 / 26');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByLabel('Go to next page'), /.*list$/);
    await expect(page.getByRole('main')).toContainText('11–20 / 26');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByLabel('Go to next page'), /.*list$/);
    await expect(page.getByRole('main')).toContainText('21–26 / 26');
    await expect(page.getByLabel('Go to next page')).toBeDisabled();
    await page.getByLabel('10').click();
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('option', { name: '25', exact: true }), /.*list$/);
    await expect(page.getByRole('main')).toContainText('1–25 / 26');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByLabel('Go to next page'), /.*list$/);
    await expect(page.getByRole('main')).toContainText('26–26 / 26');
    await expect(page.getByLabel('Go to next page')).toBeDisabled();
    await page.getByLabel('25').click();
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('option', { name: '50', exact: true }), /.*list$/);
    await expect(page.getByRole('main')).toContainText('1–26 / 26');
    await expect(page.getByLabel('Go to next page')).toBeDisabled();
    
    await page.getByLabel('Select all rows').check();
    await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
    await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

  });

  test('Enum autocomplection test (Matters on Form and View page)', async ({ page }) => {
    const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
    const number1 = faker.number.int({min: 1000, max:1000000});

    await prepareTest(page, galaxyName);

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

    await openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
    ]);
    await expect(tableHelper.getRows(page)).toHaveCount(1);

    await page.getByRole('gridcell', { name: galaxyName }).click();

    await page.getByRole('button', { name: '󰗣 Matter', exact: true }).click();

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
    await page.getByLabel('Type *').click();
    
    await expect(page.getByRole('option')).toHaveCount(3);

    await page.getByRole('dialog').getByLabel('Type *').fill('dar');
    await expect(page.getByRole('option')).toHaveCount(1);
    await expect(page.getByRole('option')).toContainText("dark");

    await page.getByRole('dialog').getByLabel('Type *').fill('interstell');
    await expect(page.getByRole('option')).toHaveCount(1);
    await expect(page.getByRole('option')).toContainText("interstellarMedium");

    await page.getByRole('dialog').getByLabel('Type *').fill('intergal');
    await expect(page.getByRole('option')).toHaveCount(1);
    await expect(page.getByRole('option')).toContainText("intergalacticDust");

    await page.getByRole('dialog').getByLabel('Type *').fill('dar');

    await page.getByRole('option', { name: 'dark' }).click();
    await page.getByLabel('Mass', { exact: true }).click();
    await page.getByLabel('Mass', { exact: true }).fill(number1.toString());
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

    await apiHelper.triggerAndWait(page, page.getByRole('gridcell', { name: 'dark' }));
    
    await page.getByLabel('Type *').click();
    
    await expect(page.getByRole('option')).toHaveCount(3);

    await page.getByLabel('Type *', {exact:true}).first().fill('dar');
    await expect(page.getByRole('option')).toHaveCount(1);
    await expect(page.getByRole('option')).toContainText("dark");

    await page.getByLabel('Type *').first().fill('interstell');
    await expect(page.getByRole('option')).toHaveCount(1);
    await expect(page.getByRole('option')).toContainText("interstellarMedium");

    await page.getByLabel('Type *').first().fill('intergal');
    await expect(page.getByRole('option')).toHaveCount(1);
    await expect(page.getByRole('option')).toContainText("intergalacticDust");

    await page.getByRole('option', { name: 'intergalacticDust' }).click();

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

    await expect(page.getByLabel('Type *')).toHaveValue("intergalacticDust");

    await page.getByLabel('Open', { exact: true }).click();
    await expect(page.getByRole('option')).toHaveCount(3);

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰁍 Back' }), /.*list$/);

    await page.getByLabel('Select all rows').check();
    await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
    await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

  });

});
