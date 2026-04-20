import { test, expect, Page, Locator } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker, HelpersModule, pl, tr } from '@faker-js/faker';
import { assertRows, formatNumber, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from '../helpers/utils';
import { ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Form } from '../helpers/visualElementIds/VisualElementIds';

test.describe('Test the requiredBy, enabledBy features', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, spaceShipName : string, crewName :  string, engineName : string): Promise<void> => {
          await apiHelper.gotoWithWait(page);

          await page.getByRole('button', { name: '󰀎 Crews' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
          await page.getByRole('textbox', { name: 'CrewName' }).click();
          await page.getByRole('textbox', { name: 'CrewName' }).fill(crewName);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);

          await page.getByRole('button', { name: '󱓞 Engines' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
          await page.getByRole('textbox', { name: 'Name' }).fill(engineName);
          await page.getByRole('textbox', { name: 'EnginePerformance' }).click();
          await page.getByRole('textbox', { name: 'EnginePerformance' }).fill('242');
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);


          await page.getByRole('button', { name: '󰑣 Spaceships' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
          await page.getByRole('textbox', { name: 'Diameter' }).click();
          await page.getByRole('textbox', { name: 'Diameter' }).fill('123');
          await page.getByRole('textbox', { name: 'Lenght' }).click();
          await page.getByRole('textbox', { name: 'Lenght' }).fill('123');
          await page.getByRole('textbox', { name: 'Mass' }).click();
          await page.getByRole('textbox', { name: 'Mass' }).fill('123');
          await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').click();
          await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').fill(faker.date.between({from: '2025-03-10', to: '2025.05.10'}).toString());
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(spaceShipName);


          await expect(page.getByLabel('Engine *')).toBeDisabled();
          await expect(page.getByLabel('Crew', { exact: true })).toBeDisabled();

          await page.getByLabel('Allow Update Crew').check();
          await page.getByLabel('Allow Update Engine').check();
          await page.waitForTimeout(300);

          await expect(page.getByLabel('Engine *')).toBeEnabled();
          await expect(page.getByLabel('Crew', { exact: true })).toBeEnabled();

          await page.getByRole('button', { name: '󰌷' }).first().click();
          
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Like', value: engineName, type: 'text' },
          ]);
          
          await page.getByRole('gridcell', { name: engineName }).click();
          await page.getByRole('button', { name: '󱫄 Set' }).click();
          await page.waitForTimeout(300);

          await page.getByRole('button', { name: '󰌷' }).first().click();


          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'CrewName', startOption: 'Like', option: 'Like', value: crewName, type: 'text' },
          ]);
          
          await page.getByRole('gridcell', { name: crewName }).click();
          await page.getByRole('button', { name: '󱫄 Set' }).click();


          await page.getByLabel('Allow Update Crew').uncheck();
          await page.getByLabel('Allow Update Engine').uncheck();


          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);


          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Like', value: spaceShipName, type: 'text' },
          ]);

          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(page.getByRole('grid')).toContainText(spaceShipName);

    
   };

   //https://blackbelt.atlassian.net/browse/JNG-5798
   test('Space Ship (RequiredBy field and relation) on Form Page', async ({ page }) => {
     const spaceShipName = TEST_DATA_PREFIX + faker.string.alpha(10);
     const crewName = TEST_DATA_PREFIX + faker.string.alpha(10);
     const engineName =  TEST_DATA_PREFIX + faker.string.alpha(10);

     await apiHelper.gotoWithWait(page);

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
     await page.getByRole('textbox', { name: 'Name' }).fill('');
     await page.getByText('Required Name').click();
     await page.getByText('Required Crew').click();
     await page.getByText('Allow Update Engine').click();
     await page.getByText('Allow Update Crew').click();
     await page.waitForTimeout(200);
     await page.getByRole('button', { name: '󰆓 Create' }).click();

     await expect(page.getByText('Missing required attribute.').nth(0)).toBeVisible();
     await expect(page.getByText('Missing required attribute.').nth(1)).toBeVisible();

     await page.getByLabel('Name *').click();
     await page.getByLabel('Name *').fill(spaceShipName);

     await page.getByRole('button', { name: '󰌷' }).first().click();
          
     await openAddAndApplyFilters(page, apiHelper, [
          { attributeName: 'Name', startOption: 'Like', option: 'Like', value: engineName, type: 'text' },
     ]);
     
     await page.getByRole('gridcell', { name: engineName }).click();
     await page.getByRole('button', { name: '󱫄 Set' }).click();
     await page.waitForTimeout(300);

     await page.getByRole('button', { name: '󰌷' }).first().click();


     await openAddAndApplyFilters(page, apiHelper, [
          { attributeName: 'CrewName', startOption: 'Like', option: 'Like', value: crewName, type: 'text' },
     ]);
     
     await page.getByRole('gridcell', { name: crewName }).click();
     await page.getByRole('button', { name: '󱫄 Set' }).click();
     await page.getByRole('button', { name: '󰆓 Create' }).click();
     
   });

   test('Space Ship (RequiredBy field and relation) on View Page', async ({ page }) => {
     const spaceShipName = TEST_DATA_PREFIX + faker.string.alpha(10);
     const crewName = TEST_DATA_PREFIX + faker.string.alpha(10);
     const engineName =  TEST_DATA_PREFIX + faker.string.alpha(10);

     await apiHelper.gotoWithWait(page);

     await prepareTest(page, spaceShipName, crewName, engineName);

     await page.getByRole('gridcell', { name: spaceShipName, exact:true }).click();

     await page.getByText('Allow Update Engine').click();
     await page.getByText('Allow Update Crew').click();
     await page.getByText('Required Name').click();
     await page.getByText('Required Crew').click();

     await page.getByLabel('Name *').click();
     await page.getByLabel('Name *').fill('');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByText('Missing required attribute.')).toBeVisible();
     await page.getByRole('textbox', { name: 'Name' }).click();
     await page.getByRole('textbox', { name: 'Name' }).fill(spaceShipName);
     await page.getByRole('button', { name: '󰆓 Update' }).click();

     await expect(page.getByLabel('Name *')).toHaveValue(spaceShipName);

     await page.getByRole('button', { name: '󰅀' }).first().click();
     await expect(page.getByTestId('crew-menu')).toHaveCount(1);

     await page.getByText('Required Crew').click();
     await page.getByRole('button', { name: '󰅀' }).first().click();
     await expect(page.getByTestId('crew-menu').locator('div')).toHaveCount(3);


     await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();
     await page.getByRole('button', { name: '󰆓 Update' }).click();

     await expect(page.getByLabel(/^Crew/)).toBeEmpty();

     await page.getByText('Required Crew').click();
     await page.waitForTimeout(200);
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByText('Missing required attribute.')).toBeVisible();

     await page.getByLabel('Name *').click();
     await page.getByLabel('Name *').fill('');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByText('Missing required attribute.').nth(0)).toBeVisible();
     await expect(page.getByText('Missing required attribute.').nth(1)).toBeVisible();

     await page.getByRole('textbox', { name: 'Name' }).click();
     await page.getByRole('textbox', { name: 'Name' }).fill(spaceShipName);
     await page.getByRole('button', { name: '󰌷' }).click();
     
     await openAddAndApplyFilters(page, apiHelper, [
          { attributeName: 'CrewName', startOption: 'Like', option: 'Like', value: crewName, type: 'text' },
     ]);

     await page.getByRole('gridcell', { name: crewName }).click();

     await page.getByRole('button', { name: '󱫄 Set' }).click();
     await page.getByRole('button', { name: '󰆓 Update' }).click();

   });

   test('Space Ship (Read-only relations (relations and relation-actions are disabled))', async ({ page }) => {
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

    test('Test min and max range of numeric values', async ({ page }) => {
     const Space_Ship_Transfer_Form = ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Form.spaceShipTransfer_Form.attributes;
     const spaceShipName = TEST_DATA_PREFIX + faker.string.alpha(10);
     await page.goto('');
     await page.getByRole('button', { name: '󰑣 Spaceships' }).click();
     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
     await page.getByLabel('Name', { exact: true }).click();
     await page.getByLabel('Name', { exact: true }).fill(spaceShipName);
     await page.getByLabel('Allow Update Engine').check();
     await apiHelper.triggerAndWaitWithRegex(page, page.getByLabel('Engine *'), /.*range$/);
     await page.getByRole('option', { name: 'Engine' }).click();

     await page.getByLabel('Diameter').click();
     await page.getByLabel('Diameter').fill('1');
     await expect(page.getByLabel('SpaceShipTransfer Form')).toContainText('The value must be at least (5).');
     await page.getByLabel('Diameter').click();
     await page.getByLabel('Diameter').fill('1000');
     await expect(page.getByLabel('SpaceShipTransfer Form')).toContainText('The value cannot exceed (125.5).');
     await page.getByLabel('Diameter').click();
     await page.getByLabel('Diameter').fill('5');

     await page.getByLabel('Lenght').click();
     await page.getByLabel('Lenght').fill('4.99');
     await expect(page.getByTestId(Space_Ship_Transfer_Form.lenght.id)).toContainText('The value must be at least (5).');
     await page.getByLabel('Lenght').click();
     await page.getByLabel('Lenght').fill('125.51');
     await expect(page.getByTestId(Space_Ship_Transfer_Form.lenght.id)).toContainText('The value cannot exceed (125.5).');
     await page.getByLabel('Lenght').click();
     await page.getByLabel('Lenght').fill('125.5');

     await page.getByLabel('Mass').click();
     await page.getByLabel('Mass').fill('-2');
     await expect(page.getByTestId(Space_Ship_Transfer_Form.mass.id)).toContainText('The value must be at least (5).');
     await page.getByLabel('Mass').click();
     await page.getByLabel('Mass').fill('25000');
     await expect(page.getByTestId(Space_Ship_Transfer_Form.mass.id)).toContainText('The value cannot exceed (125.5).');
     await page.getByRole('button', { name: '󰆓 Create' }).click();
     await expect(page.getByTestId(Space_Ship_Transfer_Form.mass.id)).toContainText('The value cannot exceed (125.5).');
     await page.getByLabel('Mass').click();
     await page.getByLabel('Mass').fill('15');

     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);
     await openAddAndApplyFilters(page, apiHelper, [
          { attributeName: 'Name', startOption: 'Like', option: 'Like', value: spaceShipName, type: 'text' },
     ]);

     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: spaceShipName, exact: true }), /.*get$/);
     await expect(page.getByLabel('Diameter')).toHaveValue('5');
     await expect(page.getByLabel('Lenght')).toHaveValue('125.5');
     await expect(page.getByLabel('Mass')).toHaveValue('15');

     await page.getByLabel('Diameter').click();
     await page.getByLabel('Diameter').fill('7');
     await page.getByLabel('Lenght').click();
     await page.getByLabel('Lenght').fill('8');
     await page.getByLabel('Mass').click();
     await page.getByLabel('Mass').fill('9');
     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*update$/);

     await expect(page.getByLabel('Diameter')).toHaveValue('7');
     await expect(page.getByLabel('Lenght')).toHaveValue('8');
     await expect(page.getByLabel('Mass')).toHaveValue('9');

     await page.getByLabel('Diameter').click();
     await page.getByLabel('Diameter').fill('2');
     await expect(page.getByRole('main')).toContainText('The value must be at least (5).');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByRole('main')).toContainText('The value must be at least (5).');
     await page.getByLabel('Diameter').click();
     await page.getByLabel('Diameter').fill('2225');
     await expect(page.getByRole('main')).toContainText('The value cannot exceed (125.5).');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByRole('main')).toContainText('The value cannot exceed (125.5).');
     await page.getByLabel('Diameter').click();
     await page.getByLabel('Diameter').fill('125.5');
     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*update$/);
     await expect(page.getByLabel('Diameter')).toHaveValue('125.5');

     await page.getByLabel('Lenght').click();
     await page.getByLabel('Lenght').fill('4.99');
     await expect(page.getByRole('main')).toContainText('The value must be at least (5).');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByRole('main')).toContainText('The value must be at least (5).');
     await page.getByLabel('Lenght').click();
     await page.getByLabel('Lenght').fill('125.51');
     await expect(page.getByRole('main')).toContainText('The value cannot exceed (125.5).');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByRole('main')).toContainText('The value cannot exceed (125.5).');
     await page.getByLabel('Lenght').click();
     await page.getByLabel('Lenght').fill('5');
     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*update$/);
     await expect(page.getByLabel('Lenght')).toHaveValue('5');

     await page.getByLabel('Mass').click();
     await page.getByLabel('Mass').fill('-10');
     await expect(page.getByRole('main')).toContainText('The value must be at least (5).');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByRole('main')).toContainText('The value must be at least (5).');
     await page.getByLabel('Mass').click();
     await page.getByLabel('Mass').fill('100000');
     await expect(page.getByRole('main')).toContainText('The value cannot exceed (125.5).');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByRole('main')).toContainText('The value cannot exceed (125.5).');
     await page.getByLabel('Mass').click();
     await page.getByLabel('Mass').fill('10');
     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*update$/);
     await expect(page.getByLabel('Mass')).toHaveValue('10');

     await expect(page.getByLabel('Diameter')).toHaveValue('125.5');
     await expect(page.getByLabel('Lenght')).toHaveValue('5');
     await expect(page.getByLabel('Mass')).toHaveValue('10');
    });

});
