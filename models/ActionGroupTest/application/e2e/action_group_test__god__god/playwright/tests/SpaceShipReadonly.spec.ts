import { test, expect, Page, Locator } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker, HelpersModule, pl, tr } from '@faker-js/faker';
import { assertRows, fillPrimitiveField, formatNumber, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from '../helpers/utils';
import { ReadOnlyTestCrewTransferCrewTransfer_Form, ReadOnlyTestCrewTransferCrewTransfer_Table, ReadOnlyTestEngineTransferEngineTransfer_Form, ReadOnlyTestEngineTransferEngineTransfer_Table, ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Form, ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Table, ReadOnlyTestSpaceShipTransferSpaceShipTransfer_View_Edit } from '../helpers/visualElementIds/VisualElementIds';

const SS_F = ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Form.spaceShipTransfer_Form;
const SS_F_ACTIONS = ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Form.actions;
const SS_V = ReadOnlyTestSpaceShipTransferSpaceShipTransfer_View_Edit.spaceShipTransfer_View_Edit;
const SS_V_ACTIONS = ReadOnlyTestSpaceShipTransferSpaceShipTransfer_View_Edit.actions;
const ENG_T = ReadOnlyTestEngineTransferEngineTransfer_Table;
const CREW_T = ReadOnlyTestCrewTransferCrewTransfer_Table;

test.describe('Test the requiredBy, enabledBy features', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, spaceShipName : string, crewName :  string, engineName : string): Promise<void> => {
          await apiHelper.gotoWithWait(page);

          await page.getByRole('button', { name: '󰀎 Crews' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ReadOnlyTestCrewTransferCrewTransfer_Table.crewTransfer_Table.crewTransfer_Table.toolbarActions.create.id), /.*template$/);
          await page.getByTestId(ReadOnlyTestCrewTransferCrewTransfer_Form.crewTransfer_Form.crewName.id).locator('input').click();
          await page.getByTestId(ReadOnlyTestCrewTransferCrewTransfer_Form.crewTransfer_Form.crewName.id).locator('input').fill(crewName);
          await page.waitForTimeout(800); // F16
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ReadOnlyTestCrewTransferCrewTransfer_Form.actions.create.id), /.*create$/);

          await page.getByRole('button', { name: '󱓞 Engines' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ReadOnlyTestEngineTransferEngineTransfer_Table.engineTransfer_Table.engineTransfer_Table.toolbarActions.create.id), /.*template$/);
          await page.getByTestId(ReadOnlyTestEngineTransferEngineTransfer_Form.engineTransfer_Form.name.id).locator('input').fill(engineName);
          await page.waitForTimeout(800); // F16
          await page.getByTestId(ReadOnlyTestEngineTransferEngineTransfer_Form.engineTransfer_Form.enginePerformance.id).locator('input').click();
          await page.getByTestId(ReadOnlyTestEngineTransferEngineTransfer_Form.engineTransfer_Form.enginePerformance.id).locator('input').fill('242');
          await page.waitForTimeout(800); // F16
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ReadOnlyTestEngineTransferEngineTransfer_Form.actions.create.id), /.*create$/);


          await page.getByRole('button', { name: '󰑣 Spaceships' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Table.spaceShipTransfer_Table.spaceShipTransfer_Table.toolbarActions.create.id), /.*template$/);
          const _diam = page.getByTestId(SS_F.attributes.diameter.id).locator('input');
          await _diam.click(); await _diam.fill('123');
          await page.waitForTimeout(800); // F16
          const _len = page.getByTestId(SS_F.attributes.lenght.id).locator('input');
          await _len.click(); await _len.fill('123');
          await page.waitForTimeout(800); // F16
          const _mass = page.getByTestId(SS_F.attributes.mass.id).locator('input');
          await _mass.click(); await _mass.fill('123');
          await page.waitForTimeout(800); // F16
          // MUI v8 DatePicker no longer exposes a placeholder — drive it via the modeled label.
          // Picker expects MM/DD/YYYY hh:mm:ss; format the faker date accordingly.
          const firstTrip = faker.date.between({from: '2025-03-10', to: '2025.05.10'});
          const pad = (n: number) => n.toString().padStart(2, '0');
          const firstTripValue = `${pad(firstTrip.getMonth() + 1)}/${pad(firstTrip.getDate())}/${firstTrip.getFullYear()} ${pad(firstTrip.getHours())}:${pad(firstTrip.getMinutes())}:${pad(firstTrip.getSeconds())}`;
          await fillPrimitiveField(page, 'FirstTrip', firstTripValue);
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          const _name = page.getByTestId(SS_F.attributes.name.id).locator('input');
          await _name.click(); await _name.fill(spaceShipName);
          await page.waitForTimeout(800); // F16


          await expect(page.getByTestId(SS_F.relations.engine.id).locator('input')).toBeDisabled();
          await expect(page.getByTestId(SS_F.relations.crew.id).locator('input')).toBeDisabled();

          await page.getByTestId(SS_F.attributes.updateCrew.id).locator('input').check();
          await page.getByTestId(SS_F.attributes.updateEngine.id).locator('input').check();
          await page.waitForTimeout(300);

          await expect(page.getByTestId(SS_F.relations.engine.id).locator('input')).toBeEnabled();
          await expect(page.getByTestId(SS_F.relations.crew.id).locator('input')).toBeEnabled();

          await page.getByRole('button', { name: '󰌷' }).first().click();
          
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Like', value: engineName, type: 'text' },
          ]);
          
          await page.getByRole('gridcell', { name: engineName }).click();
          await page.getByTestId(ENG_T.actions.set.id).click();
          await page.waitForTimeout(300);

          await page.getByRole('button', { name: '󰌷' }).first().click();


          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'CrewName', startOption: 'Like', option: 'Like', value: crewName, type: 'text' },
          ]);
          
          await page.getByRole('gridcell', { name: crewName }).click();
          await page.getByTestId(CREW_T.actions.set.id).click();


          await page.getByTestId(SS_F.attributes.updateCrew.id).locator('input').uncheck();
          await page.getByTestId(SS_F.attributes.updateEngine.id).locator('input').uncheck();


          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(SS_F_ACTIONS.create.id), /.*create$/);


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
     await page.getByTestId(ReadOnlyTestCrewTransferCrewTransfer_Table.crewTransfer_Table.crewTransfer_Table.toolbarActions.create.id).click();
     await page.getByTestId(ReadOnlyTestCrewTransferCrewTransfer_Form.crewTransfer_Form.crewName.id).locator('input').click();
     await page.getByTestId(ReadOnlyTestCrewTransferCrewTransfer_Form.crewTransfer_Form.crewName.id).locator('input').fill(crewName);
     await page.waitForTimeout(800); // F16
     await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ReadOnlyTestCrewTransferCrewTransfer_Form.actions.create.id), /.*create$/);

     await page.getByRole('button', { name: '󱓞 Engines' }).click();
     await page.getByTestId(ReadOnlyTestEngineTransferEngineTransfer_Table.engineTransfer_Table.engineTransfer_Table.toolbarActions.create.id).click();
     await page.getByTestId(ReadOnlyTestEngineTransferEngineTransfer_Form.engineTransfer_Form.name.id).locator('input').fill(engineName);
     await page.waitForTimeout(800); // F16
     await page.getByTestId(ReadOnlyTestEngineTransferEngineTransfer_Form.engineTransfer_Form.enginePerformance.id).locator('input').click();
     await page.getByTestId(ReadOnlyTestEngineTransferEngineTransfer_Form.engineTransfer_Form.enginePerformance.id).locator('input').fill('242');
     await page.waitForTimeout(800); // F16
     await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ReadOnlyTestEngineTransferEngineTransfer_Form.actions.create.id), /.*create$/);

     await page.getByRole('button', { name: '󰑣 Spaceships' }).click();
     await page.getByTestId(ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Table.spaceShipTransfer_Table.spaceShipTransfer_Table.toolbarActions.create.id).click();
     await page.getByTestId(SS_F.attributes.name.id).locator('input').fill('');
     await page.waitForTimeout(800); // F16
     await page.getByTestId(SS_F.attributes.requiredName.id).locator('input').click();
     await page.getByTestId(SS_F.attributes.requiredCrew.id).locator('input').click();
     await page.getByTestId(SS_F.attributes.updateEngine.id).locator('input').click();
     await page.getByTestId(SS_F.attributes.updateCrew.id).locator('input').click();
     await page.waitForTimeout(200);
     await page.getByTestId(SS_F_ACTIONS.create.id).click();

     await expect(page.getByText('Missing required attribute.').nth(0)).toBeVisible();
     await expect(page.getByText('Missing required attribute.').nth(1)).toBeVisible();

     const _ssName = page.getByTestId(SS_F.attributes.name.id).locator('input');
     await _ssName.click();
     await _ssName.fill(spaceShipName);
     await page.waitForTimeout(800); // F16

     await page.getByRole('button', { name: '󰌷' }).first().click();
          
     await openAddAndApplyFilters(page, apiHelper, [
          { attributeName: 'Name', startOption: 'Like', option: 'Like', value: engineName, type: 'text' },
     ]);
     
     await page.getByRole('gridcell', { name: engineName }).click();
     await page.getByTestId(ENG_T.actions.set.id).click();
     await page.waitForTimeout(300);

     await page.getByRole('button', { name: '󰌷' }).first().click();


     await openAddAndApplyFilters(page, apiHelper, [
          { attributeName: 'CrewName', startOption: 'Like', option: 'Like', value: crewName, type: 'text' },
     ]);
     
     await page.getByRole('gridcell', { name: crewName }).click();
     await page.getByTestId(CREW_T.actions.set.id).click();
     await page.getByTestId(SS_F_ACTIONS.create.id).click();
     
   });

   test('Space Ship (RequiredBy field and relation) on View Page', async ({ page }) => {
     const spaceShipName = TEST_DATA_PREFIX + faker.string.alpha(10);
     const crewName = TEST_DATA_PREFIX + faker.string.alpha(10);
     const engineName =  TEST_DATA_PREFIX + faker.string.alpha(10);

     await apiHelper.gotoWithWait(page);

     await prepareTest(page, spaceShipName, crewName, engineName);

     await page.getByRole('gridcell', { name: spaceShipName, exact:true }).click();

     await page.getByTestId(SS_V.attributes.updateEngine.id).locator('input').click();
     await page.getByTestId(SS_V.attributes.updateCrew.id).locator('input').click();
     await page.getByTestId(SS_V.attributes.requiredName.id).locator('input').click();
     await page.getByTestId(SS_V.attributes.requiredCrew.id).locator('input').click();

     const _ssvName1 = page.getByTestId(SS_V.attributes.name.id).locator('input');
     await _ssvName1.click();
     await _ssvName1.fill('');
     await page.waitForTimeout(800); // F16
     await page.getByTestId(SS_V_ACTIONS.update.id).click();
     await expect(page.getByText('Missing required attribute.')).toBeVisible();
     await page.getByTestId(SS_V.attributes.name.id).locator('input').click();
     await page.getByTestId(SS_V.attributes.name.id).locator('input').fill(spaceShipName);
     await page.waitForTimeout(800); // F16
     await page.getByTestId(SS_V_ACTIONS.update.id).click();

     await expect(page.getByTestId(SS_V.attributes.name.id).locator('input')).toHaveValue(spaceShipName);

     await page.getByRole('button', { name: '󰅀' }).first().click();
     await expect(page.getByTestId('crew-menu')).toHaveCount(1);

     await page.getByTestId(SS_V.attributes.requiredCrew.id).locator('input').click();
     await page.getByRole('button', { name: '󰅀' }).first().click();
     await expect(page.getByTestId('crew-menu').locator('div')).toHaveCount(3);


     await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();
     await page.getByTestId(SS_V_ACTIONS.update.id).click();

     await expect(page.getByLabel(/^Crew/)).toBeEmpty();

     await page.getByTestId(SS_V.attributes.requiredCrew.id).locator('input').click();
     await page.waitForTimeout(200);
     await page.getByTestId(SS_V_ACTIONS.update.id).click();
     await expect(page.getByText('Missing required attribute.')).toBeVisible();

     await _ssvName1.click();
     await _ssvName1.fill('');
     await page.waitForTimeout(800); // F16
     await page.getByTestId(SS_V_ACTIONS.update.id).click();
     await expect(page.getByText('Missing required attribute.').nth(0)).toBeVisible();
     await expect(page.getByText('Missing required attribute.').nth(1)).toBeVisible();

     await page.getByTestId(SS_V.attributes.name.id).locator('input').click();
     await page.getByTestId(SS_V.attributes.name.id).locator('input').fill(spaceShipName);
     await page.waitForTimeout(800); // F16
     await page.getByRole('button', { name: '󰌷' }).click();
     
     await openAddAndApplyFilters(page, apiHelper, [
          { attributeName: 'CrewName', startOption: 'Like', option: 'Like', value: crewName, type: 'text' },
     ]);

     await page.getByRole('gridcell', { name: crewName }).click();

     await page.getByTestId(CREW_T.actions.set.id).click();
     await page.getByTestId(SS_V_ACTIONS.update.id).click();

   });

   test('Space Ship (Read-only relations (relations and relation-actions are disabled))', async ({ page }) => {
          const spaceShipName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const crewName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const engineName =  TEST_DATA_PREFIX + faker.string.alpha(10);

          await prepareTest(page, spaceShipName, crewName, engineName);

          await page.getByRole('gridcell', { name: spaceShipName, exact:true }).click(); 

          await expect(page.getByTestId(SS_V.attributes.updateCrew.id).locator('input')).not.toBeChecked();
          await expect(page.getByTestId(SS_V.attributes.updateEngine.id).locator('input')).not.toBeChecked();
          await expect(page.getByTestId(SS_V.relations.crew.id).locator('input')).toBeDisabled();
          await expect(page.getByTestId(SS_V.relations.engine.id).locator('input')).toBeDisabled();

          // Edit mode
          await page.getByTestId(SS_V.attributes.updateCrew.id).locator('input').check();
          await page.getByTestId(SS_V.attributes.updateEngine.id).locator('input').check();

          await expect(page.getByTestId(SS_V.relations.crew.id).locator('input')).toBeEnabled();
          await expect(page.getByTestId(SS_V.relations.engine.id).locator('input')).toBeEnabled();

          // GO back to view mode
          await apiHelper.triggerAndWait(page, page.getByTestId(SS_V_ACTIONS.update.id));

          await expect(page.getByRole('button', { name: '󰈈' }).first()).toBeEnabled();
          await expect(page.getByRole('button', { name: '󰈈' }).nth(1)).toBeEnabled();

          await expect(page.getByRole('button', { name: '󰅀' }).first()).toBeEnabled();
          await expect(page.getByRole('button', { name: '󰅀' }).nth(1)).toBeEnabled();

          // Edit mode
          await page.getByTestId(SS_V.attributes.updateCrew.id).locator('input').uncheck();
          await page.getByTestId(SS_V.attributes.updateEngine.id).locator('input').uncheck();

          await expect(page.getByRole('button', { name: '󰈈' }).first()).toBeDisabled();
          await expect(page.getByRole('button', { name: '󰈈' }).nth(1)).toBeDisabled();

          await expect(page.getByRole('button', { name: '󰅀' }).first()).toBeDisabled();
          await expect(page.getByRole('button', { name: '󰅀' }).nth(1)).toBeDisabled();

          await apiHelper.triggerAndWait(page, page.getByTestId(SS_V_ACTIONS.update.id));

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
     await page.waitForTimeout(800); // F16
     // skipped test; Mission form Create kept label
     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);

     await page.getByLabel('Diameter').click();
     await page.getByLabel('Diameter').fill('4123');
     await page.waitForTimeout(800); // F16
     await page.getByLabel('Lenght').click();
     await page.getByLabel('Lenght').fill('1234');
     await page.waitForTimeout(800); // F16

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
     await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Table.spaceShipTransfer_Table.spaceShipTransfer_Table.toolbarActions.create.id), /.*template$/);
     await page.getByLabel('Name', { exact: true }).click();
     await page.getByLabel('Name', { exact: true }).fill(spaceShipName);
     await page.waitForTimeout(800); // F16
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
     await page.waitForTimeout(800); // F16
     await expect(page.getByLabel('SpaceShipTransfer Form')).toContainText('The value must be at least (5).');
     await diameterInput.click();
     await diameterInput.fill('1000');
     await page.waitForTimeout(800); // F16
     await expect(page.getByLabel('SpaceShipTransfer Form')).toContainText('The value cannot exceed (125.5).');
     await diameterInput.click();
     await diameterInput.fill('5');
     await page.waitForTimeout(800); // F16

     await lenghtInput.click();
     await lenghtInput.fill('4.99');
     await page.waitForTimeout(800); // F16
     await expect(page.getByTestId(Space_Ship_Transfer_Form.lenght.id)).toContainText('The value must be at least (5).');
     await lenghtInput.click();
     await lenghtInput.fill('125.51');
     await page.waitForTimeout(800); // F16
     await expect(page.getByTestId(Space_Ship_Transfer_Form.lenght.id)).toContainText('The value cannot exceed (125.5).');
     await lenghtInput.click();
     await lenghtInput.fill('125.5');
     await page.waitForTimeout(800); // F16

     await massInput.click();
     await massInput.fill('-2');
     await page.waitForTimeout(800); // F16
     await expect(page.getByTestId(Space_Ship_Transfer_Form.mass.id)).toContainText('The value must be at least (5).');
     await massInput.click();
     await massInput.fill('25000');
     await page.waitForTimeout(800); // F16
     await expect(page.getByTestId(Space_Ship_Transfer_Form.mass.id)).toContainText('The value cannot exceed (125.5).');
     await page.getByRole('button', { name: '󰆓 Create' }).click();
     await expect(page.getByTestId(Space_Ship_Transfer_Form.mass.id)).toContainText('The value cannot exceed (125.5).');
     await massInput.click();
     await massInput.fill('15');
     await page.waitForTimeout(800); // F16

     await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(SS_F_ACTIONS.create.id), /.*create$/);
     await openAddAndApplyFilters(page, apiHelper, [
          { attributeName: 'Name', startOption: 'Like', option: 'Like', value: spaceShipName, type: 'text' },
     ]);

     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: spaceShipName, exact: true }), /.*get$/);
     await expect(diameterInput).toHaveValue('5');
     await expect(lenghtInput).toHaveValue('125.5');
     await expect(massInput).toHaveValue('15');

     await diameterInput.click();
     await diameterInput.fill('7');
     await page.waitForTimeout(800); // F16
     await lenghtInput.click();
     await lenghtInput.fill('8');
     await page.waitForTimeout(800); // F16
     await massInput.click();
     await massInput.fill('9');
     await page.waitForTimeout(800); // F16
     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*update$/);

     await expect(diameterInput).toHaveValue('7');
     await expect(lenghtInput).toHaveValue('8');
     await expect(massInput).toHaveValue('9');

     await diameterInput.click();
     await diameterInput.fill('2');
     await page.waitForTimeout(800); // F16
     await expect(page.getByRole('main')).toContainText('The value must be at least (5).');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByRole('main')).toContainText('The value must be at least (5).');
     await diameterInput.click();
     await diameterInput.fill('2225');
     await page.waitForTimeout(800); // F16
     await expect(page.getByRole('main')).toContainText('The value cannot exceed (125.5).');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByRole('main')).toContainText('The value cannot exceed (125.5).');
     await diameterInput.click();
     await diameterInput.fill('125.5');
     await page.waitForTimeout(800); // F16
     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*update$/);
     await expect(diameterInput).toHaveValue('125.5');

     await lenghtInput.click();
     await lenghtInput.fill('4.99');
     await page.waitForTimeout(800); // F16
     await expect(page.getByRole('main')).toContainText('The value must be at least (5).');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByRole('main')).toContainText('The value must be at least (5).');
     await lenghtInput.click();
     await lenghtInput.fill('125.51');
     await page.waitForTimeout(800); // F16
     await expect(page.getByRole('main')).toContainText('The value cannot exceed (125.5).');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByRole('main')).toContainText('The value cannot exceed (125.5).');
     await lenghtInput.click();
     await lenghtInput.fill('5');
     await page.waitForTimeout(800); // F16
     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*update$/);
     await expect(lenghtInput).toHaveValue('5');

     await massInput.click();
     await massInput.fill('-10');
     await page.waitForTimeout(800); // F16
     await expect(page.getByRole('main')).toContainText('The value must be at least (5).');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByRole('main')).toContainText('The value must be at least (5).');
     await massInput.click();
     await massInput.fill('100000');
     await page.waitForTimeout(800); // F16
     await expect(page.getByRole('main')).toContainText('The value cannot exceed (125.5).');
     await page.getByRole('button', { name: '󰆓 Update' }).click();
     await expect(page.getByRole('main')).toContainText('The value cannot exceed (125.5).');
     await massInput.click();
     await massInput.fill('10');
     await page.waitForTimeout(800); // F16
     await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*update$/);
     await expect(massInput).toHaveValue('10');

     await expect(diameterInput).toHaveValue('125.5');
     await expect(lenghtInput).toHaveValue('5');
     await expect(massInput).toHaveValue('10');
    });

});
