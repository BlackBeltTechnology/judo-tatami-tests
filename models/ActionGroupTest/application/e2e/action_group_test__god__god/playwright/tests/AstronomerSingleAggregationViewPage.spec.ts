import { test, expect } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { openAddAndApplyFilters } from './utils';


test.describe('Single Aggregation Relation View Page', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    test('Editing primitive values update the values on the screen after saving them', async ({ page }) => {
        const galaxyName = 'Aristaeus Cloud';
        await page.goto('');
        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'like', value: galaxyName, type: 'text' },
        ]);

        await page.getByText(galaxyName).click();

        await page.getByLabel('Astronomer').click();
        await page.getByRole('option', { name: 'Walter Lewin' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/)
        await page.getByRole('button', { name: '󰈈' }).click();
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill('Walter Lewin Edited');
        await page.getByLabel('Choose date').click();
        await page.getByRole('gridcell', { name: '22' }).click();
        await page.getByPlaceholder('MM/DD/YYYY').click();
        await page.getByPlaceholder('MM/DD/YYYY').fill('01/22/1995');
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Update' }))

        await expect(page.getByLabel('Name *')).toHaveValue('Walter Lewin Edited');
        await expect(page.getByPlaceholder('MM/DD/YYYY')).toHaveValue('01/22/1995');

        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill('Walter Lewin');
        await page.getByPlaceholder('MM/DD/YYYY').click();
        await page.getByPlaceholder('MM/DD/YYYY').fill('MM/DD/YYYY');
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Update' }))

        await expect(page.getByLabel('Name *')).toHaveValue('Walter Lewin');
        await expect(page.getByPlaceholder('MM/DD/YYYY')).toHaveValue('');

    });

    // https://blackbelt.atlassian.net/browse/JNG-5722
    test.skip('Check range of transient collections', async ({ page }) => {
        const galaxyName = 'Antennae Galaxies';
        await page.goto('');
        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'like', option: 'like', value: galaxyName, type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: galaxyName }).click();
        await page.getByLabel('Astronomer').click();
        await page.getByRole('option', { name: 'Walter Lewin' }).click();
        await page.getByRole('button', { name: '󰆓 Update' }).click();

        await page.getByRole('button', { name: '󰈈' }).click();
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.getByRole('button', { name: '󰁍 Back' }).click();
        await page.getByRole('button', { name: '󰌷' }).click();
        await page.getByRole('button', { name: '󰁍 Back' }).click();

    });
});
