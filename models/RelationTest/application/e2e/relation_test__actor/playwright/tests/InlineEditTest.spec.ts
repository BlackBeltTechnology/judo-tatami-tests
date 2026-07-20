import { test, expect, type Locator, type Page } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { byTestId, testIds } from '../helpers/TestIdHelper';
import { TEST_DATA_PREFIX, openAddAndApplyFilters, openClearAndApplyFilters, applyFilters, addFilter } from '../helpers/utils';
import {
    NavigationItems,
    InlineEditTransferInlineEditTransfer_Form,
    InlineEditTransferInlineEditTransfer_Table,
    InlineEditTransferInlineEditTransfer_View_Edit
} from '../helpers/visualElementIds/VisualElementIds';

test.describe('Test the inline edit feature in aggregation table component', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper: ApiHelper = new ApiHelper();

    // Test cases
    // - default values are represented
    // - validation work
    // - change different primitive types value
    // - multi line edit in the same time

    // https://blackbelt.atlassian.net/browse/JNG-5959
    // Test Aggregation Association default values are presented in inline create

    const getGridCell = (locator: Locator, row: number, cellName: string) => {
        return tableHelper.getCell(tableHelper.getRow(locator, row), cellName);
    }

    const getGridCellInput = (locator: Locator, row: number, cellName: string) => {
        return tableHelper.getCellInput(tableHelper.getRow(locator, row), cellName);
    }

    test('Runtime inline create exposes default values through canonical draft row IDs', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const form = InlineEditTransferInlineEditTransfer_Form;
        const tablePage = InlineEditTransferInlineEditTransfer_Table;
        const table = form.inlineEditTransfer_Form.manyAggregationAssociation;
        const draft = { __tempId: 'inline-0' };
        const cell = (column: string) => byTestId(page, testIds.cell(table._id, draft, column));

        await page.setViewportSize({ width: 1920, height: 1080 });
        await apiHelper.gotoWithWait(page);
        await byTestId(page, testIds.navigation(NavigationItems.inlineEditTransfer.id)).click();

        await byTestId(
            page,
            testIds.button(tablePage.inlineEditTransfer_Table.inlineEditTransfer_Table.toolbarActions.create)
        ).click();
        await byTestId(page, testIds.input(form.inlineEditTransfer_Form.field.id)).fill(inlineTransferName);
        await expect(byTestId(page, testIds.table(table._id))).toBeVisible();

        await byTestId(
            page,
            testIds.button(table.toolbarActions.inlineCreate)
        ).click();

        await expect(byTestId(page, testIds.row(table._id, draft))).toHaveCount(1);
        await expect(cell('booleanAttr').locator('input')).toBeChecked();
        await expect(cell('dateAttr').locator('input')).toHaveValue('2024-11-04');
        await expect(cell('doubleAttr').locator('input')).toHaveValue('1.1');
        await expect(cell('emailAttr').locator('input')).toHaveValue('judo@esm.com');
        await expect(cell('intAttr').locator('input')).toHaveValue('1');
        await expect(cell('stringAttr').locator('input')).toHaveValue('Hello');
        await expect(cell('timestampAttr').locator('input')).toHaveValue('2024-11-03T14:31');
    });

    // TESTS ON FORM
    test('Default values are presented in inline create on Form Page (Aggregation Association)', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_Form.manyAggregationAssociation._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByRole('button', { name: 'InlineEditTransfer' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(inlineTransferName);

        await page.getByRole('button', { name: '󰩵 Create' }).first().click();
                
        // check values
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;

        await page.waitForTimeout(200);

        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCell(compontenLocator, 1, "dateAttr")).toContainText('11/04/2024');
        await expect(getGridCell(compontenLocator, 1, "doubleAttr")).toContainText('1.1');
        await expect(getGridCell(compontenLocator, 1, "emailAttr")).toContainText('judo@esm.com');
        await expect(getGridCell(compontenLocator, 1, "intAttr")).toContainText('1');
        await expect(getGridCell(compontenLocator, 1, "stringAttr")).toContainText('Hello');
        await expect(getGridCell(compontenLocator, 1, "timestampAttr")).toContainText('11/03/2024, 14:31:00');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

    });


    test('Default values are presented in inline create on Form Page (Aggregation Composition)', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_Form.manyAggregationComposition._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByRole('button', { name: 'InlineEditTransfer' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(inlineTransferName);

        await page.getByRole('button', { name: '󰩵 Create' }).nth(1).click();
                
        // check values
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;

        await page.waitForTimeout(200);

        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCell(compontenLocator, 1, "dateAttr")).toContainText('11/04/2024');
        await expect(getGridCell(compontenLocator, 1, "doubleAttr")).toContainText('1.1');
        await expect(getGridCell(compontenLocator, 1, "emailAttr")).toContainText('judo@esm.com');
        await expect(getGridCell(compontenLocator, 1, "intAttr")).toContainText('1');
        await expect(getGridCell(compontenLocator, 1, "stringAttr")).toContainText('Hello');
        await expect(getGridCell(compontenLocator, 1, "timestampAttr")).toContainText('11/03/2024, 14:31:00');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

    });

    // Modify and save an inline element on Form (Aggregation Compostion)
    // https://blackbelt.atlassian.net/browse/JNG-5981
    test.skip('Modify and save an inline element on Form (Aggregation Compostion)', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_Form.manyAggregationComposition._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByRole('button', { name: 'InlineEditTransfer' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(inlineTransferName);

        await page.getByRole('button', { name: '󰩵 Create' }).nth(1).click();
                
        // check values
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('2025-12-10');
        await getGridCellInput(compontenLocator, 1, "doubleAttr").fill('1.2');
        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('judo@esm2.com');
        await getGridCellInput(compontenLocator, 1, "intAttr").fill('12');
        await getGridCellInput(compontenLocator, 1, "stringAttr").fill('Hello World');
        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('2024-12-03T14:31');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;

        await page.getByRole('button', { name: '󰩵 Create' }).nth(1).click();
                
        // check values
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;
        await page.waitForTimeout(200);

        await compontenLocator.getByLabel('Edit').nth(1).click();
        await page.waitForTimeout(200);

        await getGridCellInput(compontenLocator, 2, "dateAttr").fill('2025-12-10');
        await getGridCellInput(compontenLocator, 2, "doubleAttr").fill('1.2');
        await getGridCellInput(compontenLocator, 2, "emailAttr").fill('judo@esm2.com');
        await getGridCellInput(compontenLocator, 2, "intAttr").fill('12');
        await getGridCellInput(compontenLocator, 2, "stringAttr").fill('Hello World');
        await getGridCellInput(compontenLocator, 2, "timestampAttr").fill('2024-12-03T14:31');

        await page.getByLabel('Undo / Cancel').click();
        await page.waitForTimeout(200);

        // the undone row is not visible but presented in the data
        await expect(getGridCell(compontenLocator, 2, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCell(compontenLocator, 2, "dateAttr")).toContainText('11/04/2024');
        await expect(getGridCell(compontenLocator, 2, "doubleAttr")).toContainText('1.1');
        await expect(getGridCell(compontenLocator, 2, "emailAttr")).toContainText('judo@esm.com');
        await expect(getGridCell(compontenLocator, 2, "intAttr")).toContainText('1');
        await expect(getGridCell(compontenLocator, 2, "stringAttr")).toContainText('Hello');
        await expect(getGridCell(compontenLocator, 2, "timestampAttr")).toContainText('11/03/2024, 14:31:00');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 


    });    

    // Modify and save an inline element on Form (Aggregation Association)
    // https://blackbelt.atlassian.net/browse/JNG-5981
    test.skip('Modify and save an inline element on Form (Aggregation Association)', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_Form.manyAggregationAssociation._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByRole('button', { name: 'InlineEditTransfer' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(inlineTransferName);

        await page.getByRole('button', { name: '󰩵 Create' }).nth(0).click();
                
        // check values
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('2025-12-10');
        await getGridCellInput(compontenLocator, 1, "doubleAttr").fill('1.2');
        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('judo@esm2.com');
        await getGridCellInput(compontenLocator, 1, "intAttr").fill('12');
        await getGridCellInput(compontenLocator, 1, "stringAttr").fill('Hello World');
        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('2024-12-03T14:31');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;

        await page.getByRole('button', { name: '󰩵 Create' }).nth(0).click();
                
        // check values
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;
        await page.waitForTimeout(200);

        await compontenLocator.getByLabel('Edit').nth(1).click();
        await page.waitForTimeout(200);

        await getGridCellInput(compontenLocator, 2, "dateAttr").fill('2025-12-10');
        await getGridCellInput(compontenLocator, 2, "doubleAttr").fill('1.2');
        await getGridCellInput(compontenLocator, 2, "emailAttr").fill('judo@esm2.com');
        await getGridCellInput(compontenLocator, 2, "intAttr").fill('12');
        await getGridCellInput(compontenLocator, 2, "stringAttr").fill('Hello World');
        await getGridCellInput(compontenLocator, 2, "timestampAttr").fill('2024-12-03T14:31');

        await page.getByLabel('Undo / Cancel').click();
        await page.waitForTimeout(200);

        // the undone row is not visible but presented in the data
        await expect(getGridCell(compontenLocator, 2, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCell(compontenLocator, 2, "dateAttr")).toContainText('11/04/2024');
        await expect(getGridCell(compontenLocator, 2, "doubleAttr")).toContainText('1.1');
        await expect(getGridCell(compontenLocator, 2, "emailAttr")).toContainText('judo@esm.com');
        await expect(getGridCell(compontenLocator, 2, "intAttr")).toContainText('1');
        await expect(getGridCell(compontenLocator, 2, "stringAttr")).toContainText('Hello');
        await expect(getGridCell(compontenLocator, 2, "timestampAttr")).toContainText('11/03/2024, 14:31:00');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 


    });    
    
    // TESTS ON PAGE
    test('Default values are represented in inline create on View Page (Aggregation Composition)', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.manyAggregationComposition._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByRole('button', { name: 'InlineEditTransfer' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(inlineTransferName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: inlineTransferName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: inlineTransferName }).click();

        await compontenLocator.getByRole('button', { name: '󰩵 Create' }).click();
        await page.waitForTimeout(200);

        // check values
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;
        await page.waitForTimeout(200);

        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCell(compontenLocator, 1, "dateAttr")).toContainText('11/04/2024');
        await expect(getGridCell(compontenLocator, 1, "doubleAttr")).toContainText('1.1');
        await expect(getGridCell(compontenLocator, 1, "emailAttr")).toContainText('judo@esm.com');
        await expect(getGridCell(compontenLocator, 1, "intAttr")).toContainText('1');
        await expect(getGridCell(compontenLocator, 1, "stringAttr")).toContainText('Hello');
        await expect(getGridCell(compontenLocator, 1, "timestampAttr")).toContainText('11/03/2024, 14:31:00');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 


    });


    test('Default values are represented in inline create on View Page (Aggregation Association)', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.manyAggregationAssociation._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByRole('button', { name: 'InlineEditTransfer' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(inlineTransferName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: inlineTransferName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: inlineTransferName }).click();

        await compontenLocator.getByRole('button', { name: '󰩵 Create' }).click();
        await page.waitForTimeout(200);

        // check values
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;
        await page.waitForTimeout(200);

        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCell(compontenLocator, 1, "dateAttr")).toContainText('11/04/2024');
        await expect(getGridCell(compontenLocator, 1, "doubleAttr")).toContainText('1.1');
        await expect(getGridCell(compontenLocator, 1, "emailAttr")).toContainText('judo@esm.com');
        await expect(getGridCell(compontenLocator, 1, "intAttr")).toContainText('1');
        await expect(getGridCell(compontenLocator, 1, "stringAttr")).toContainText('Hello');
        await expect(getGridCell(compontenLocator, 1, "timestampAttr")).toContainText('11/03/2024, 14:31:00');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 


    });

    test('Inline create validate the values on View Page (Aggregation Composition)', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.manyAggregationComposition._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByRole('button', { name: 'InlineEditTransfer' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(inlineTransferName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: inlineTransferName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: inlineTransferName }).click();

        await compontenLocator.getByRole('button', { name: '󰩵 Create' }).click();
                
        // check values
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); 
        await page.waitForTimeout(200);

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');

        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); 

        await page.waitForTimeout(200);

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');
        await expect(page.getByText('Value does not match the pattern requirements.').nth(0)).toHaveText('Value does not match the pattern requirements.');

        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('')

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); 
        await page.waitForTimeout(200);

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');
        // await expect(page.getByText('Missing required attribute.').nth(1)).toHaveText('Missing required attribute.');
        await expect(page.getByText('Value does not match the pattern requirements.').nth(0)).toHaveText('Value does not match the pattern requirements.');

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('2024-12-04');
        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('judo@esm2.com');
        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('2024-12-03T14:31')

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); 
        await page.waitForTimeout(200);

        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCell(compontenLocator, 1, "dateAttr")).toContainText('12/04/2024');
        await expect(getGridCell(compontenLocator, 1, "doubleAttr")).toContainText('1.1');
        await expect(getGridCell(compontenLocator, 1, "emailAttr")).toContainText('judo@esm2.com');
        await expect(getGridCell(compontenLocator, 1, "intAttr")).toContainText('1');
        await expect(getGridCell(compontenLocator, 1, "stringAttr")).toContainText('Hello');
        await expect(getGridCell(compontenLocator, 1, "timestampAttr")).toContainText('12/03/2024, 14:31:00');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 

        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCell(compontenLocator, 1, "dateAttr")).toContainText('12/04/2024');
        await expect(getGridCell(compontenLocator, 1, "doubleAttr")).toContainText('1.1');
        await expect(getGridCell(compontenLocator, 1, "emailAttr")).toContainText('judo@esm2.com');
        await expect(getGridCell(compontenLocator, 1, "intAttr")).toContainText('1');
        await expect(getGridCell(compontenLocator, 1, "stringAttr")).toContainText('Hello');
        await expect(getGridCell(compontenLocator, 1, "timestampAttr")).toContainText('12/03/2024, 14:31:00');

    });

    test('Inline create validate the values on View Page (Aggregation Associaiton)', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.manyAggregationAssociation._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByRole('button', { name: 'InlineEditTransfer' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(inlineTransferName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: inlineTransferName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: inlineTransferName }).click();

        await compontenLocator.getByRole('button', { name: '󰩵 Create' }).click();
                
        // check values
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); 
        await page.waitForTimeout(200);

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');

        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); 

        await page.waitForTimeout(200);

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');
        await expect(page.getByText('Value does not match the pattern requirements.').nth(0)).toHaveText('Value does not match the pattern requirements.');

        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('')

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); 
        await page.waitForTimeout(200);

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');
        // await expect(page.getByText('Missing required attribute.').nth(1)).toHaveText('Missing required attribute.');
        await expect(page.getByText('Value does not match the pattern requirements.').nth(0)).toHaveText('Value does not match the pattern requirements.');

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('2024-12-04');
        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('judo@esm2.com');
        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('2024-12-03T14:31')

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); 
        await page.waitForTimeout(200);

        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCell(compontenLocator, 1, "dateAttr")).toContainText('12/04/2024');
        await expect(getGridCell(compontenLocator, 1, "doubleAttr")).toContainText('1.1');
        await expect(getGridCell(compontenLocator, 1, "emailAttr")).toContainText('judo@esm2.com');
        await expect(getGridCell(compontenLocator, 1, "intAttr")).toContainText('1');
        await expect(getGridCell(compontenLocator, 1, "stringAttr")).toContainText('Hello');
        await expect(getGridCell(compontenLocator, 1, "timestampAttr")).toContainText('12/03/2024, 14:31:00');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 

        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCell(compontenLocator, 1, "dateAttr")).toContainText('12/04/2024');
        await expect(getGridCell(compontenLocator, 1, "doubleAttr")).toContainText('1.1');
        await expect(getGridCell(compontenLocator, 1, "emailAttr")).toContainText('judo@esm2.com');
        await expect(getGridCell(compontenLocator, 1, "intAttr")).toContainText('1');
        await expect(getGridCell(compontenLocator, 1, "stringAttr")).toContainText('Hello');
        await expect(getGridCell(compontenLocator, 1, "timestampAttr")).toContainText('12/03/2024, 14:31:00');

    });


    test('Change values in inline edit on View Page (Aggregation Composition)', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.manyAggregationComposition._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByRole('button', { name: 'InlineEditTransfer' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(inlineTransferName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: inlineTransferName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: inlineTransferName }).click();

        await compontenLocator.getByRole('button', { name: '󰩵 Create' }).click();
                
        // check values
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 

        await compontenLocator.getByLabel('Edit').click();
        await page.waitForTimeout(200);

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('2025-12-10');
        await getGridCellInput(compontenLocator, 1, "doubleAttr").fill('1.2');
        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('judo@esm2.com');
        await getGridCellInput(compontenLocator, 1, "intAttr").fill('12');
        await getGridCellInput(compontenLocator, 1, "stringAttr").fill('Hello World');
        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('2024-12-03T14:31');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 

        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCell(compontenLocator, 1, "dateAttr")).toContainText('12/10/2025');
        await expect(getGridCell(compontenLocator, 1, "doubleAttr")).toContainText('1.2');
        await expect(getGridCell(compontenLocator, 1, "emailAttr")).toContainText('judo@esm2.com');
        await expect(getGridCell(compontenLocator, 1, "intAttr")).toContainText('12');
        await expect(getGridCell(compontenLocator, 1, "stringAttr")).toContainText('Hello World');
        await expect(getGridCell(compontenLocator, 1, "timestampAttr")).toContainText('12/03/2024, 14:31:00');

    });


    // Different lifecycle for Aggregation Association Edit (as the Association Association)
    test('Change values in inline edit on View Page (Aggregation Association)', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.manyAggregationAssociation._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByRole('button', { name: 'InlineEditTransfer' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(inlineTransferName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: inlineTransferName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: inlineTransferName }).click();

        await compontenLocator.getByRole('button', { name: '󰩵 Create' }).click();
                
        // check values
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 

        await compontenLocator.getByLabel('Edit').click();
        await page.waitForTimeout(200);

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('2025-12-10');
        await getGridCellInput(compontenLocator, 1, "doubleAttr").fill('1.2');
        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('judo@esm2.com');
        await getGridCellInput(compontenLocator, 1, "intAttr").fill('12');
        await getGridCellInput(compontenLocator, 1, "stringAttr").fill('Hello World');
        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('2024-12-03T14:31');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 

        // Edit lifecycle should be the same as the association association (Backand doesn't support update attributes through the Payload for association ( entity ) relations)
        // await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        // await expect(getGridCell(compontenLocator, 1, "dateAttr")).toContainText('12/10/2025');
        // await expect(getGridCell(compontenLocator, 1, "doubleAttr")).toContainText('1.2');
        // await expect(getGridCell(compontenLocator, 1, "emailAttr")).toContainText('judo@esm2.com');
        // await expect(getGridCell(compontenLocator, 1, "intAttr")).toContainText('12');
        // await expect(getGridCell(compontenLocator, 1, "stringAttr")).toContainText('Hello World');
        // await expect(getGridCell(compontenLocator, 1, "timestampAttr")).toContainText('12/03/2024, 14:31:00');

    });

    test('Aggregation Composition multi line edit in View Page', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.manyAggregationComposition._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByRole('button', { name: 'InlineEditTransfer' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(inlineTransferName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: inlineTransferName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: inlineTransferName }).click();

        await compontenLocator.getByRole('button', { name: '󰩵 Create' }).click();
                
        // check values
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 

        await compontenLocator.getByRole('button', { name: 'Edit' }).first().click();
        await page.waitForTimeout(200);

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('2025-12-10');
        await getGridCellInput(compontenLocator, 1, "doubleAttr").fill('1.2');
        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('judo@esm2.com');
        await getGridCellInput(compontenLocator, 1, "intAttr").fill('12');
        await getGridCellInput(compontenLocator, 1, "stringAttr").fill('Hello World');
        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('2024-12-03T14:31');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 

        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCell(compontenLocator, 1, "dateAttr")).toContainText('12/10/2025');
        await expect(getGridCell(compontenLocator, 1, "doubleAttr")).toContainText('1.2');
        await expect(getGridCell(compontenLocator, 1, "emailAttr")).toContainText('judo@esm2.com');
        await expect(getGridCell(compontenLocator, 1, "intAttr")).toContainText('12');
        await expect(getGridCell(compontenLocator, 1, "stringAttr")).toContainText('Hello World');
        await expect(getGridCell(compontenLocator, 1, "timestampAttr")).toContainText('12/03/2024, 14:31:00');

    });

    test('Multi line edit on View Page', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.manyAggregationComposition._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByRole('button', { name: 'InlineEditTransfer' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(inlineTransferName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: inlineTransferName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: inlineTransferName }).click();

        await compontenLocator.getByRole('button', { name: '󰩵 Create' }).click();
                
        // check values
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');
        await compontenLocator.getByLabel('Save').nth(0).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 

        await compontenLocator.getByRole('button', { name: '󰩵 Create' }).click();
        await page.waitForTimeout(200);

        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await compontenLocator.getByLabel('Save').nth(0).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/); 

        await compontenLocator.getByRole('button', { name: 'Edit' }).first().click();
        await page.waitForTimeout(200);
        await compontenLocator.getByRole('button', { name: 'Edit' }).first().click();
        await page.waitForTimeout(200);

        // change values
        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('2026-12-10');
        await getGridCellInput(compontenLocator, 1, "doubleAttr").fill('1.4');
        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('judo@psm.com');
        await getGridCellInput(compontenLocator, 1, "intAttr").fill('13');
        await getGridCellInput(compontenLocator, 1, "stringAttr").fill('Hello Judo');
        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('2025-12-03T14:32');

        await getGridCellInput(compontenLocator, 2, "dateAttr").fill('2025-12-10');
        await getGridCellInput(compontenLocator, 2, "doubleAttr").fill('1.2');
        await getGridCellInput(compontenLocator, 2, "emailAttr").fill('judo@esm2.com');
        await getGridCellInput(compontenLocator, 2, "intAttr").fill('12');
        await getGridCellInput(compontenLocator, 2, "stringAttr").fill('Hello World');
        await getGridCellInput(compontenLocator, 2, "timestampAttr").fill('2024-12-03T14:31');

        await compontenLocator.getByLabel('Save').first().click();
        await page.waitForTimeout(200);
        await compontenLocator.getByLabel('Save').first().click();
        await page.waitForTimeout(200);


        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCell(compontenLocator, 1, "dateAttr")).toContainText('12/10/2026');
        await expect(getGridCell(compontenLocator, 1, "doubleAttr")).toContainText('1.4');
        await expect(getGridCell(compontenLocator, 1, "emailAttr")).toContainText('judo@psm.com');
        await expect(getGridCell(compontenLocator, 1, "intAttr")).toContainText('13');
        await expect(getGridCell(compontenLocator, 1, "stringAttr")).toContainText('Hello Judo');
        await expect(getGridCell(compontenLocator, 1, "timestampAttr")).toContainText('12/03/2025, 14:32:00');

        await expect(getGridCell(compontenLocator, 2, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCell(compontenLocator, 2, "dateAttr")).toContainText('12/10/2025');
        await expect(getGridCell(compontenLocator, 2, "doubleAttr")).toContainText('1.2');
        await expect(getGridCell(compontenLocator, 2, "emailAttr")).toContainText('judo@esm2.com');
        await expect(getGridCell(compontenLocator, 2, "intAttr")).toContainText('12');
        await expect(getGridCell(compontenLocator, 2, "stringAttr")).toContainText('Hello World');
        await expect(getGridCell(compontenLocator, 2, "timestampAttr")).toContainText('12/03/2024, 14:31:00');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await page.waitForTimeout(200);

        await getGridCell(compontenLocator, 0, "dateAttr").click();
        await page.waitForTimeout(200);

        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCell(compontenLocator, 1, "dateAttr")).toContainText('12/10/2025');
        await expect(getGridCell(compontenLocator, 1, "doubleAttr")).toContainText('1.2');
        await expect(getGridCell(compontenLocator, 1, "emailAttr")).toContainText('judo@esm2.com');
        await expect(getGridCell(compontenLocator, 1, "intAttr")).toContainText('12');
        await expect(getGridCell(compontenLocator, 1, "stringAttr")).toContainText('Hello World');
        await expect(getGridCell(compontenLocator, 1, "timestampAttr")).toContainText('12/03/2024, 14:31:00');

        await expect(getGridCell(compontenLocator, 2, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCell(compontenLocator, 2, "dateAttr")).toContainText('12/10/2026');
        await expect(getGridCell(compontenLocator, 2, "doubleAttr")).toContainText('1.4');
        await expect(getGridCell(compontenLocator, 2, "emailAttr")).toContainText('judo@psm.com');
        await expect(getGridCell(compontenLocator, 2, "intAttr")).toContainText('13');
        await expect(getGridCell(compontenLocator, 2, "stringAttr")).toContainText('Hello Judo');
        await expect(getGridCell(compontenLocator, 2, "timestampAttr")).toContainText('12/03/2025, 14:32:00');

    });

});
