import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker, HelpersModule, pl, tr } from '@faker-js/faker';
import { assertRows, formatNumber, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from './utils';

test.describe('Test the read-only relations', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, spaceShipName : string, crewName :  string, engineName : string): Promise<void> => {
          await page.goto('');

          await page.getByRole('button', { name: '󰀎 Crews' }).click();
          await page.getByRole('button', { name: '󱪝 Create' }).click();
          await page.getByRole('textbox', { name: 'CrewName' }).click();
          await page.getByRole('textbox', { name: 'CrewName' }).fill(crewName);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);

          await page.getByRole('button', { name: '󱓞 Engines' }).click();
          await page.getByRole('button', { name: '󱪝 Create' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(engineName);
          await page.getByRole('textbox', { name: 'EnginePerformance' }).click();
          await page.getByRole('textbox', { name: 'EnginePerformance' }).fill('242');
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);


          await page.getByRole('button', { name: '󰑣 Spaceships' }).click();

          await page.getByRole('button', { name: '󱪝 Create' }).click();
          await page.getByRole('textbox', { name: 'Diameter' }).click();
          await page.getByRole('textbox', { name: 'Diameter' }).fill('123');
          await page.getByRole('textbox', { name: 'Lenght' }).click();
          await page.getByRole('textbox', { name: 'Lenght' }).fill('123');
          await page.getByRole('textbox', { name: 'Mass' }).click();
          await page.getByRole('textbox', { name: 'Mass' }).fill('123');
          await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').click();
          await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').fill('05/13/2024 00:00:00');
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(spaceShipName);


          await expect(page.getByLabel('Engine *')).toBeDisabled();
          await expect(page.getByLabel('Crew').nth(1)).toBeDisabled();

          await page.getByLabel('Allow Update Crew').check();
          await page.getByLabel('Allow Update Engine').check();
          await page.waitForTimeout(300);

          await expect(page.getByLabel('Engine *')).toBeEnabled();
          await expect(page.getByLabel('Crew').nth(1)).toBeEnabled();

          await page.getByRole('button', { name: '󰌷' }).first().click();
          
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'like', option: 'like', value: engineName, type: 'text' },
          ]);
          
          await page.getByRole('gridcell', { name: engineName }).click();
          await page.getByRole('button', { name: '󱫄 Set' }).click();
          await page.waitForTimeout(300);

          await page.getByRole('button', { name: '󰌷' }).first().click();


          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'CrewName', startOption: 'like', option: 'like', value: crewName, type: 'text' },
          ]);
          
          await page.getByRole('gridcell', { name: crewName }).click();
          await page.getByRole('button', { name: '󱫄 Set' }).click();


          await page.getByLabel('Allow Update Crew').uncheck();
          await page.getByLabel('Allow Update Engine').uncheck();


          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);


          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'like', option: 'like', value: spaceShipName, type: 'text' },
          ]);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(page.getByRole('grid')).toContainText(spaceShipName);

    
   };

   test('Space Ship (Read-only relations (field and actions are disabled))', async ({ page }) => {
          const spaceShipName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const crewName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const engineName =  TEST_DATA_PREFIX + faker.string.alpha(10);

          await prepareTest(page, spaceShipName, crewName, engineName);

          await page.getByRole('gridcell', { name: spaceShipName, exact:true }).click(); 

          await expect(page.getByLabel('Allow Update Crew')).not.toBeChecked();
          await expect(page.getByLabel('Allow Update Engine')).not.toBeChecked();
          await expect(page.getByLabel('Crew', {exact :true })).toBeDisabled();
          await expect(page.getByLabel('Engine *')).toBeDisabled();

          // Edit mode
          await page.getByLabel('Allow Update Crew').check();
          await page.getByLabel('Allow Update Engine').check();

          await expect(page.getByLabel('Crew', {exact :true })).toBeEnabled();
          await expect(page.getByLabel('Engine *')).toBeEnabled();

          // GO back to view mode
          await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Update' }));

          await expect(page.getByRole('button', { name: '󰈈' }).first()).toBeEnabled();
          await expect(page.getByRole('button', { name: '󰈈' }).nth(1)).toBeEnabled();

          await expect(page.getByRole('button', { name: '󰅀' }).first()).toBeEnabled();
          await expect(page.getByRole('button', { name: '󰅀' }).nth(1)).toBeEnabled();

          // Edit mode
          await page.getByLabel('Allow Update Crew').uncheck();
          await page.getByLabel('Allow Update Engine').uncheck();

          await expect(page.getByRole('button', { name: '󰈈' }).first()).toBeDisabled();
          await expect(page.getByRole('button', { name: '󰈈' }).nth(1)).toBeDisabled();

          await expect(page.getByRole('button', { name: '󰅀' }).first()).toBeDisabled();
          await expect(page.getByRole('button', { name: '󰅀' }).nth(1)).toBeDisabled();

          await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Update' }));

          await expect(page.getByRole('button', { name: '󰈈' }).first()).toBeEnabled();
          await expect(page.getByRole('button', { name: '󰈈' }).nth(1)).toBeEnabled();

          await expect(page.getByRole('button', { name: '󰅀' }).first()).toBeDisabled();
          await expect(page.getByRole('button', { name: '󰅀' }).nth(1)).toBeDisabled();

    });


    test.skip('The table action are not available when the view is in edit mode (association aggregations)', async ({ page }) => {
     const spaceShipName = TEST_DATA_PREFIX + faker.string.alpha(10);
     const crewName = TEST_DATA_PREFIX + faker.string.alpha(10);
     const engineName = TEST_DATA_PREFIX + faker.string.alpha(10);
     const missionName = TEST_DATA_PREFIX + faker.string.alpha(10);

     await prepareTest(page, spaceShipName, crewName, engineName);

     await page.getByRole('gridcell', { name: spaceShipName, exact:true }).click(); 

     await page.getByRole('button', { name: '󱪝 Create' }).click();
     await page.getByRole('textbox', { name: 'Name' }).fill(missionName);
     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);

     await page.getByLabel('Diameter').click();
     await page.getByLabel('Diameter').fill('4123');
     await page.getByLabel('Lenght').click();
     await page.getByLabel('Lenght').fill('1234');

     await expect(page.getByRole('button', { name: '󰈲 Filter' })).toBeDisabled();
     await expect(page.getByRole('button', { name: '󱪝 Create' })).toBeDisabled();
     await expect(page.getByRole('button', { name: '󱫄 Add' })).toBeEnabled();
     await expect(page.getByRole('button', { name: '󰌸 Clear' })).toBeEnabled();

     await page.getByRole('button', { name: '󰆓 Update' }).click();

     await expect(page.getByRole('button', { name: '󰈲 Filter' })).toBeEnabled();
     await expect(page.getByRole('button', { name: '󱪝 Create' })).toBeEnabled();
     await expect(page.getByRole('button', { name: '󱫄 Add' })).toBeEnabled();
     await expect(page.getByRole('button', { name: '󰌸 Clear' })).toBeEnabled();
     
 });

});
