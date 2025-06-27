import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import { createGarden } from './utils';

test.describe('Testing that an operation is used twice as a row operation on a view, in tables representing two different relations.', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const gardenId = "9575a721-f323-4521-842e-12dcbace659d";
    const gardenName = "667 Denesik Brooks, East Tatumton, Alaska";

    const prepareTest = async (page: Page): Promise<void> => {
        await page.goto('');
        await page.getByRole('button', { name: 'Gardens' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: gardenName }), /.*get$/);
    }


   test('Testing that an operation is used twice as a row operation on a view, in tables representing two different relations.', async ({ page }) => {
        await page.goto('');
        await page.getByRole('button', { name: 'Gardens' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: '667 Denesik Brooks, East Tatumton, Alaska', exact: true }), /.*get$/);

        const redFlowersTable = page.locator('[id="Actor/(esm/_SyDgwHtTEeusor6jyLynzw)/TabularReferenceFieldRelationDefinedTable"]');
        await expect(page.getByLabel('Address')).toHaveValue('667 Denesik Brooks, East Tatumton, Alaska');
        const firstRowOfRedFlowersTable = tableHelper.getRow(redFlowersTable, 1);
        expect(tableHelper.getCell(firstRowOfRedFlowersTable, 'type')).toContainText('Tulip');
        expect(tableHelper.getCell(firstRowOfRedFlowersTable, 'colour')).toContainText('red');

        const flowersTable = page.locator('[id="Actor/(esm/_SygzwHtTEeusor6jyLynzw)/TabularReferenceFieldRelationDefinedTable"]');
        await expect(page.getByLabel('Address')).toHaveValue('667 Denesik Brooks, East Tatumton, Alaska');
        await page.locator('[id="Actor\\/\\(esm\\/_SygzwHtTEeusor6jyLynzw\\)\\/TabularReferenceFieldRelationDefinedTable"] > .MuiDataGrid-root > .MuiDataGrid-main > .MuiDataGrid-virtualScroller > .MuiDataGrid-topContainer > .MuiDataGrid-columnHeaders > .MuiDataGrid-row--borderBottom > div:nth-child(3) > .MuiDataGrid-columnHeaderDraggableContainer > .MuiDataGrid-columnHeaderTitleContainer').click();
        let firstRowOfFlowersTable = tableHelper.getRow(flowersTable, 1);
        expect(tableHelper.getCell(firstRowOfFlowersTable, 'type')).toContainText('Orchid');
        expect(tableHelper.getCell(firstRowOfFlowersTable, 'colour')).toContainText('purple');
        let secondRowOfFlowersTable = tableHelper.getRow(flowersTable, 2);
        expect(tableHelper.getCell(secondRowOfFlowersTable, 'type')).toContainText('Rose');
        expect(tableHelper.getCell(secondRowOfFlowersTable, 'colour')).toContainText('white');
        let thirdRowOfFlowersTable = tableHelper.getRow(flowersTable, 3);
        expect(tableHelper.getCell(thirdRowOfFlowersTable, 'type')).toContainText('Tulip');
        expect(tableHelper.getCell(thirdRowOfFlowersTable, 'colour')).toContainText('red');

        await page.getByRole('button', { name: '󰍝' }).first().click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByText('Change Color'), /.*template$/);
        await page.getByLabel('Colour *').fill('green');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰏘 Submit' }), /.*get$/);

        firstRowOfFlowersTable = tableHelper.getRow(flowersTable, 1);
        expect(tableHelper.getRows(redFlowersTable)).toHaveCount(0);
        expect(tableHelper.getCell(firstRowOfFlowersTable, 'type')).toContainText('Orchid');
        expect(tableHelper.getCell(firstRowOfFlowersTable, 'colour')).toContainText('purple');
        secondRowOfFlowersTable = tableHelper.getRow(flowersTable, 2);
        expect(tableHelper.getCell(secondRowOfFlowersTable, 'type')).toContainText('Rose');
        expect(tableHelper.getCell(secondRowOfFlowersTable, 'colour')).toContainText('white');
        thirdRowOfFlowersTable = tableHelper.getRow(flowersTable, 3);
        expect(tableHelper.getCell(thirdRowOfFlowersTable, 'type')).toContainText('Tulip');
        expect(tableHelper.getCell(thirdRowOfFlowersTable, 'colour')).toContainText('green');

        await page.getByRole('row', { name: 'Select row Tulip green' }).getByRole('button').click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByText('Change Type'), /.*template$/);
        await page.getByRole('checkbox', { name: 'Select row' }).check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱓞 Submit' }), /.*get$/);

        firstRowOfFlowersTable = tableHelper.getRow(flowersTable, 1);
        expect(tableHelper.getRows(redFlowersTable)).toHaveCount(0);
        expect(tableHelper.getCell(firstRowOfFlowersTable, 'type')).toContainText('Orchid');
        expect(tableHelper.getCell(firstRowOfFlowersTable, 'colour')).toContainText('purple');
        secondRowOfFlowersTable = tableHelper.getRow(flowersTable, 2);
        expect(tableHelper.getCell(secondRowOfFlowersTable, 'type')).toContainText('Rose');
        expect(tableHelper.getCell(secondRowOfFlowersTable, 'colour')).toContainText('white');
        thirdRowOfFlowersTable = tableHelper.getRow(flowersTable, 3);
        expect(tableHelper.getCell(thirdRowOfFlowersTable, 'type')).toContainText('Orchid');
        expect(tableHelper.getCell(thirdRowOfFlowersTable, 'colour')).toContainText('green');
        
    });

});
