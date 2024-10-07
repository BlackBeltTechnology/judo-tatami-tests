import { test, expect, type Page, Locator } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { TEST_DATA_PREFIX, openAddAndApplyFilters, openClearAndApplyFilters, applyFilters, addFilter } from './utils';

test.describe('Test the inline edit feature in aggregation table component', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper: ApiHelper = new ApiHelper();

    // Test cases
    // - default values are represented
    // - validation work
    // - change different primitive value types

    // https://blackbelt.atlassian.net/browse/JNG-5959
    // Test Aggregation Association default values are represented in inline create


    const getGridCell = (locator: Locator, row: number, cellName: string) => {
        return tableHelper.getCell(tableHelper.getRow(locator, row), cellName);
    }

    const getGridCellInput = (locator: Locator, row: number, cellName: string) => {
        return tableHelper.getCellInput(tableHelper.getRow(locator, row), cellName);
    } 

    test('Test Aggregation Composition default values are represented in inline create', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const manyAggregationCompositionInineEditComponentId = 'div[id="Actor/(esm/_3BEYwISbEe-FwPSSWSnNlQ)/TabularReferenceFieldRelationDefinedTable"]'
        const compontenLocator = page.locator(manyAggregationCompositionInineEditComponentId).first();

        await page.goto('');

        await page.getByRole('button', { name: 'InlineEditTransfer' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(inlineTransferName);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: inlineTransferName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: inlineTransferName }).click();

        await page.getByRole('button', { name: '󰩵 Create' }).click();
                
        // check values
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');


        await compontenLocator.getByRole('button', { name: '󰆓' }).click();

        page.waitForTimeout(200);

        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle true');
        await expect(getGridCell(compontenLocator, 1, "dateAttr")).toContainText('11/04/2024');
        await expect(getGridCell(compontenLocator, 1, "doubleAttr")).toContainText('1.1');
        await expect(getGridCell(compontenLocator, 1, "emailAttr")).toContainText('judo@esm.com');
        await expect(getGridCell(compontenLocator, 1, "intAttr")).toContainText('1');
        await expect(getGridCell(compontenLocator, 1, "stringAttr")).toContainText('Hello');
        await expect(getGridCell(compontenLocator, 1, "timestampAttr")).toContainText('11/03/2024, 14:31:00');

        await page.getByRole('button', { name: '󰆓 Update' }).click();


    });

    // have to fix it
    test('Test Aggregation Composition inline create validate the values', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const manyAggregationCompositionInineEditComponentId = 'div[id="Actor/(esm/_3BEYwISbEe-FwPSSWSnNlQ)/TabularReferenceFieldRelationDefinedTable"]'
        const compontenLocator = page.locator(manyAggregationCompositionInineEditComponentId).first();

        await page.goto('');

        await page.getByRole('button', { name: 'InlineEditTransfer' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(inlineTransferName);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: inlineTransferName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: inlineTransferName }).click();

        await page.getByRole('button', { name: '󰩵 Create' }).click();
                
        // check values
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('')

        await compontenLocator.getByRole('button', { name: '󰆓' }).click();
        page.waitForTimeout(200);
        await page.getByRole('button', { name: '󰆓 Update' }).click();

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');

        await page.getByRole('button', { name: '󰏫' }).click();

        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('')

        await compontenLocator.getByRole('button', { name: '󰆓' }).click();
        page.waitForTimeout(200);
        await page.getByRole('button', { name: '󰆓 Update' }).click();

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');
        await expect(page.getByText('Missing required attribute.').nth(1)).toHaveText('Missing required attribute.');


        await page.getByRole('button', { name: '󰏫' }).click();

        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('')

        await compontenLocator.getByRole('button', { name: '󰆓' }).click();
        page.waitForTimeout(200);
        await page.getByRole('button', { name: '󰆓 Update' }).click();

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');
        await expect(page.getByText('Missing required attribute.').nth(1)).toHaveText('Missing required attribute.');
        await expect(page.getByText('Missing required attribute.').nth(2)).toHaveText('Missing required attribute.');

        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle true');
        await expect(getGridCell(compontenLocator, 1, "dateAttr")).toContainText('11/04/2024');
        await expect(getGridCell(compontenLocator, 1, "doubleAttr")).toContainText('1.1');
        await expect(getGridCell(compontenLocator, 1, "emailAttr")).toContainText('judo@esm.com');
        await expect(getGridCell(compontenLocator, 1, "intAttr")).toContainText('1');
        await expect(getGridCell(compontenLocator, 1, "stringAttr")).toContainText('Hello');
        await expect(getGridCell(compontenLocator, 1, "timestampAttr")).toContainText('11/03/2024, 14:31:00');

        await page.getByRole('button', { name: '󰆓 Update' }).click();


    });
});