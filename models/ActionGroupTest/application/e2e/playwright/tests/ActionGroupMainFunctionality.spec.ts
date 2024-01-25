import { test, expect } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';

test.describe('Test the main functions on ActionGroupTest', () => {
     const tableHelper : TableHelper = new TableHelper();
     const apiHelper : ApiHelper = new ApiHelper();

     test.setTimeout(90000)

     test.skip('Test the main functions on ActionGroupTest', async ({ page }) => {

          let galaxyName = "T00_TestGalaxy"

          // Before the test
          try {
               await page.goto('');
               await page.getByRole('button', { name: '󰝵 Galaxies' }).click();

               await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
               await page.getByRole('button', { name: 'Add new filter' }).click();
               await page.getByRole('menuitem', { name: 'Name' }).click();
               await page.getByRole('textbox', { name: 'Name' }).click();
               await page.getByRole('textbox', { name: 'Name' }).fill(galaxyName);
               await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: 'Apply (1)' }));

               await page.getByLabel('Select all rows').check();
               await page.getByRole('button', { name: '󰗨 Delete' }).click();
               await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
               await expect(page.getByRole('paragraph')).toContainText('100%');
               await page.getByRole('button', { name: 'Close', exact: true }).click();
          }
          catch (error) {
          }

          try {
               await page.goto('');
               await page.getByRole('button', { name: '󱗃 Creatures' }).click();
               await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
               await page.getByRole('button', { name: 'Add new filter' }).click();
               await page.getByRole('menuitem', { name: 'Name' }).click();
               await page.getByLabel('like').click();
               await page.getByRole('option', { name: 'matches' }).click();
               await page.getByRole('textbox', { name: 'Name' }).click();
               await page.getByRole('textbox', { name: 'Name' }).fill('^Creature.*');
               await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: 'Apply (1)' }));

               await page.getByLabel('Select all rows').check();
               await page.getByRole('button', { name: '󰗨 Delete' }).first().click();
               await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
               await expect(page.getByRole('paragraph')).toContainText('100%');
               await page.getByRole('button', { name: 'Close', exact: true }).click();
          }
          catch (error) {   
          }

          //Create TestGalaxy on Galaxies Access Table page
          await page.goto('');
          await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
          
          await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
          await page.getByRole('button', { name: 'Clear all' }).click();
          await page.getByRole('button', { name: 'Apply (0)' }).click();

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
     

          //Filter the created TestGalaxy (Access Table page : Filter)
          await page.goto('');
          await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
          await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
          await page.getByRole('button', { name: 'Add new filter' }).click();
          await page.getByRole('menu').getByText('Name').click();
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(galaxyName);
          await page.getByRole('button', { name: 'Apply (1)' }).click();
          await expect(tableHelper.getRows(page)).toHaveCount(1);

          const firstRow = tableHelper.getRow(page, 1);
          await expect(tableHelper.getCell(firstRow, "name")).toContainText(galaxyName);

          await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
          await page.getByRole('button', { name: 'Clear all' }).click();
          await page.getByRole('button', { name: 'Apply (0)' }).click();

          //Check the created TestGalaxy attributes and relations (Access View page)
          await page.goto('');
          await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
          await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
          await page.getByRole('button', { name: 'Add new filter' }).click();
          await page.getByRole('menu').getByText('Name').click();
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(galaxyName);
          await page.getByRole('button', { name: 'Apply (1)' }).click();
          await page.getByRole('cell', { name: galaxyName }).click();

          await expect(page.getByLabel('Constellation *')).toHaveValue('Aries');
          await expect(page.getByLabel('Magnitude')).toHaveValue('2.34');
          await expect(page.getByLabel('Naked Eye')).toBeChecked();
          await expect(page.getByLabel('Real')).toBeChecked();
          await expect(page.getByLabel('Origin Of Name')).toHaveValue('Origin...');
          await expect(page.getByPlaceholder('MM/DD/YYYY hh:mm:ss')).toHaveValue('11/05/2024 12:12:12');

          await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
          await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
          await page.getByRole('button', { name: 'Clear all' }).click();
          await page.getByRole('button', { name: 'Apply (0)' }).click();


          //Modify the created TestGalaxy (Access View page : Update)
          await page.goto('');
          await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
          await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
          await page.locator('div').filter({ hasText: /^Add new filter$/ }).nth(3).click();
          await page.getByRole('menu').getByText('Name').click();
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(galaxyName);
          await page.getByRole('button', { name: 'Apply (1)' }).click();
          await page.getByRole('cell', { name: galaxyName }).click();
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
          await page.getByRole('button', { name: '󰆓 Save' }).click();
          await page.getByLabel('Constellation *').click();
          await expect(page.getByLabel('Constellation *')).toHaveValue('Aries1');
          await expect(page.getByLabel('Magnitude')).toHaveValue('');
          await expect(page.getByLabel('Naked Eye')).not.toBeChecked();
          await expect(page.getByLabel('Real')).not.toBeChecked();
          await expect(page.getByLabel('Origin Of Name')).toHaveValue('Origin of');
          await expect(page.getByPlaceholder('MM/DD/YYYY hh:mm:ss')).toHaveValue('11/04/2024 11:11:11');

          await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
          await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
          await page.getByRole('button', { name: 'Clear all' }).click();
          await page.getByRole('button', { name: 'Apply (0)' }).click();
     
          //Astronomer (Single Aggregation Association actions on Access View page)
          await page.goto('');
          await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
          await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
          await page.getByRole('button', { name: 'Add new filter' }).click();
          await page.getByRole('menu').getByText('Name').click();
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(galaxyName + '1');
          await page.getByRole('button', { name: 'Apply (1)' }).click();
          await page.getByText(galaxyName + '1').click();
          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toHaveValue('Max Tegmark');
          await page.getByRole('button', { name: '󰅀', exact: true }).click();
          await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();
          await page.getByRole('button', { name: '󰆓 Save' }).click();
          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toBeEmpty();

          try {
               await apiHelper.waitJudoRequest(page, page.getByLabel('Astronomer'));
               await expect(await page.getByRole('option').allInnerTexts()).toHaveLength(8);
               await page.getByRole('option', { name: 'TestAstronomer' }).click();
               await apiHelper.waitJudoRequestWithSpecificRegex(page, page.getByRole('button', { name: '󰆓 Save' }), /.*get$/);
               await page.getByRole('button', { name: '󰅀', exact: true }).click();
               await page.getByRole('menuitem', { name: '󰆴 Delete element' }).click();
               await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: 'Yes' }));
          }
          catch (error) {
          }

          await page.getByRole('button', { name: '󱪝', exact: true }).click();
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill('TestAstronomer');
          await page.getByPlaceholder('MM/DD/YYYY', { exact: true }).click();
          await page.getByPlaceholder('MM/DD/YYYY', { exact: true }).fill('11/11/1998');
          await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: '󰆓 Create' }));
          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toHaveValue('TestAstronomer');
          await page.getByRole('button', { name: '󰅀', exact: true }).click();
          await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();
          await apiHelper.waitJudoRequestWithSpecificRegex(page, page.getByRole('button', { name: '󰆓 Save' }), /.*get$/);
          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toBeEmpty();
          await page.getByLabel('Astronomer').click();
          await page.getByRole('option', { name: 'TestAstronomer' }).click();
          await apiHelper.waitJudoRequestWithSpecificRegex(page, page.getByRole('button', { name: '󰆓 Save' }), /.*get$/);
          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toHaveValue('TestAstronomer');
          await page.getByRole('button', { name: '󰅀', exact: true }).click();
          await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();
          await apiHelper.waitJudoRequestWithSpecificRegex(page, page.getByRole('button', { name: '󰆓 Save' }), /.*get$/);
          await expect(page.getByLabel('Astronomer')).toBeEmpty();
          await page.getByLabel('Astronomer').click();
          await page.getByRole('option', { name: 'TestAstronomer' }).click();
          await apiHelper.waitJudoRequestWithSpecificRegex(page, page.getByRole('button', { name: '󰆓 Save' }), /.*get$/);
          await expect(page.getByRole('combobox', { name: 'Astronomer' })).toHaveValue('TestAstronomer');

          await apiHelper.waitJudoRequestWithSpecificRegex(page, page.getByRole('button', { name: '󰈈' }), /.*get$/);
          await page.getByLabel('Name *').click();
          await page.getByLabel('Name *').fill('TestAstronomer1');
          await page.getByPlaceholder('MM/DD/YYYY').click();
          await page.getByPlaceholder('MM/DD/YYYY').fill('12/12/1999');
          await apiHelper.waitJudoRequestWithSpecificRegex(page, page.getByRole('button', { name: '󰆓 Save' }), /.*get$/);
          await expect(page.getByLabel('Name *')).toHaveValue('TestAstronomer1');
          await expect(page.getByPlaceholder('MM/DD/YYYY')).toHaveValue('12/12/1999');
          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await page.getByRole('button', { name: '󰅀', exact: true }).click();
          await page.getByRole('menuitem', { name: '󰆴 Delete element' }).click();
          await page.getByRole('button', { name: 'Yes' }).click();
          await expect(page.getByLabel('Astronomer')).toBeEmpty();

          await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
          await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
          await page.getByRole('button', { name: 'Clear all' }).click();
          await page.getByRole('button', { name: 'Apply (0)' }).click();
     

          //Create Matter operations (Operation with unmapped transfer object input)
          await page.goto('');
          await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
          await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
          await page.getByRole('button', { name: 'Add new filter' }).click();
          await page.getByRole('menu').getByText('Name').click();
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(galaxyName);
          await page.getByRole('button', { name: 'Apply (1)' }).click();
          await page.getByText(galaxyName + '1').click();
          await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
          await page.getByRole('menuitem', { name: '󰅂 Create Dark Matter' }).click();
          await page.getByLabel('Mass').fill('420');
          await page.getByLabel('ShortNote').click();
          await page.getByLabel('ShortNote').fill('dark');
          await page.getByRole('button', { name: '󰅂 Submit' }).click();
          await expect(page.getByLabel('Dark Matter')).toHaveValue('420');
          await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
          await page.getByRole('menuitem', { name: '󰅂 Create Intergalactic Dust' }).click();
          await page.getByLabel('Mass').click();
          await page.getByLabel('Mass').fill('420');
          await page.getByLabel('ShortNote').click();
          await page.getByLabel('ShortNote').fill('interGal');
          await page.getByRole('button', { name: '󰅂 Submit' }).click();
          await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
          await page.getByRole('menuitem', { name: '󰅂 Create Interstellar Medium' }).click();
          await expect(page.getByLabel('Intergalactic Dust')).toHaveValue('420');
          await page.getByLabel('Mass').click();
          await page.getByLabel('Mass').fill('420');
          await page.getByLabel('ShortNote').click();
          await page.getByLabel('ShortNote').fill('interStel');
          await page.getByRole('button', { name: '󰅂 Submit' }).click();
          await expect(page.getByLabel('Interstellar Medium')).toHaveValue('420');
          await page.getByRole('button', { name: 'Matter 󰁔' }).click();
          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('button', { name: 'Matter 󰁔' }).click();
          await page.getByRole('row', { name: 'Select row interstellarMedium' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󰌸 Remove' }).first().click();
          await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
          await expect(page.getByRole('paragraph')).toContainText('100%');
          await page.getByRole('button', { name: 'Close', exact: true }).click();
          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await expect(page.getByLabel('Interstellar Medium')).toBeEmpty();
          await page.getByRole('button', { name: '󰻉 Matter' }).click();
          await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
          await page.getByRole('button', { name: 'Add new filter' }).click();
          await page.getByRole('menu').getByText('mass').click();
          await page.getByRole('spinbutton', { name: 'mass' }).click();
          await page.getByRole('spinbutton', { name: 'mass' }).fill('420');
          await page.getByRole('button', { name: 'Apply (1)' }).click();
          await expect(tableHelper.getRows(page)).toHaveCount(3);

          await page.getByLabel('Select all rows').check();
          await page.getByRole('button', { name: '󰗨 Delete' }).first().click();
          await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
          await expect(page.getByRole('paragraph')).toContainText('100%');
          await page.getByRole('button', { name: 'Close', exact: true }).click();
          await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
          await page.getByRole('cell', { name: galaxyName + '1' }).click();
          await expect(page.getByLabel('Dark Matter')).toBeEmpty();
          await expect(page.getByLabel('Intergalactic Dust')).toBeEmpty();
          await expect(page.getByLabel('Interstellar Medium')).toBeEmpty();

          await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
          await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
          await page.getByRole('button', { name: 'Clear all' }).click();
          await page.getByRole('button', { name: 'Apply (0)' }).click();
     

          //Create Star, create Planet (Collection Aggregation Composition)
          await page.goto('');
          await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
          await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
          await page.getByRole('button', { name: 'Add new filter' }).click();
          await page.getByRole('menu').getByText('Name').click();
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(galaxyName + '1');
          await page.getByRole('button', { name: 'Apply (1)' }).click();
          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await page.getByText(galaxyName + '1').click();
          await page.getByRole('button', { name: '󱪝 Create' }).click();
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill('TestStar');
          await page.getByRole('button', { name: '󰆓 Create' }).click();
          await expect(tableHelper.getRows(page)).toHaveCount(1);
          const firstRowStar = tableHelper.getRow(page, 1);
          await expect(tableHelper.getCell(firstRowStar, "name")).toContainText('TestStar');
          await page.getByText('TestStar').click();
          await page.getByRole('button', { name: '󱪝 Create' }).click();
          await page.getByRole('textbox').fill('TestPlanet');
          await page.getByRole('button', { name: '󰆓 Create' }).click();
          await expect(tableHelper.getRows(page)).toHaveCount(1);
          const firstRowPlanet = tableHelper.getRow(page, 1);
          await expect(tableHelper.getCell(firstRowPlanet, "name")).toContainText('TestPlanet');

          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
          await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
          await page.getByRole('button', { name: 'Clear all' }).click();
          await page.getByRole('button', { name: 'Apply (0)' }).click();
     

          //TestPlanet operations
          await page.goto('');
          await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
          await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
          await page.getByRole('button', { name: 'Add new filter' }).click();
          await page.getByRole('menu').getByText('Name').click();
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(galaxyName);
          await page.getByRole('button', { name: 'Apply (1)' }).click();
          await page.getByText(galaxyName + '1').click();
          await page.getByText('TestStar').click();
          await page.getByRole('cell', { name: 'TestPlanet' }).click();
          await page.getByRole('button', { name: '󰖕 Create Life' }).click();
          await page.getByRole('button', { name: '󰼱 Destroy Life' }).click();
          await page.getByRole('button', { name: '󰖕 Create Life' }).click();
          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();
          await page.getByText('End War').click();
          await page.getByRole('button', { name: '󱗃 Create Creature' }).click();
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill('CreatureTest1');
          await page.getByLabel('Id *').click();
          await page.getByLabel('Id *').fill('100');
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await page.getByRole('row', { name: 'Select row burning bush 󰅙' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await page.getByRole('button', { name: '󱗃 Submit' }).click();
          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await page.getByRole('button', { name: '󱗃 Create Creature' }).click();
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill('CreatureTest2');
          await page.getByLabel('Id *').click();
          await page.getByLabel('Id *').fill('101');
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await page.getByRole('row', { name: 'Select row shooting star 󰅙' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await page.getByRole('button', { name: '󱗃 Submit' }).click();
          await expect(tableHelper.getRows(page)).toHaveCount(2);
          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();
          await page.getByRole('menuitem', { name: '󰖓 Punish Creature' }).click();
          await page.getByRole('row', { name: 'Select row CreatureTest1' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱓞 Submit' }).click();
          await page.getByRole('cell', { name: 'CreatureTest1' }).click();
          await expect(page.getByLabel('Punished')).toHaveValue('1');
          await expect(page.getByLabel('Rewarded')).toHaveValue('0');
          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();
          await page.getByRole('menuitem', { name: '󰙴 Reward Creature' }).click();
          await page.getByRole('row', { name: 'Select row CreatureTest2' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱓞 Submit' }).click();
          await page.getByRole('cell', { name: 'CreatureTest2' }).click();
          await expect(page.getByLabel('Rewarded')).toHaveValue('1');
          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('button', { name: '󰖚 Play God 󰅀' }).click();
          await page.getByRole('menuitem', { name: '󱜠 Send a Sign' }).click();
          await page.getByRole('row', { name: 'Select row ghost 2 󰗠' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱓞 Submit' }).click();
          await page.getByRole('row', { name: 'Select row CreatureTest1' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󰌸 Remove' }).first().click();
          await page.getByRole('button', { name: '󰆓 Save' }).click();
          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText('CreatureTest2');

          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await page.getByRole('row', { name: 'Select row CreatureTest1' }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󱫄 Add' }).click();
          await page.getByRole('button', { name: '󰆓 Save' }).click();
          await page.getByRole('cell', { name: 'CreatureTest1' }).click();
          await page.getByLabel('Name').click();
          await page.getByLabel('Name').fill('CreatureTest11');
          await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: '󰆓 Save' }));
          await expect(page.getByLabel('Name')).toHaveValue('CreatureTest11');
          await page.getByRole('button', { name: '󰁍 Back' }).click();

          await page.getByText('CreatureTest11').click();
          await page.getByRole('button', { name: '󱌹 HateGod' }).click();
          await expect(page.getByLabel('', { exact: true })).toContainText('I hate you, God!');
          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('button', { name: '󱍃 LoveGod' }).click();
          await expect(page.getByLabel('', { exact: true })).toContainText('I love you, God!');
          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('button', { name: '󱍋 TalkToGod' }).click();
          await page.getByLabel('Message').fill('Hello');
          await page.getByRole('button', { name: '󱍋 Submit' }).click();
          await page.getByRole('button', { name: '󰁍 Back' }).click();
          await page.getByRole('button', { name: '󰼱 Destroy Life' }).click();
          await expect(tableHelper.getRows(page)).toHaveCount(0);
          await page.getByRole('button', { name: '󰖕 Create Life' }).click();

          await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
          await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
          await page.getByRole('button', { name: 'Clear all' }).click();
          await page.getByRole('button', { name: 'Apply (0)' }).click();

          //Delete the created TestGalaxy (Access Table page : Delete)
          await page.goto('');
          await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
          await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
          await page.getByRole('button', { name: 'Add new filter' }).click();
          await page.getByRole('menu').getByText('Name').click();
          await page.getByRole('textbox', { name: 'Name' }).click();
          await page.getByRole('textbox', { name: 'Name' }).fill(galaxyName + '1');
          await page.getByRole('button', { name: 'Apply (1)' }).click();
          await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "name")).toContainText(galaxyName + '1');

          await page.getByLabel('Select all rows').check();
          await page.getByRole('button', { name: '󰗨 Delete' }).click();
          await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
          await expect(page.getByRole('paragraph')).toContainText('100%');
          await page.getByRole('button', { name: 'Close', exact: true }).click();

          await expect(tableHelper.getRows(page)).toHaveCount(0);

          await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
          await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
          await page.getByRole('button', { name: 'Clear all' }).click();
          await page.getByRole('button', { name: 'Apply (0)' }).click();
     });
});
