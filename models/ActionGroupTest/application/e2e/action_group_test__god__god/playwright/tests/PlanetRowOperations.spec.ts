import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker, pl } from '@faker-js/faker';
import { assertRows, createOnAccesList, fillPrimitiveCheckBox, fillPrimitiveField, fillSingleRelationElement, formatNumber, navigateToAccess, openAddAndApplyFilters, openClearAndApplyFilters, submitOnAccesListCreate, TEST_DATA_PREFIX } from '../helpers/utils';

test.describe('Test the row operations on Planet', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, galaxyName: string, starName: string, planetName: string, creatureName : string, creatureID : number): Promise<void> => {
          await apiHelper.gotoWithWait(page);
          await navigateToAccess(page, '󰵲 Galaxies');
          await createOnAccesList(page);
          await fillPrimitiveField(page, "Name *", galaxyName);
          await fillPrimitiveCheckBox(page, "Real", true);
          await fillPrimitiveField(page, "Constellation *", 'Aries');
          await fillPrimitiveField(page, "OriginOfName", 'Origin...');
          await fillPrimitiveCheckBox(page, "Naked Eye", true);
          await fillPrimitiveField(page, "Magnitude", '2.34', true);
          await fillPrimitiveField(page, "Discovered", '11/05/2024 12:12:12');
          await submitOnAccesListCreate(page);

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: galaxyName, type: 'text' },
          ]);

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
          await page.waitForTimeout(200);
          await expect(tableHelper.getRows(page.getByRole('dialog'))).toHaveCount(1);
          await assertRows(tableHelper, page, [
               [{ cellName: 'name', textOperation: 'Contain', value: planetName }],
          ]);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Ok' }), /.*~validate$/);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

          await page.getByRole('gridcell', { name: starName }).click();
          await page.getByRole('gridcell', { name: planetName }).click();

          await page.getByRole('button', { name: '󰖕 Create Life' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createCreature' }), /.*template$/);
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(creatureName);
          await page.getByLabel('Id *').click();
          await page.getByLabel('Id *').fill(creatureID.toString());
          await page.waitForTimeout(300);  // wait for DebouncedNumericInput debounce/onBlur flush before next click (JNG-6391)
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Sign', startOption: 'Like', option: 'Like', value: 'burning bush', type: 'text' },
          ]);
          await page.getByRole('row', { name: 'Select row burning bush 󰅙' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

     };

     test('Row operation with mapped output in View Page (hateGod, loveGod 1..1)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName, creature0Name, creatureID);

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: creature0Name, type: 'text' },
          ], false);
          await page.waitForTimeout(300);

          await page.getByRole('button', { name: '󰍝' }).click();
          await page.getByText('hateGod').click();

          await expect(page.getByText('I hate you, God!')).toBeVisible();
          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await page.getByRole('button', { name: '󰍝' }).click();
          await page.getByText('loveGod').click();

          await expect(page.getByText('I love you, God!')).toBeVisible();
          await page.getByRole('button', { name: '󰁍 Back' }).click();

    });

     test('Row operation with mapped input in View Page (talkToGod 1..1)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName, creature0Name, creatureID);

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: creature0Name, type: 'text' },
          ], false);
          await page.waitForTimeout(300);

          await page.getByRole('button', { name: '󰍝' }).click();
          await page.getByText('talkToGod').click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'message', startOption: 'Like', option: 'Like', value: "message1", type: 'text' },
          ]);

          await page.getByRole('row', { name: 'Select row Message1' }).getByLabel('Select row').check();
          await Promise.all([
               page.waitForResponse(resp => resp.url().includes('api/ActionGroupTest/God/God/View/Creature/talkToGod') && resp.status() !== 400),
               page.getByRole('button', { name: '󱓞 Submit' }).click()
           ]);

    });

    test('Row operation with mapped output Table Page (hateGod, loveGod 1..1))', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName, creature0Name, creatureID);

          await page.getByRole('button', { name: '󱗃 Creatures' }).click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: creature0Name, type: 'text' },
          ]);
          await page.waitForTimeout(300);

          await page.getByRole('button', { name: '󰍝' }).click();
          await page.getByText('hateGod').click();

          await expect(page.getByText('I hate you, God!')).toBeVisible();
          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await page.getByRole('button', { name: '󰍝' }).click();
          await page.getByText('loveGod').click();

          await expect(page.getByText('I love you, God!')).toBeVisible();
          await page.getByRole('button', { name: '󰁍 Back' }).click();

    });

    test('Row operation with mapped input in Table Page (talkToGod 1..1)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName, creature0Name, creatureID);

          await page.getByRole('button', { name: '󱗃 Creatures' }).click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: creature0Name, type: 'text' },
          ]);
          await page.waitForTimeout(300);

          await page.getByRole('button', { name: '󰍝' }).click();
          await page.getByText('talkToGod').click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'message', startOption: 'Like', option: 'Like', value: "message1", type: 'text' },
          ]);

          await page.getByRole('row', { name: 'Select row Message1' }).getByLabel('Select row').check();
          await Promise.all([
               page.waitForResponse(resp => resp.url().includes('api/ActionGroupTest/God/God/View/Creature/talkToGod') && resp.status() !== 400),
               page.getByRole('button', { name: '󱓞 Submit' }).click()
           ]);

    });

});
