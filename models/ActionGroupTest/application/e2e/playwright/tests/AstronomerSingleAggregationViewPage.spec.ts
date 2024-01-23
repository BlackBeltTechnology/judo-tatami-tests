import { test, expect, type Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';


test.describe('Single Aggregation Relation View Page', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    test('Editing primitive values update the values on the screen after saving them', async ({ page }) => {
        await page.goto('');
        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        await page.getByText('Aristaeus Cloud').click();
        await page.getByLabel('Astronomer').click();
        await page.getByRole('option', { name: 'Walter Lewin' }).click();
        await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: '󰆓 Save' }))
        await apiHelper.waitJudoRequestWithSpecifixRegex(page, page.getByRole('button', { name: '󰈈' }), /.*get$/)
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill('Walter Lewin Edited');
        await page.getByLabel('Choose date').click();
        await page.getByRole('gridcell', { name: '22' }).click();
        await page.getByPlaceholder('MM/DD/YYYY').click();
        await page.getByPlaceholder('MM/DD/YYYY').fill('01/22/1995');
        await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: '󰆓 Save' }))

        await expect(page.getByLabel('Name *')).toHaveValue('Walter Lewin Edited');
        await expect(page.getByPlaceholder('MM/DD/YYYY')).toHaveValue('01/22/1995');

        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill('Walter Lewin');
        await page.getByPlaceholder('MM/DD/YYYY').click();
        await page.getByPlaceholder('MM/DD/YYYY').fill('MM/DD/YYYY');
        await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: '󰆓 Save' }))

        await expect(page.getByLabel('Name *')).toHaveValue('Walter Lewin');
        await expect(page.getByPlaceholder('MM/DD/YYYY')).toHaveValue('');

    });
})
