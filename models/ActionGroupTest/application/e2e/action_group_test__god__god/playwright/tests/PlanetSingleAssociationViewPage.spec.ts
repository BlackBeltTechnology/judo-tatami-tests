import { test, Page, expect } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import { assertRows, formatNumber, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from './utils';

test.describe('Test Single Association View Page', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, galaxyName: string, starName: string, planet1Name: string, planet2Name: string): Promise<void> => {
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
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByText(galaxyName), /.*~get$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill(starName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
          await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*~get$/);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: starName }],
        ]);

        await page.getByText(starName).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByRole('textbox').fill(planet1Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        
        await page.waitForTimeout(300);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByRole('textbox').fill(planet2Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);

        await page.waitForTimeout(300);
        // await expect(tableHelper.getRows(page)).toHaveCount(2);
        // await assertRows(tableHelper, page, [
        //     [{ cellName: 'name', textOperation: 'Contain', value: planet1Name }],
        // ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await page.getByRole('gridcell', { name: starName }).click();
        await page.getByRole('gridcell', { name: planet1Name }).click();

    };

    test('Can navigate from creature view page to planet view page', async ({ page }) => {
        await apiHelper.gotoWithWait(page);
        await page.getByRole('button', { name: '󱗃 Creatures' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: 'Adam', type: 'text' },
        ]);

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Adam' }, { cellName: 'id', textOperation: 'Contain', value: '1' }],
        ]);

        await page.getByRole('gridcell', { name: 'Adam' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰈈' }), /.*get$/);  

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: 'Adam', type: 'text' },
        ], false);

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Adam' }, { cellName: 'id', textOperation: 'Contain', value: '1' }],
        ]);
    });

    test('Single Association Association Table Actions', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const planet1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const planet2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const creatureName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const id = faker.number.int({min: 1000, max: 1000000})

        await prepareTest(page, galaxyName, starName, planet1Name, planet2Name);

        await page.getByRole('button', { name: '󰖕 Create Life' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createCreature' }), /.*template$/);
        await page.getByLabel('Id *').click();
        await page.getByLabel('Id *').fill(id.toString());
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill(creatureName);

        apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

        await page.getByRole('gridcell', { name: creatureName }).click();

        await expect(page.getByRole('combobox', { name: 'Planet' })).toHaveValue(planet1Name);
    
        await page.getByRole('button', { name: '󰈈' }).click();

        await expect(page.locator('#application-page-header-title')).toContainText(planet1Name);
        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await page.getByRole('gridcell', { name: creatureName }).click();

        await page.getByRole('button', { name: '󰅀' }).click();
        await page.getByRole('menuitem', { name: '󰌷 Open selector dialog' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: planet2Name, type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: planet2Name }).click();
        await page.getByRole('button', { name: '󱫄 Set' }).click();

        await expect(page.getByRole('combobox', { name: 'Planet' })).toHaveValue(planet2Name);

        await page.getByRole('button', { name: '󰅀' }).click();
        await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();

        await expect(page.getByRole('combobox', { name: 'Planet' })).toBeEmpty();

    });

});
