import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import { assertRows, openAddAndApplyFilters, TEST_DATA_PREFIX } from './utils';

test.describe('Test the BULK operations on Stars', () => {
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

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
          ]);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByText(galaxyName), /.*~get$/);

     };

     test('Table BULK Operation (startWar, endWar) (Composition Aggregation)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + + faker.string.alpha(10);
          const planetName1 = TEST_DATA_PREFIX + 'A' + faker.string.alpha(10);
          const planetName2 = TEST_DATA_PREFIX + 'B' + faker.string.alpha(10);

          await prepareTest(page, galaxyName);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
          await page.getByRole('textbox', { name: 'Name' }).fill(starName);
          await page.getByRole('button', { name: '󰄬 Ok' }).click();
          await page.getByRole('button', { name: '󰆓 Update' }).click();
          await page.getByRole('gridcell', { name: starName }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
          await page.getByRole('textbox').fill(planetName1);
          await page.getByRole('button', { name: '󰄬 Ok' }).click();
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
          await page.getByRole('textbox').fill(planetName2);
          await page.getByRole('button', { name: '󰄬 Ok' }).click();
          await page.waitForTimeout(200);
          await page.getByRole('button', { name: '󰆓 Ok' }).click();
          await page.getByRole('button', { name: '󰆓 Update' }).click();

          await page.getByRole('gridcell', { name: 'A' }).click();

          await page.getByText('name', { exact: true }).click();

          await page.getByRole('row').nth(1).locator('> div[data-field="habitable"]').locator('> div span')

          await expect(tableHelper.getRows(page)).toHaveCount(3);
          await assertRows(tableHelper, page, [
              [{ cellName: 'name', textOperation: 'Contain', value: planetName1 }, { cellName: 'habitable', textOperation: 'BooleanValue', value: 'undefined' }, { cellName: 'inhabited', textOperation: 'BooleanValue', value: 'false' }, { cellName: 'peaceful', textOperation: 'BooleanValue', value: 'undefined' }],
              [{ cellName: 'name', textOperation: 'Contain', value: planetName2 }, { cellName: 'habitable', textOperation: 'BooleanValue', value: 'undefined' }, { cellName: 'inhabited', textOperation: 'BooleanValue', value: 'false' }, { cellName: 'peaceful', textOperation: 'BooleanValue', value: 'undefined' }],
          ]);

          await page.getByRole('row', { name: `Select row ${planetName2}` }).getByLabel('Select row').check();

          await page.getByRole('button', { name: '󰅂 startWar' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰐊 Execute Operation(s)' }), /.*~get$/)

          await expect(tableHelper.getRows(page)).toHaveCount(3);
          await assertRows(tableHelper, page, [
              [{ cellName: 'name', textOperation: 'Contain', value: planetName1 }, { cellName: 'habitable', textOperation: 'BooleanValue', value: 'undefined' }, { cellName: 'inhabited', textOperation: 'BooleanValue', value: 'false' }, { cellName: 'peaceful', textOperation: 'BooleanValue', value: 'undefined' }],
              [{ cellName: 'name', textOperation: 'Contain', value: planetName2 }, { cellName: 'habitable', textOperation: 'BooleanValue', value: 'undefined' }, { cellName: 'inhabited', textOperation: 'BooleanValue', value: 'false' }, { cellName: 'peaceful', textOperation: 'BooleanValue', value: 'false' }],
          ]);

          await page.getByRole('row', { name: `Select row ${planetName1}` }).getByLabel('Select row').check();
          await page.getByRole('button', { name: '󰅂 startWar' }).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰐊 Execute Operation(s)' }), /.*~get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(3);
          await assertRows(tableHelper, page, [
              [{ cellName: 'name', textOperation: 'Contain', value: planetName1 }, { cellName: 'habitable', textOperation: 'BooleanValue', value: 'undefined' }, { cellName: 'inhabited', textOperation: 'BooleanValue', value: 'false' }, { cellName: 'peaceful', textOperation: 'BooleanValue', value: 'false' }],
              [{ cellName: 'name', textOperation: 'Contain', value: planetName2 }, { cellName: 'habitable', textOperation: 'BooleanValue', value: 'undefined' }, { cellName: 'inhabited', textOperation: 'BooleanValue', value: 'false' }, { cellName: 'peaceful', textOperation: 'BooleanValue', value: 'false' }],
          ]);

          await page.getByRole('row', { name: `Select row ${planetName1}` }).getByLabel('Select row').check();
          await page.getByRole('row', { name: `Select row ${planetName2}` }).getByLabel('Select row').check();

     
          await page.getByRole('button', { name: '󰅂 endWar' }).click();
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰐊 Execute Operation(s)' }), /.*~get$/);

          await expect(tableHelper.getRows(page)).toHaveCount(3);
          await assertRows(tableHelper, page, [
              [{ cellName: 'name', textOperation: 'Contain', value: planetName1 }, { cellName: 'habitable', textOperation: 'BooleanValue', value: 'undefined' }, { cellName: 'inhabited', textOperation: 'BooleanValue', value: 'false' }, { cellName: 'peaceful', textOperation: 'BooleanValue', value: 'true' }],
              [{ cellName: 'name', textOperation: 'Contain', value: planetName2 }, { cellName: 'habitable', textOperation: 'BooleanValue', value: 'undefined' }, { cellName: 'inhabited', textOperation: 'BooleanValue', value: 'false' }, { cellName: 'peaceful', textOperation: 'BooleanValue', value: 'true' }],
          ]);

    });

  
});
