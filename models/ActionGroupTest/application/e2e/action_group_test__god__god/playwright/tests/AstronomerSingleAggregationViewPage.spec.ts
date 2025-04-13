import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { openAddAndApplyFilters, TEST_DATA_PREFIX } from './utils';
import { faker } from '@faker-js/faker';


test.describe('Single Aggregation Relation View Page', () => {
    const tableHelper: TableHelper = new TableHelper();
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
              await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);
    };

    test('Editing primitive values update the values on the screen after saving them', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const astronomerName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const astronomerEditName = TEST_DATA_PREFIX + faker.string.alpha(10) + "_Edited";

        await prepareTest(page, galaxyName);
        
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByText(galaxyName), /.*~get$/);

        // create Astronomer
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝', exact: true }), /.*template$/);
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill(astronomerName);
        await page.getByRole('dialog').getByPlaceholder('MM/DD/YYYY').fill('01/22/2025');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰈈' }), /.*get$/);
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill(astronomerEditName);
        await page.getByPlaceholder('MM/DD/YYYY').click();
        await page.getByPlaceholder('MM/DD/YYYY').fill('01/22/1995');
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Update' }));

        await expect(page.getByLabel('Name *')).toHaveValue(astronomerEditName);
        await expect(page.getByPlaceholder('MM/DD/YYYY')).toHaveValue('01/22/1995');

        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill(astronomerName);
        await page.getByPlaceholder('MM/DD/YYYY').click();
        await page.getByPlaceholder('MM/DD/YYYY').fill('MM/DD/YYYY');
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Update' }));

        await expect(page.getByLabel('Name *')).toHaveValue(astronomerName);
        await expect(page.getByPlaceholder('MM/DD/YYYY')).toHaveValue('');

    });

    test('Validate Single Association Aggregation (missing attributes)', async ({ page }) => {
        
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        await page.getByRole('button', {name: '󰵲 Galaxies'}).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill(galaxyName);
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill(galaxyName + '-Cons');
        await page.getByRole('textbox', { name: 'Magnitude' }).click();
        await page.getByRole('textbox', { name: 'Magnitude' }).fill('3.2');
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Create' }));

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await page.getByRole('gridcell', { name :galaxyName , exact: true }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝', exact: true }), /.*~template$/);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();
        await expect(page.getByText('Missing required attribute.')).toBeVisible();

    });


    // https://blackbelt.atlassian.net/browse/JNG-5722
    test.skip('Check range of transient collections', async ({ page }) => {
        const galaxyName = 'Antennae Galaxies';
        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: galaxyName }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByLabel('Astronomer'), /.*range$/);
        page.waitForTimeout(200);
        await page.getByRole('option', { name: 'Walter Lewin' }).click();
        await page.getByRole('button', { name: '󰆓 Update' }).click();

        await page.getByRole('button', { name: '󰈈' }).click();
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.getByRole('button', { name: '󰁍 Back' }).click();
        await page.getByRole('button', { name: '󰌷' }).click();
        await page.getByRole('button', { name: '󰁍 Back' }).click();

    });
});
