import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import { assertRows, formatNumber, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from './utils';

test.describe('Test the main functions on ActionGroupTest', () => {
     const tableHelper : TableHelper = new TableHelper();
     const apiHelper : ApiHelper = new ApiHelper();

     const prepareTest = async (page: Page, galaxyName: string): Promise<void> => {
          await page.goto('');
          await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
          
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
          await page.getByLabel('Astronomer').click();
          await page.getByRole('option', { name: 'Max Tegmark' }).click();
          await page.getByRole('button', { name: '󰆓 Create' }).click();
     };

     test('Filter the created TestGalaxy (Access Table page : Filter)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);

          await prepareTest(page, galaxyName);

          await page.goto('');
          await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'name', startOption: 'like', option: 'like', value: galaxyName, type: 'text' },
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

          await page.goto('');
          await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'name', startOption: 'like', option: 'like', value: galaxyName, type: 'text' },
          ]);

          await page.getByRole('gridcell', { name: galaxyName }).click();

          await expect(page.getByLabel('Constellation *')).toHaveValue('Aries');
          await expect(page.getByLabel('Magnitude')).toHaveValue('2.34');
          await expect(page.getByLabel('Naked Eye')).toBeChecked();
          await expect(page.getByLabel('Real')).toBeChecked();
          await expect(page.getByLabel('Origin Of Name')).toHaveValue('Origin...');
          await expect(page.getByPlaceholder('MM/DD/YYYY hh:mm:ss')).toHaveValue('11/05/2024 12:12:12');

          await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
          await openClearAndApplyFilters(page, apiHelper, 1);
     });

     test('Modify the created TestGalaxy (Access View page : Update)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          
          await prepareTest(page, galaxyName);

          await page.goto('');
          await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'name', startOption: 'like', option: 'like', value: galaxyName, type: 'text' },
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

          await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
          await openClearAndApplyFilters(page, apiHelper, 1);
     });

     test('Astronomer (Single Aggregation Association actions on Access View page)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const astro = TEST_DATA_PREFIX + '0' + faker.string.alpha(10);
          const astroUpdate = TEST_DATA_PREFIX + '0' + faker.string.alpha(10);

          await prepareTest(page, galaxyName);

          await page.goto('');
          await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'name', startOption: 'like', option: 'like', value: galaxyName, type: 'text' },
          ]);

          await page.getByText(galaxyName).click();

          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toHaveValue('Max Tegmark');

          await page.getByRole('button', { name: '󰅀', exact: true }).click();
          await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();
          await page.getByRole('button', { name: '󰆓 Update' }).click();

          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toBeEmpty();

          await page.getByRole('button', { name: '󱪝', exact: true }).click();
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(astro);
          await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Create' }));

          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toHaveValue(astro);

          await page.getByRole('button', { name: '󰅀', exact: true }).click();
          await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toBeEmpty();

          await page.getByLabel('Astronomer').click();
          await page.getByRole('option', { name: astro }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toHaveValue(astro);

          await page.getByRole('button', { name: '󰅀', exact: true }).click();
          await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

          await expect(page.getByLabel('Astronomer')).toBeEmpty();

          await page.getByLabel('Astronomer').click();
          await page.getByRole('option', { name: astro }).click();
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

          await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
          await openClearAndApplyFilters(page, apiHelper, 1);
     });

     test('Create Matter operations (Operation with unmapped transfer object input)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const mass_0 = faker.number.int({ min: 10, max: 15000 });
          await prepareTest(page, galaxyName);

          await page.goto('');
          await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'name', startOption: 'like', option: 'like', value: galaxyName, type: 'text' },
          ]);

          await page.getByText(galaxyName).click();

          await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('menuitem', { name: '󰅂 Create Dark Matter' }), /.*template$/);

          await page.getByLabel('Mass').fill(mass_0.toString());
          await page.getByLabel('ShortNote').click();
          await page.getByLabel('ShortNote').fill('dark');
          await page.getByRole('button', { name: '󰅂 Submit' }).click();

          await expect(page.getByLabel('Dark Matter')).toHaveValue(formatNumber(mass_0));

          await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('menuitem', { name: '󰅂 Create Intergalactic Dust' }), /.*template$/);

          await page.getByLabel('Mass').click();
          await page.getByLabel('Mass').fill(mass_0.toString());
          await page.getByLabel('ShortNote').click();
          await page.getByLabel('ShortNote').fill('interGal');
          await page.getByRole('button', { name: '󰅂 Submit' }).click();

          await expect(page.getByLabel('Intergalactic Dust')).toHaveValue(formatNumber(mass_0));

          await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('menuitem', { name: '󰅂 Create Interstellar Medium' }), /.*template$/);

          await page.getByLabel('Mass').click();
          await page.getByLabel('Mass').fill(mass_0.toString());
          await page.getByLabel('ShortNote').click();
          await page.getByLabel('ShortNote').fill('interStel');
          await page.getByRole('button', { name: '󰅂 Submit' }).click();

          await expect(page.getByLabel('Interstellar Medium')).toHaveValue(formatNumber(mass_0));

          await page.getByRole('button', { name: 'Matter 󰁔' }).click();
          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await page.getByRole('button', { name: 'Matter 󰁔' }).click();

          await page.getByRole('row', { name: 'Select row interstellarMedium' }).getByLabel('Select row').check();

          await page.getByRole('button', { name: '󰌸 Remove' }).first().click();
          await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await expect(page.getByLabel('Interstellar Medium')).toBeEmpty();

          await page.getByRole('button', { name: 'Matter 󰁔' }).click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'mass', startOption: 'equal', option: 'equal', value: mass_0.toString(), type: 'numeric' },
          ]);

          await expect(tableHelper.getRows(page)).toHaveCount(2);
          await expect(tableHelper.getCell(tableHelper.getRow(page, 1), 'mass')).toHaveText(formatNumber(mass_0));

          await page.getByLabel('Select all rows').check();
          await page.getByRole('button', { name: '󰗨 Delete selected' }).first().click();
          await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

          await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
          await page.getByRole('gridcell', { name: galaxyName }).click();

          await expect(page.getByLabel('Dark Matter')).toBeEmpty();
          await expect(page.getByLabel('Intergalactic Dust')).toBeEmpty();
          await expect(page.getByLabel('Interstellar Medium')).toBeEmpty();

          await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
          await openClearAndApplyFilters(page, apiHelper, 1);
     });

     test('Create Star, create Planet (Collection Aggregation Composition)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          await prepareTest(page, galaxyName);

          await page.goto('');

          await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'name', startOption: 'like', option: 'like', value: galaxyName, type: 'text' },
          ]);

          await expect(tableHelper.getRows(page)).toHaveCount(1);

          await page.getByText(galaxyName).click();

          await page.getByRole('button', { name: '󱪝 Create' }).click();
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(starName);
          await page.getByRole('button', { name: '󰆓 Create' }).click();

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await assertRows(tableHelper, page, [
               [{ cellName: 'name', textOperation: 'Contain', value: starName }],
          ]);

          await page.getByText(starName).click();

          await page.getByRole('button', { name: '󱪝 Create' }).click();
          await page.getByRole('textbox').fill(planetName);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(page.locator('#God\\/\\(esm\\/_GuuWAE7vEeycO-gUAWxcVg\\)\\/TabularReferenceFieldRelationDefinedTable .MuiDataGrid-row > div[data-field="name"]').nth(0)).toContainText(planetName);

          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
          await openClearAndApplyFilters(page, apiHelper, 1);
     });

     test('TestPlanet operations', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0NameUpdated = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.string.numeric(6);

          await prepareTest(page, galaxyName);

          await page.goto('');

          await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'name', startOption: 'like', option: 'like', value: galaxyName, type: 'text' },
          ]);

          await page.getByText(galaxyName).click();

          await page.getByRole('button', { name: '󱪝 Create' }).click();
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(starName);
          await page.getByRole('button', { name: '󰆓 Create' }).click();

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await assertRows(tableHelper, page, [
               [{ cellName: 'name', textOperation: 'Contain', value: starName }],
          ]);

          await page.getByText(starName).click();

          await page.getByRole('button', { name: '󱪝 Create' }).click();
          await page.getByRole('textbox').fill(planetName);
          await page.getByRole('button', { name: '󰆓 Create' }).click();

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await assertRows(tableHelper, page, [
               [{ cellName: 'name', textOperation: 'Contain', value: planetName }],
          ]);

          await page.getByRole('gridcell', { name: planetName }).click();

          await page.getByRole('button', { name: '󰖕 Create Life' }).click();

          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();

          await page.getByText('End War').click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱗃 Create Creature' }), /.*template$/);
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(creature0Name);
          await page.getByLabel('Id *').click();
          await page.getByLabel('Id *').fill(creatureID);
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await page.getByRole('row', { name: 'Select row burning bush 󰅙' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱗃 Submit' }), /.*get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(1);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱗃 Create Creature' }), /.*template$/);
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(creature1Name);
          await page.getByLabel('Id *').click();
          await page.getByLabel('Id *').fill(creatureID + '1');
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await page.getByRole('row', { name: 'Select row shooting star 󰅙' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱗃 Submit' }), /.*get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(2);

          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();
          await page.getByRole('menuitem', { name: '󰖓 Punish Creature' }).click();
          await page.getByRole('row', { name: `Select row ${creature0Name}` }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱓞 Submit' }).click();
          await page.getByRole('gridcell', { name: creature0Name }).click();

          await expect(page.getByLabel('Punished')).toHaveValue('1');
          await expect(page.getByLabel('Rewarded')).toHaveValue('0');

          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();
          await page.getByRole('menuitem', { name: '󰙴 Reward Creature' }).click();
          await page.getByRole('row', { name: `Select row ${creature1Name}` }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱓞 Submit' }).click();
          await page.getByRole('gridcell', { name: creature1Name }).click();

          await expect(page.getByLabel('Rewarded')).toHaveValue('1');

          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();
          await page.getByRole('menuitem', { name: '󱜠 Send a Sign' }).click();
          await page.getByRole('row', { name: 'Select row ghost 2 󰗠' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱓞 Submit' }).click();
          await page.getByRole('row', { name: `Select row ${creature0Name}` }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󰌸 Remove' }).first().click();
          await page.getByRole('button', { name: '󰆓 Update' }).click();

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText(creature1Name);

          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await page.getByRole('row', { name: `Select row ${creature0Name}` }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await page.getByRole('button', { name: '󰆓 Update' }).click();
          await page.getByRole('gridcell', { name: creature0Name }).click();
          await page.getByLabel('Name').click();
          await page.getByLabel('Name').fill(creature0NameUpdated);
          await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Update' }));

          await expect(page.getByLabel('Name')).toHaveValue(creature0NameUpdated);

          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await page.getByText(creature0NameUpdated).click();
          await page.getByRole('button', { name: '󱌹 HateGod' }).click();
          
          await page.getByText('I hate you, God!').click();

          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('button', { name: '󱍃 LoveGod' }).click();

          await page.getByText('I love you, God!').click();

          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await page.getByRole('button', { name: '󱍋 TalkToGod' }).click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'message', startOption: 'like', option: 'like', value: "message1", type: 'text' },
          ]);

          await page.getByRole('row', { name: 'Select row Message1' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱓞 Submit' }).click();

          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('button', { name: '󰼱 Destroy Life' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes' }), /.*get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(0);

          await page.getByRole('button', { name: '󰖕 Create Life' }).click();

          await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
          await openClearAndApplyFilters(page, apiHelper, 1);
     });

});
