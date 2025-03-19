import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import { assertRows, formatNumber, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from './utils';

test.describe('Test the main functions on ActionGroupTest', () => {
     const tableHelper : TableHelper = new TableHelper();
     const apiHelper : ApiHelper = new ApiHelper();

     const prepareTest = async (page: Page, galaxyName: string): Promise<void> => {
          await apiHelper.gotoWithWait(page);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);
          
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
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
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);
     };

     test('Filter the created TestGalaxy (Access Table page : Filter)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);

          await prepareTest(page, galaxyName);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
          ]);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await assertRows(tableHelper, page, [
               [{ cellName: 'name', textOperation: 'Have', value: galaxyName }],
          ]);

          await openClearAndApplyFilters(page, apiHelper, 1);
     });

     test('Check the created TestGalaxy attributes and relations (Access View page)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);

          await prepareTest(page, galaxyName);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
          ]);

          await page.getByRole('gridcell', { name: galaxyName }).click();

          await expect(page.getByLabel('Constellation *')).toHaveValue('Aries');
          await expect(page.getByLabel('Magnitude')).toHaveValue('2.34');
          await expect(page.getByLabel('Naked Eye')).toBeChecked();
          await expect(page.getByLabel('Real')).toBeChecked();
          await expect(page.getByLabel('Origin Of Name')).toHaveValue('Origin...');
          await expect(page.getByPlaceholder('MM/DD/YYYY hh:mm:ss')).toHaveValue('11/05/2024 12:12:12');

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);
          await openClearAndApplyFilters(page, apiHelper, 1);
     });

     test('Modify the created TestGalaxy (Access View page : Update)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          
          await prepareTest(page, galaxyName);

          await apiHelper.gotoWithWait(page);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
          ]);

          await page.getByRole('gridcell', { name: galaxyName }).click();

          await page.getByLabel('Name *').click();
          await page.getByLabel('Name *').fill(galaxyName + '1');
          await page.getByLabel('Constellation *').click();
          await page.getByLabel('Constellation *').fill('Aries1');
          await page.getByLabel('Magnitude').click();
          await page.getByLabel('Magnitude').fill('');
          await page.getByLabel('Real').uncheck();
          await page.getByLabel('Naked Eye').uncheck();
          await page.getByLabel('Origin Of Name').click();
          await page.getByLabel('Origin Of Name').fill('Origin of');
          await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').click();
          await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').fill('11/04/2024 11:11:11');
          await page.getByRole('button', { name: '󰆓 Update' }).click();
          await page.getByLabel('Constellation *').click();
          await expect(page.getByLabel('Constellation *')).toHaveValue('Aries1');
          await expect(page.getByLabel('Magnitude')).toHaveValue('');
          await expect(page.getByLabel('Naked Eye')).not.toBeChecked();
          await expect(page.getByLabel('Real')).not.toBeChecked();
          await expect(page.getByLabel('Origin Of Name')).toHaveValue('Origin of');
          await expect(page.getByPlaceholder('MM/DD/YYYY hh:mm:ss')).toHaveValue('11/04/2024 11:11:11');

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);
          await openClearAndApplyFilters(page, apiHelper, 1);
     });

     test('Astronomer (Single Aggregation Association actions on Access View page)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const astro = TEST_DATA_PREFIX + '0' + faker.string.alpha(10);
          const astroUpdate = TEST_DATA_PREFIX + '0' + faker.string.alpha(10);

          await prepareTest(page, galaxyName);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
          ]);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByText(galaxyName), /.*~get$/);

          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toHaveValue('Max Tegmark');

          await page.getByRole('button', { name: '󰅀', exact: true }).click();
          await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();
          await page.getByRole('button', { name: '󰆓 Update' }).click();

          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toBeEmpty();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝', exact: true }), /.*~template$/);
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(astro);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*~get$/);

          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toHaveValue(astro);

          await page.getByRole('button', { name: '󰅀', exact: true }).click();
          await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toBeEmpty();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰌷' }), /.*~range$/);
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Like', value: astro, type: 'text' },
          ]);
          await page.getByRole('gridcell', { name: astro }).click();
          await page.getByRole('button', { name: '󱫄 Set' }).click();
  
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toHaveValue(astro);

          await page.getByRole('button', { name: '󰅀', exact: true }).click();
          await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

          await expect(page.getByLabel('Astronomer')).toBeEmpty();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰌷' }), /.*~range$/);
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Like', value: astro, type: 'text' },
          ]);
          await page.getByRole('gridcell', { name: astro }).click();
          await page.getByRole('button', { name: '󱫄 Set' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toHaveValue(astro);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰈈' }), /.*get$/);
          await page.getByLabel('Name *').click();
          await page.getByLabel('Name *').fill(astroUpdate);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

          await expect(page.getByLabel('Name *')).toHaveValue(astroUpdate);

          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await page.getByRole('button', { name: '󰅀', exact: true }).click();
          await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
          await page.getByRole('button', { name: 'Yes' }).click();

          await expect(page.getByLabel('Astronomer')).toBeEmpty();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*~get$/);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);
          await openClearAndApplyFilters(page, apiHelper, 1);
     });

     test('Astronomer overwrite create (Single Aggregation Association on Access View page)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const astro = TEST_DATA_PREFIX + '0' + faker.string.alpha(10);

          const astro2 = TEST_DATA_PREFIX + '0' + faker.string.alpha(10);
          const astro2Update = TEST_DATA_PREFIX + '0' + faker.string.alpha(10);

          await prepareTest(page, galaxyName);

          await apiHelper.gotoWithWait(page);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
          ]);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByText(galaxyName), /.*~get$/);

          await expect(page.getByRole('combobox', { name: 'Astronomer' })).not.toBeEmpty();

          await page.getByRole('button', { name: '󰅀', exact: true }).click();
          await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝', exact: true }), /.*~template$/);
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(astro);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*~get$/);

          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toHaveValue(astro);

          await page.getByRole('button', { name: '󰅀', exact: true }).click();
          await page.getByRole('menuitem', { name: '󰌷 Open selector dialog' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);

          await page.getByRole('textbox', { name: 'Name' }).fill(astro2);
          await page.getByPlaceholder('MM/DD/YYYY', { exact: true }).click();
          await page.getByPlaceholder('MM/DD/YYYY', { exact: true }).fill('11/11/2024');
          await page.getByRole('button', { name: '󰆓 Create' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰈈' }), /.*get$/);

          await expect(page.getByLabel('Name *')).toHaveValue(astro2);
          await expect(page.getByPlaceholder('MM/DD/YYYY')).toHaveValue('11/11/2024');

          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toHaveValue(astro2);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰈈' }), /.*get$/);
          await page.getByRole('button', { name: '󰗨 Delete' }).click();
          await page.getByRole('button', { name: 'Yes' }).click();

          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toBeEmpty();

     });


     test('Create Matter operations (Operation with unmapped transfer object input)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const mass_0 = faker.number.int({min: 1000, max: 1000000})
          await prepareTest(page, galaxyName);

          await apiHelper.gotoWithWait(page);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
          ]);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByText(galaxyName), /.*~get$/);

          await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('menuitem', { name: '󰅂 Create Dark Matter' }), /.*template$/);

          await page.getByLabel('Mass').fill(mass_0.toString());
          await page.getByLabel('ShortNote').click();
          await page.getByLabel('ShortNote').fill('dark');
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

          await expect(page.getByLabel('Dark Matter')).toHaveValue(formatNumber(mass_0));

          await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('menuitem', { name: '󰅂 Create Intergalactic Dust' }), /.*template$/);

          await page.getByLabel('Mass').click();
          await page.getByLabel('Mass').fill(mass_0.toString());
          await page.getByLabel('ShortNote').click();
          await page.getByLabel('ShortNote').fill('interGal');
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

          await expect(page.getByLabel('Intergalactic Dust')).toHaveValue(formatNumber(mass_0));

          await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('menuitem', { name: '󰅂 Create Interstellar Medium' }), /.*template$/);

          await page.getByLabel('Mass').click();
          await page.getByLabel('Mass').fill(mass_0.toString());
          await page.getByLabel('ShortNote').click();
          await page.getByLabel('ShortNote').fill('interStel');
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

          await expect(page.getByLabel('Interstellar Medium')).toHaveValue(formatNumber(mass_0));

          await page.getByRole('button', { name: '󰗣 Matter', exact: true }).click();
          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await page.getByRole('button', { name: '󰗣 Matter', exact: true }).click();

          await page.getByRole('row', { name: 'Select row interstellarMedium' }).getByLabel('Select row').check();

          await page.getByRole('button', { name: '󰌸 Remove' }).first().click();
          await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await expect(page.getByLabel('Interstellar Medium')).toBeEmpty();

          await page.getByRole('button', { name: '󰗣 Matter', exact: true }).click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'mass', startOption: 'Equal', option: 'Equal', value: mass_0.toString(), type: 'numeric' },
          ]);

          await expect(tableHelper.getRows(page)).toHaveCount(2);
          await expect(tableHelper.getCell(tableHelper.getRow(page, 1), 'mass')).toHaveText(formatNumber(mass_0));

          await page.getByLabel('Select all rows').check();
          await page.getByRole('button', { name: '󰗨 Delete selected' }).first().click();
          await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);
          await page.getByRole('gridcell', { name: galaxyName }).click();

          await expect(page.getByLabel('Dark Matter')).toBeEmpty();
          await expect(page.getByLabel('Intergalactic Dust')).toBeEmpty();
          await expect(page.getByLabel('Interstellar Medium')).toBeEmpty();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);
          await openClearAndApplyFilters(page, apiHelper, 1);
     });

     test('Create Star, create Planet (Collection Aggregation Composition)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);

          await prepareTest(page, galaxyName);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
          ]);

          await expect(tableHelper.getRows(page)).toHaveCount(1);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByText(galaxyName), /.*~get$/);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(starName);
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*~get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await assertRows(tableHelper, page, [
               [{ cellName: 'name', textOperation: 'Contain', value: starName }],
          ]);

          await page.getByText(starName).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
          await page.getByRole('textbox').fill(planetName);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Ok' }), /.*~validate$/);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

          await page.getByRole('gridcell', { name: starName }).click();

          await expect(tableHelper.getRows(page).nth(1)).toHaveCount(1);
          await expect(page.locator('#God\\/\\(esm\\/_GuuWAE7vEeycO-gUAWxcVg\\)\\/TabularReferenceFieldRelationDefinedTable .MuiDataGrid-row > div[data-field="name"]').nth(0)).toContainText(planetName);

          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);
          await openClearAndApplyFilters(page, apiHelper, 1);
     });

});
