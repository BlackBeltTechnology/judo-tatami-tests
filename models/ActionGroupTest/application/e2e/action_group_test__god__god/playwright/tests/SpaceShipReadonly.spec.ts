import { test, expect, Page, Locator } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker, HelpersModule, pl, tr } from '@faker-js/faker';
import { assertRows, fillPrimitiveField, formatNumber, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from '../helpers/utils';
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
          // MUI v8 DatePicker no longer exposes a placeholder — drive it via the modeled label.
          // Picker expects MM/DD/YYYY hh:mm:ss; format the faker date accordingly.
          const firstTrip = faker.date.between({from: '2025-03-10', to: '2025.05.10'});
          const pad = (n: number) => n.toString().padStart(2, '0');
          const firstTripValue = `${pad(firstTrip.getMonth() + 1)}/${pad(firstTrip.getDate())}/${firstTrip.getFullYear()} ${pad(firstTrip.getHours())}:${pad(firstTrip.getMinutes())}:${pad(firstTrip.getSeconds())}`;
          await fillPrimitiveField(page, 'FirstTrip', firstTripValue);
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

     // The dialog and the View page both contain a tabular reference field whose DataGrid
     // header buttons share the labels "Diameter / Lenght / Mass column menu".
     // page.getByLabel(...) without scoping matches both the form input and the column-menu
     // button (strict-mode violation), so we restrict to input/textarea — same approach used
     // by helpers/utils.ts fillPrimitiveField.
     const diameterInput = page.getByLabel('Diameter').and(page.locator('input, textarea'));
     const lenghtInput = page.getByLabel('Lenght').and(page.locator('input, textarea'));
     const massInput = page.getByLabel('Mass').and(page.locator('input, textarea'));

     await diameterInput.click();
     await diameterInput.fill('1');
     await expect(page.getByLabel('SpaceShipTransfer Form')).toContainText('The value must be at least (5).');
     await diameterInput.click();
     await diameterInput.fill('1000');
     await expect(page.getByLabel('SpaceShipTransfer Form')).toContainText('The value cannot exceed (125.5).');
     await diameterInput.click();
     await diameterInput.fill('5');

     await lenghtInput.click();
     await lenghtInput.fill('4.99');
     await expect(page.getByTestId(Space_Ship_Transfer_Form.lenght.id)).toContainText('The value must be at least (5).');
     await lenghtInput.click();
     await lenghtInput.fill('125.51');
     await expect(page.getByTestId(Space_Ship_Transfer_Form.lenght.id)).toContainText('The value cannot exceed (125.5).');
     await lenghtInput.click();
     await lenghtInput.fill('125.5');

     await massInput.click();
     await massInput.fill('-2');
     await expect(page.getByTestId(Space_Ship_Transfer_Form.mass.id)).toContainText('The value must be at least (5).');
     await massInput.click();
     await massInput.fill('25000');
     await expect(page.getByTestId(Space_Ship_Transfer_Form.mass.id)).toContainText('The value cannot exceed (125.5).');
     await page.getByRole('button', { name: '󰆓 Create' }).click();
     await expect(page.getByTestId(Space_Ship_Transfer_Form.mass.id)).toContainText('The value cannot exceed (125.5).');
     await massInput.click();
     await massInput.fill('15');

     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);
     await openAddAndApplyFilters(page, apiHelper, [
          { attributeName: 'Name', startOption: 'Like', option: 'Like', value: spaceShipName, type: 'text' },
     ]);

     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: spaceShipName, exact: true }), /.*get$/);
     await expect(diameterInput).toHaveValue('5');
     await expect(lenghtInput).toHaveValue('125.5');
     await expect(massInput).toHaveValue('15');

     await diameterInput.click();
     await diameterInput.fill('7');
     await lenghtInput.click();
     await lenghtInput.fill('8');
     await massInput.click();
     await massInput.fill('9');
     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*update$/);

     await expect(diameterInput).toHaveValue('7');
     await expect(lenghtInput).toHaveValue('8');
     await expect(massInput).toHaveValue('9');

     await diameterInput.click();
     await diameterInput.fill('2');
     await expect(page.getByRole('main')).toContainText('The value must be at least (5).');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByRole('main')).toContainText('The value must be at least (5).');
     await diameterInput.click();
     await diameterInput.fill('2225');
     await expect(page.getByRole('main')).toContainText('The value cannot exceed (125.5).');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByRole('main')).toContainText('The value cannot exceed (125.5).');
     await diameterInput.click();
     await diameterInput.fill('125.5');
     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*update$/);
     await expect(diameterInput).toHaveValue('125.5');

     await lenghtInput.click();
     await lenghtInput.fill('4.99');
     await expect(page.getByRole('main')).toContainText('The value must be at least (5).');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByRole('main')).toContainText('The value must be at least (5).');
     await lenghtInput.click();
     await lenghtInput.fill('125.51');
     await expect(page.getByRole('main')).toContainText('The value cannot exceed (125.5).');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByRole('main')).toContainText('The value cannot exceed (125.5).');
     await lenghtInput.click();
     await lenghtInput.fill('5');
     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*update$/);
     await expect(lenghtInput).toHaveValue('5');

     await massInput.click();
     await massInput.fill('-10');
     await expect(page.getByRole('main')).toContainText('The value must be at least (5).');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByRole('main')).toContainText('The value must be at least (5).');
     await massInput.click();
     await massInput.fill('100000');
     await expect(page.getByRole('main')).toContainText('The value cannot exceed (125.5).');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByRole('main')).toContainText('The value cannot exceed (125.5).');
     await massInput.click();
     await massInput.fill('10');
     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*update$/);
     await expect(massInput).toHaveValue('10');

     await expect(diameterInput).toHaveValue('125.5');
     await expect(lenghtInput).toHaveValue('5');
     await expect(massInput).toHaveValue('10');
    });

});
