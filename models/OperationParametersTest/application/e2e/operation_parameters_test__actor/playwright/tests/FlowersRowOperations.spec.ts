import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker, tr } from '@faker-js/faker';
import { addFilter, applyFilters, openAddAndApplyFilters } from '../helpers/utils';
import { createGarden, Flower } from './extraUtils';
import { GardenInfoView } from '../helpers/visualElementIds/VisualElementIds';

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
        await apiHelper.gotoWithWait(page);
        await page.getByRole('button', { name: 'Gardens' }).click();
        await createGarden(apiHelper, page, gardenId, gardenName, flowers);
    }

   test('Testing that an operation is used twice as a row operation on a view, in tables representing two different relations.', async ({ page }) => {
        await apiHelper.gotoWithWait(page);
        await prepareTest(page);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: like, option: like, value: gardenName, type: 'text'},
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: gardenName }), /.*get$/);

        await expect(page.getByLabel('Address')).toHaveValue(gardenName);
        await expect(page.getByLabel('Id *')).toHaveValue(gardenId);


        const redFlowersTable = page.getByTestId(GardenInfoView.view.rELATIONS.redFlowers._id);
        const firstRowOfRedFlowersTable = tableHelper.getRow(redFlowersTable, 1);
        await expect(tableHelper.getCell(firstRowOfRedFlowersTable, 'type')).toContainText(tulip, { timeout: 10000 });
        await expect(tableHelper.getCell(firstRowOfRedFlowersTable, 'colour')).toContainText(red, { timeout: 10000 });

        const flowersTable = page.getByTestId(GardenInfoView.view.rELATIONS.flowers._id);
        await flowersTable.getByRole('columnheader', { name: GardenInfoView.view.rELATIONS.flowers.columns.type.label}).click();

        let firstRowOfFlowersTable = tableHelper.getRow(flowersTable, 1);
        await expect(tableHelper.getCell(firstRowOfFlowersTable, 'type')).toContainText(flower3.type, { timeout: 10000 });
        await expect(tableHelper.getCell(firstRowOfFlowersTable, 'colour')).toContainText(flower3.colour, { timeout: 10000 });
        let secondRowOfFlowersTable = tableHelper.getRow(flowersTable, 2);
        await expect(tableHelper.getCell(secondRowOfFlowersTable, 'type')).toContainText(flower.type, { timeout: 10000 });
        await expect(tableHelper.getCell(secondRowOfFlowersTable, 'colour')).toContainText(flower.colour, { timeout: 10000 });
        let thirdRowOfFlowersTable = tableHelper.getRow(flowersTable, 3);
        await expect(tableHelper.getCell(thirdRowOfFlowersTable, 'type')).toContainText(flower2.type, { timeout: 10000 });
        await expect(tableHelper.getCell(thirdRowOfFlowersTable, 'colour')).toContainText(flower2.colour, { timeout: 10000 });

        await page.getByRole('button', { name: '󰍝' }).first().click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByText('Change Color'), /.*template$/);
        await page.getByLabel('Colour *').fill(green);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰏘 Submit' }), /.*get$/);

        firstRowOfFlowersTable = tableHelper.getRow(flowersTable, 1);
        await expect(tableHelper.getCell(firstRowOfFlowersTable, 'type')).toContainText(flower3.type, { timeout: 10000 });
        await expect(tableHelper.getCell(firstRowOfFlowersTable, 'colour')).toContainText(flower3.colour, { timeout: 10000 });
        secondRowOfFlowersTable = tableHelper.getRow(flowersTable, 2);
        await expect(tableHelper.getCell(secondRowOfFlowersTable, 'type')).toContainText(flower.type, { timeout: 10000 });
        await expect(tableHelper.getCell(secondRowOfFlowersTable, 'colour')).toContainText(flower.colour, { timeout: 10000 });
        thirdRowOfFlowersTable = tableHelper.getRow(flowersTable, 3);
        await expect(tableHelper.getCell(thirdRowOfFlowersTable, 'type')).toContainText(flower2.type, { timeout: 10000 });
        await expect(tableHelper.getCell(thirdRowOfFlowersTable, 'colour')).toContainText(green, { timeout: 10000 });

        await page.getByRole('row', { name: 'Select row Tulip green' }).getByRole('button').click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByText('Change Type'), /.*range$/);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'type', startOption: equals, option: equals, value: flower3.type, type: 'enum'},
            { attributeName: 'colour', startOption: like, option: like, value: flower3.colour, type: 'text'},
        ]);

        await page.getByRole('checkbox', { name: 'Select row' }).nth(0).check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱓞 Submit' }), /.*GardenInfo\/~get$/);
        await page.waitForTimeout(200);

        // The derived redFlowers embedded relation table does not auto-refresh after the
        // bulk Change-Type completes (no toolbar Refresh button is rendered for derived
        // relation tables). Force a parent ~get re-fetch by navigating away and back —
        // this rebuilds the GardenInfoView and its embedded relation tables.
        await page.getByRole('button', { name: 'Gardens' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: gardenName }), /.*get$/);

        await expect(tableHelper.getRows(redFlowersTable)).toHaveCount(0, { timeout: 15000 });
        await expect(tableHelper.getRows(flowersTable)).toHaveCount(3, { timeout: 15000 });

        firstRowOfFlowersTable = tableHelper.getRow(flowersTable, 1);
        await expect(tableHelper.getCell(firstRowOfFlowersTable, 'type')).toContainText(flower3.type, { timeout: 10000 });
        secondRowOfFlowersTable = tableHelper.getRow(flowersTable, 2);
        await expect(tableHelper.getCell(secondRowOfFlowersTable, 'type')).toContainText(flower3.type, { timeout: 10000 });
        thirdRowOfFlowersTable = tableHelper.getRow(flowersTable, 3);
        await expect(tableHelper.getCell(thirdRowOfFlowersTable, 'type')).toContainText(flower.type, { timeout: 10000 });
        await expect(tableHelper.getCell(thirdRowOfFlowersTable, 'colour')).toContainText(flower.colour, { timeout: 10000 });
        
    });

});
