import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker, pl } from '@faker-js/faker';
import { assertRows, formatNumber, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from './utils';

test.describe('Test the operations on Planet', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, galaxyName: string, starName: string, planetName: string): Promise<void> => {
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
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'name', startOption: 'like', option: 'like', value: galaxyName, type: 'text' },
          ]);

          await page.getByText(galaxyName).click();

          await page.getByRole('button', { name: '󱪝 Create' }).click();
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(starName);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*~get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await assertRows(tableHelper, page, [
               [{ cellName: 'name', textOperation: 'Contain', value: starName }],
          ]);

          await page.getByText(starName).click();

          await page.getByRole('button', { name: '󱪝 Create' }).click();
          await page.getByRole('textbox').fill(planetName);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await assertRows(tableHelper, page, [
               [{ cellName: 'name', textOperation: 'Contain', value: planetName }],
          ]);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Ok' }), /.*~validate$/);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

          await page.getByText(starName).click();
          await page.getByRole('gridcell', { name: planetName }).click();

     };

     test('Operation without input and output (createLife, destroyLife, startWar, endWar)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName);

          await page.getByRole('button', { name: '󰖕 Create Life' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱗃 Create Creature' }), /.*template$/);
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(creature0Name);
          await page.getByLabel('Id *').click();
          await page.getByLabel('Id *').fill(creatureID.toString());
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Sign', startOption: 'like', option: 'like', value: 'burning bush', type: 'text' },
          ]);
          await page.getByRole('row', { name: 'Select row burning bush 󰅙' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱗃 Submit' }), /.*get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(page.getByRole('grid')).toContainText(creature0Name);

          await expect(page.getByRole('button', { name: '󰜃 Start War' })).toBeDisabled();

          await page.getByRole('button', { name: '󰖕 Create Life' }).click();
          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();
          await page.getByText('End War').click();

          await expect(page.getByRole('button', { name: '󰜃 Start War' })).toBeEnabled();

          await page.getByRole('button', { name: '󰼱 Destroy Life' }).click();
          await page.getByRole('button', { name: 'Yes' }).click();

          await expect(page.getByRole('button', { name: '󱗃 Create Creature' })).toBeDisabled();
          await expect(page.getByRole('button', { name: '󰖚 Play God 󰅀' })).toBeDisabled();

    });


    //https://blackbelt.atlassian.net/browse/JNG-5768
    test.skip('Operation with mapped input (punishCreature, rewardCreature (required input 1..1), sendASign (optional input 0..1))', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName);

          await page.getByRole('button', { name: '󰖕 Create Life' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱗃 Create Creature' }), /.*template$/);
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(creature0Name);
          await page.getByLabel('Id *').click();
          await page.getByLabel('Id *').fill(creatureID.toString());
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Sign', startOption: 'like', option: 'like', value: 'burning bush', type: 'text' },
          ]);
          await page.getByRole('row', { name: 'Select row burning bush 󰅙' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱗃 Submit' }), /.*get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(page.getByRole('grid')).toContainText(creature0Name);

          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();
          await page.getByText('Punish Creature').click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱓞 Submit' }), /.*punishCreature$/);
          await expect(page.getByText('Please make sure all fields are filled in correctly.').first()).toBeVisible();

          await page.getByRole('gridcell', { name: creature0Name }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱓞 Submit' }), /.*get$/);

          await page.getByRole('gridcell', { name: creature0Name }).click();
          await expect(page.getByLabel('Punished')).toHaveValue('1');
          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();
          await page.getByText('Reward Creature').click();
          await page.getByRole('button', { name: '󱓞 Submit' }).click();
          await expect(page.getByText('Please make sure all fields are filled in correctly.').first()).toBeVisible();

          await page.getByRole('gridcell', { name: creature0Name }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱓞 Submit' }), /.*get$/);

          await page.getByRole('gridcell', { name: creature0Name }).click();
          await expect(page.getByLabel('Rewarded')).toHaveValue('1');
          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByText('Send a Sign'), /.*range$/);

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Sign', startOption: 'like', option: 'like', value: 'talking animals', type: 'text' },
          ]);

          await page.getByRole('gridcell', { name: 'talking animals' }).click();

          await openClearAndApplyFilters(page, apiHelper, 1);

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Sign', startOption: 'like', option: 'like', value: 'ghost', type: 'text' },
          ]);

          await page.getByRole('gridcell', { name: 'ghost' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱓞 Submit' }), /.*get$/);

          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByText('Send a Sign'), /.*range$/);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱓞 Submit' }), /.*get$/);

    });

    test('Operation with mapped output (chooseTheMessiah (optional 0..1))', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName);

          await page.getByRole('button', { name: '󰖕 Create Life' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱗃 Create Creature' }), /.*template$/);
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(creature0Name);
          await page.getByLabel('Id *').click();
          await page.getByLabel('Id *').fill(creatureID.toString());
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Sign', startOption: 'like', option: 'like', value: 'burning bush', type: 'text' },
          ]);
          await page.getByRole('row', { name: 'Select row burning bush 󰅙' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱗃 Submit' }), /.*get$/);

          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();
          await page.getByText('Choose The Messiah').click();
          await page.getByRole('button', { name: 'Yes' }).click();

          await expect(page.getByRole('textbox', { name: 'Name' })).toHaveValue(creature0Name);
          await expect(page.getByLabel('ID *')).toHaveValue(formatNumber(creatureID));
          await expect(page.getByLabel('Rewarded')).toHaveValue('0');
          await expect(page.getByLabel('Punished')).toHaveValue('0');

    });

    test('Creatures operations (mapped input 1..1)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName);

          await page.getByRole('button', { name: '󰖕 Create Life' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱗃 Create Creature' }), /.*template$/);
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(creature0Name);
          await page.getByLabel('Id *').click();
          await page.getByLabel('Id *').fill(creatureID.toString());
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Sign', startOption: 'like', option: 'like', value: 'burning bush', type: 'text' },
          ]);
          await page.getByRole('row', { name: 'Select row burning bush 󰅙' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱗃 Submit' }), /.*get$/);
          
          await expect(tableHelper.getRows(page)).toHaveCount(1);

          await page.getByText(creature0Name).click();
          await page.getByRole('button', { name: '󱌹 HateGod' }).click();
          
          await expect(page.getByText('I hate you, God!')).toBeVisible();

          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('button', { name: '󱍃 LoveGod' }).click();

          await expect(page.getByText('I love you, God!')).toBeVisible();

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

   });

});
