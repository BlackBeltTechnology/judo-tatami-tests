import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import { addFilter, applyFilters, createGarden, Flower, openAddAndApplyFilters } from './utils';

test.describe('Testing that an operation is used twice as a row operation on a view, in tables representing two different relations.', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const gardenId: string = faker.string.uuid();
    const gardenName: string =  faker.location.buildingNumber() + ", " + faker.location.street() + faker.location.city();
    const colour = faker.color.human();
    const colour2 = faker.color.human();
    const orchid = 'Orchid';
    const rose = 'Rose';
    const tulip = 'Tulip';
    const red = 'red';
    const green = 'green';
    const flower: Flower = { type: rose, colour: colour };
    const flower2: Flower = { type: tulip, colour: red };
    const flower3: Flower = { type: orchid, colour: colour2 };
    const flowers: Flower[] = [
        flower,
        flower2,
        flower3,
    ]
    const equals: string = 'Equals';
    const like: string = 'Like'

    const prepareTest = async (page: Page): Promise<void> => {
        await page.goto('');
        await page.getByRole('button', { name: 'Gardens' }).click();
        await createGarden(apiHelper, page, gardenId, gardenName, flowers);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: gardenName }), /.*get$/);
    }

   test('Testing that an operation is used twice as a row operation on a view, in tables representing two different relations.', async ({ page }) => {
        await page.goto('');
        //await page.getByRole('button', { name: 'Gardens' }).click();
        //await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: '667 Denesik Brooks, East Tatumton, Alaska', exact: true }), /.*get$/);
        await prepareTest(page);

        await expect(page.getByLabel('Address')).toHaveValue(gardenName);
        await expect(page.getByLabel('Id *')).toHaveValue(gardenId);

        const redFlowersTable = page.locator('[id="Actor/(esm/_SyDgwHtTEeusor6jyLynzw)/TabularReferenceFieldRelationDefinedTable"]');
        const firstRowOfRedFlowersTable = tableHelper.getRow(redFlowersTable, 1);
        expect(tableHelper.getCell(firstRowOfRedFlowersTable, 'type')).toContainText(tulip);
        expect(tableHelper.getCell(firstRowOfRedFlowersTable, 'colour')).toContainText(red);

        const flowersTable = page.locator('[id="Actor/(esm/_SygzwHtTEeusor6jyLynzw)/TabularReferenceFieldRelationDefinedTable"]');
        await page.locator('[id="Actor\\/\\(esm\\/_SygzwHtTEeusor6jyLynzw\\)\\/TabularReferenceFieldRelationDefinedTable"] > .MuiDataGrid-root > .MuiDataGrid-main > .MuiDataGrid-virtualScroller > .MuiDataGrid-topContainer > .MuiDataGrid-columnHeaders > .MuiDataGrid-row--borderBottom > div:nth-child(3) > .MuiDataGrid-columnHeaderDraggableContainer > .MuiDataGrid-columnHeaderTitleContainer').click();
        let firstRowOfFlowersTable = tableHelper.getRow(flowersTable, 1);
        expect(tableHelper.getCell(firstRowOfFlowersTable, 'type')).toContainText(flower3.type);
        expect(tableHelper.getCell(firstRowOfFlowersTable, 'colour')).toContainText(flower3.colour);
        let secondRowOfFlowersTable = tableHelper.getRow(flowersTable, 2);
        expect(tableHelper.getCell(secondRowOfFlowersTable, 'type')).toContainText(flower.type);
        expect(tableHelper.getCell(secondRowOfFlowersTable, 'colour')).toContainText(flower.colour);
        let thirdRowOfFlowersTable = tableHelper.getRow(flowersTable, 3);
        expect(tableHelper.getCell(thirdRowOfFlowersTable, 'type')).toContainText(flower2.type);
        expect(tableHelper.getCell(thirdRowOfFlowersTable, 'colour')).toContainText(flower2.colour);

        await page.getByRole('button', { name: '󰍝' }).first().click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByText('Change Color'), /.*template$/);
        await page.getByLabel('Colour *').fill(green);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰏘 Submit' }), /.*get$/);

        firstRowOfFlowersTable = tableHelper.getRow(flowersTable, 1);
        expect(tableHelper.getCell(firstRowOfFlowersTable, 'type')).toContainText(flower3.type);
        expect(tableHelper.getCell(firstRowOfFlowersTable, 'colour')).toContainText(flower3.colour);
        secondRowOfFlowersTable = tableHelper.getRow(flowersTable, 2);
        expect(tableHelper.getCell(secondRowOfFlowersTable, 'type')).toContainText(flower.type);
        expect(tableHelper.getCell(secondRowOfFlowersTable, 'colour')).toContainText(flower.colour);
        thirdRowOfFlowersTable = tableHelper.getRow(flowersTable, 3);
        expect(tableHelper.getCell(thirdRowOfFlowersTable, 'type')).toContainText(flower2.type);
        expect(tableHelper.getCell(thirdRowOfFlowersTable, 'colour')).toContainText(green);

        await page.getByRole('row', { name: 'Select row Tulip green' }).getByRole('button').click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByText('Change Type'), /.*range$/);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'type', startOption: equals, option: equals, value: flower3.type, type: 'enum'},
            { attributeName: 'colour', startOption: like, option: like, value: flower3.colour, type: 'text'},
        ]);
        await page.getByRole('checkbox', { name: 'Select row' }).nth(0).check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱓞 Submit' }), /.*get$/);

        //await page.locator('[id="Actor\\/\\(esm\\/_SygzwHtTEeusor6jyLynzw\\)\\/TabularReferenceFieldRelationDefinedTable"] > .MuiDataGrid-root > .MuiDataGrid-main > .MuiDataGrid-virtualScroller > .MuiDataGrid-topContainer > .MuiDataGrid-columnHeaders > .MuiDataGrid-row--borderBottom > div:nth-child(3) > .MuiDataGrid-columnHeaderDraggableContainer > .MuiDataGrid-columnHeaderTitleContainer').click();

        expect(tableHelper.getRows(redFlowersTable)).toHaveCount(0);
        expect(tableHelper.getRows(flowersTable)).toHaveCount(3);

        firstRowOfFlowersTable = tableHelper.getRow(flowersTable, 1);
        expect(tableHelper.getCell(firstRowOfFlowersTable, 'type')).toContainText(flower3.type);
        secondRowOfFlowersTable = tableHelper.getRow(flowersTable, 2);
        expect(tableHelper.getCell(secondRowOfFlowersTable, 'type')).toContainText(flower3.type);
        thirdRowOfFlowersTable = tableHelper.getRow(flowersTable, 3);
        expect(tableHelper.getCell(thirdRowOfFlowersTable, 'type')).toContainText(flower.type);
        expect(tableHelper.getCell(thirdRowOfFlowersTable, 'colour')).toContainText(flower.colour);
        
    });

});
