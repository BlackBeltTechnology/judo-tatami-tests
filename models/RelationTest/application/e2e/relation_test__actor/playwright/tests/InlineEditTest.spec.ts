import { test, expect, type Page, Locator } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { TEST_DATA_PREFIX, openAddAndApplyFilters, openClearAndApplyFilters, applyFilters, addFilter } from '../helpers/utils';
import {
    InlineEditTransferInlineEditTransfer_Form,
    InlineEditTransferInlineEditTransfer_Table,
    InlineEditTransferInlineEditTransfer_View_Edit,
    Sidebar,
    PlatformTestIds,
} from '../helpers/visualElementIds/VisualElementIds';

// Catalogue path aliases (lexical disambiguation per design D2).
const IE_F = InlineEditTransferInlineEditTransfer_Form;
const IE_T = InlineEditTransferInlineEditTransfer_Table.inlineEditTransfer_Table.inlineEditTransfer_Table;
const IE_V = InlineEditTransferInlineEditTransfer_View_Edit;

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

    // TESTS ON FORM
    test('Default values are presented in inline create on Form Page (Aggregation Association)', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_Form.inlineEditTransfer_Form.manyAggregationAssociation._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByTestId(Sidebar.navItems.accessTablePage9.id).click();

        await page.getByTestId(IE_T.toolbarActions.create.id).click();
        await page.getByTestId(IE_F.inlineEditTransfer_Form.field.id).locator('input').fill(inlineTransferName);
        await page.waitForTimeout(800);
        // DebouncedTextField onBlur-flush — fill() doesn't trigger blur, so without this the
        // parent form stays dirty-pending and the inline Create button's onClick is gated.
        await page.keyboard.press('Tab');
        await page.waitForTimeout(250);

        await page.getByTestId(InlineEditTransferInlineEditTransfer_Form.inlineEditTransfer_Form.manyAggregationAssociation.fieldActions.inlineCreate.id /* W5 post-revert: catalog rename toolbarActions.inlineCreate -> fieldActions.inlineCreate; see reports/relationtest-spec-workarounds-2026-07-07.md#post-revert-delta */).click();
                
        // check values
        // Inline-create row uses BooleanSelectEditInputCell (MUI TextField select) which adds wrapper divs;
        // the MdiIcon's span.JUDO-mdi-icon still carries the same class string.
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('span.JUDO-mdi-icon')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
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

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_F.actions.create.id), /.*list$/); 

    });


    test('Default values are presented in inline create on Form Page (Aggregation Composition)', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_Form.inlineEditTransfer_Form.manyAggregationComposition._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByTestId(Sidebar.navItems.accessTablePage9.id).click();

        await page.getByTestId(IE_T.toolbarActions.create.id).click();
        await page.getByTestId(IE_F.inlineEditTransfer_Form.field.id).locator('input').fill(inlineTransferName);
        await page.waitForTimeout(800);
        // DebouncedTextField onBlur-flush — see Aggregation Association test above.
        await page.keyboard.press('Tab');
        await page.waitForTimeout(250);

        await page.getByTestId(InlineEditTransferInlineEditTransfer_Form.inlineEditTransfer_Form.manyAggregationComposition.fieldActions.inlineCreate.id /* W5 post-revert: catalog rename toolbarActions.inlineCreate -> fieldActions.inlineCreate; see reports/relationtest-spec-workarounds-2026-07-07.md#post-revert-delta */).click();
                
        // check values
        // Inline-create row uses BooleanSelectEditInputCell (MUI TextField select) which adds wrapper divs;
        // the MdiIcon's span.JUDO-mdi-icon still carries the same class string.
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('span.JUDO-mdi-icon')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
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

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_F.actions.create.id), /.*list$/); 

    });

    // Modify and save an inline element on Form (Aggregation Compostion)
    // https://blackbelt.atlassian.net/browse/JNG-5981
    test.skip('Modify and save an inline element on Form (Aggregation Compostion)', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_Form.inlineEditTransfer_Form.manyAggregationComposition._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByTestId(Sidebar.navItems.accessTablePage9.id).click();

        await page.getByTestId(IE_T.toolbarActions.create.id).click();
        await page.getByTestId(IE_F.inlineEditTransfer_Form.field.id).locator('input').fill(inlineTransferName);
        await page.waitForTimeout(800);

        await page.getByTestId(InlineEditTransferInlineEditTransfer_Form.inlineEditTransfer_Form.manyAggregationComposition.fieldActions.inlineCreate.id /* W5 post-revert: catalog rename toolbarActions.inlineCreate -> fieldActions.inlineCreate; see reports/relationtest-spec-workarounds-2026-07-07.md#post-revert-delta */).click();
                
        // check values
        // Inline-create row uses BooleanSelectEditInputCell (MUI TextField select) which adds wrapper divs;
        // the MdiIcon's span.JUDO-mdi-icon still carries the same class string.
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('span.JUDO-mdi-icon')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('2025-12-10');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "doubleAttr").fill('1.2');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('judo@esm2.com');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "intAttr").fill('12');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "stringAttr").fill('Hello World');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('2024-12-03T14:31');
        await page.waitForTimeout(800);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;

        await page.getByTestId(InlineEditTransferInlineEditTransfer_Form.inlineEditTransfer_Form.manyAggregationComposition.fieldActions.inlineCreate.id /* W5 post-revert: catalog rename toolbarActions.inlineCreate -> fieldActions.inlineCreate; see reports/relationtest-spec-workarounds-2026-07-07.md#post-revert-delta */).click();
                
        // check values
        // Inline-create row uses BooleanSelectEditInputCell (MUI TextField select) which adds wrapper divs;
        // the MdiIcon's span.JUDO-mdi-icon still carries the same class string.
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('span.JUDO-mdi-icon')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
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
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 2, "doubleAttr").fill('1.2');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 2, "emailAttr").fill('judo@esm2.com');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 2, "intAttr").fill('12');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 2, "stringAttr").fill('Hello World');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 2, "timestampAttr").fill('2024-12-03T14:31');
        await page.waitForTimeout(800);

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

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_F.actions.create.id), /.*list$/); 


    });    

    // Modify and save an inline element on Form (Aggregation Association)
    // https://blackbelt.atlassian.net/browse/JNG-5981
    test.skip('Modify and save an inline element on Form (Aggregation Association)', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_Form.inlineEditTransfer_Form.manyAggregationAssociation._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByTestId(Sidebar.navItems.accessTablePage9.id).click();

        await page.getByTestId(IE_T.toolbarActions.create.id).click();
        await page.getByTestId(IE_F.inlineEditTransfer_Form.field.id).locator('input').fill(inlineTransferName);
        await page.waitForTimeout(800);

        await page.getByTestId(InlineEditTransferInlineEditTransfer_Form.inlineEditTransfer_Form.manyAggregationAssociation.fieldActions.inlineCreate.id /* W5 post-revert: catalog rename toolbarActions.inlineCreate -> fieldActions.inlineCreate; see reports/relationtest-spec-workarounds-2026-07-07.md#post-revert-delta */).click();
                
        // check values
        // Inline-create row uses BooleanSelectEditInputCell (MUI TextField select) which adds wrapper divs;
        // the MdiIcon's span.JUDO-mdi-icon still carries the same class string.
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('span.JUDO-mdi-icon')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('2025-12-10');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "doubleAttr").fill('1.2');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('judo@esm2.com');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "intAttr").fill('12');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "stringAttr").fill('Hello World');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('2024-12-03T14:31');
        await page.waitForTimeout(800);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;

        await page.getByTestId(InlineEditTransferInlineEditTransfer_Form.inlineEditTransfer_Form.manyAggregationAssociation.fieldActions.inlineCreate.id /* W5 post-revert: catalog rename toolbarActions.inlineCreate -> fieldActions.inlineCreate; see reports/relationtest-spec-workarounds-2026-07-07.md#post-revert-delta */).click();
                
        // check values
        // Inline-create row uses BooleanSelectEditInputCell (MUI TextField select) which adds wrapper divs;
        // the MdiIcon's span.JUDO-mdi-icon still carries the same class string.
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('span.JUDO-mdi-icon')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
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
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 2, "doubleAttr").fill('1.2');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 2, "emailAttr").fill('judo@esm2.com');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 2, "intAttr").fill('12');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 2, "stringAttr").fill('Hello World');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 2, "timestampAttr").fill('2024-12-03T14:31');
        await page.waitForTimeout(800);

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

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_F.actions.create.id), /.*list$/); 


    });    
    
    // TESTS ON PAGE
    test('Default values are represented in inline create on View Page (Aggregation Composition)', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.inlineEditTransfer_View_Edit.manyAggregationComposition._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByTestId(Sidebar.navItems.accessTablePage9.id).click();

        await page.getByTestId(IE_T.toolbarActions.create.id).click();
        await page.getByTestId(IE_F.inlineEditTransfer_Form.field.id).locator('input').fill(inlineTransferName);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_F.actions.create.id), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: inlineTransferName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: inlineTransferName }).click();

        await page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.inlineEditTransfer_View_Edit.manyAggregationComposition.fieldActions.inlineCreate.id /* W5 post-revert: catalog rename toolbarActions.inlineCreate -> fieldActions.inlineCreate; see reports/relationtest-spec-workarounds-2026-07-07.md#post-revert-delta */).click();
        await page.waitForTimeout(200);

        // check values
        // Inline-create row uses BooleanSelectEditInputCell (MUI TextField select) which adds wrapper divs;
        // the MdiIcon's span.JUDO-mdi-icon still carries the same class string.
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('span.JUDO-mdi-icon')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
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

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_V.actions.update.id), /.*get$/); 


    });


    test('Default values are represented in inline create on View Page (Aggregation Association)', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.inlineEditTransfer_View_Edit.manyAggregationAssociation._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByTestId(Sidebar.navItems.accessTablePage9.id).click();

        await page.getByTestId(IE_T.toolbarActions.create.id).click();
        await page.getByTestId(IE_F.inlineEditTransfer_Form.field.id).locator('input').fill(inlineTransferName);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_F.actions.create.id), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: inlineTransferName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: inlineTransferName }).click();

        await page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.inlineEditTransfer_View_Edit.manyAggregationAssociation.fieldActions.inlineCreate.id /* W5 post-revert: catalog rename toolbarActions.inlineCreate -> fieldActions.inlineCreate; see reports/relationtest-spec-workarounds-2026-07-07.md#post-revert-delta */).click();
        await page.waitForTimeout(200);

        // check values
        // Inline-create row uses BooleanSelectEditInputCell (MUI TextField select) which adds wrapper divs;
        // the MdiIcon's span.JUDO-mdi-icon still carries the same class string.
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('span.JUDO-mdi-icon')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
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

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_V.actions.update.id), /.*get$/); 


    });

    test('Inline create validate the values on View Page (Aggregation Composition)', async ({ page }) => {
        const inlineTransferName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.setViewportSize({width: 1920, height: 1080});

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.inlineEditTransfer_View_Edit.manyAggregationComposition._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByTestId(Sidebar.navItems.accessTablePage9.id).click();

        await page.getByTestId(IE_T.toolbarActions.create.id).click();
        await page.getByTestId(IE_F.inlineEditTransfer_Form.field.id).locator('input').fill(inlineTransferName);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_F.actions.create.id), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: inlineTransferName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: inlineTransferName }).click();

        await page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.inlineEditTransfer_View_Edit.manyAggregationComposition.fieldActions.inlineCreate.id /* W5 post-revert: catalog rename toolbarActions.inlineCreate -> fieldActions.inlineCreate; see reports/relationtest-spec-workarounds-2026-07-07.md#post-revert-delta */).click();
                
        // check values
        // Inline-create row uses BooleanSelectEditInputCell (MUI TextField select) which adds wrapper divs;
        // the MdiIcon's span.JUDO-mdi-icon still carries the same class string.
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('span.JUDO-mdi-icon')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('');
        await page.waitForTimeout(800);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); 
        await page.waitForTimeout(200);

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');

        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('');
        await page.waitForTimeout(800);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); 

        await page.waitForTimeout(200);

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');
        await expect(page.getByText('Value does not match the pattern requirements.').nth(0)).toHaveText('Value does not match the pattern requirements.');

        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('')
        await page.waitForTimeout(800);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); 
        await page.waitForTimeout(200);

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');
        // await expect(page.getByText('Missing required attribute.').nth(1)).toHaveText('Missing required attribute.');
        await expect(page.getByText('Value does not match the pattern requirements.').nth(0)).toHaveText('Value does not match the pattern requirements.');

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('2024-12-04');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('judo@esm2.com');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('2024-12-03T14:31')
        await page.waitForTimeout(800);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); 
        await page.waitForTimeout(200);

        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCell(compontenLocator, 1, "dateAttr")).toContainText('12/04/2024');
        await expect(getGridCell(compontenLocator, 1, "doubleAttr")).toContainText('1.1');
        await expect(getGridCell(compontenLocator, 1, "emailAttr")).toContainText('judo@esm2.com');
        await expect(getGridCell(compontenLocator, 1, "intAttr")).toContainText('1');
        await expect(getGridCell(compontenLocator, 1, "stringAttr")).toContainText('Hello');
        await expect(getGridCell(compontenLocator, 1, "timestampAttr")).toContainText('12/03/2024, 14:31:00');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_V.actions.update.id), /.*get$/); 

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

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.inlineEditTransfer_View_Edit.manyAggregationAssociation._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByTestId(Sidebar.navItems.accessTablePage9.id).click();

        await page.getByTestId(IE_T.toolbarActions.create.id).click();
        await page.getByTestId(IE_F.inlineEditTransfer_Form.field.id).locator('input').fill(inlineTransferName);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_F.actions.create.id), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: inlineTransferName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: inlineTransferName }).click();

        await page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.inlineEditTransfer_View_Edit.manyAggregationAssociation.fieldActions.inlineCreate.id /* W5 post-revert: catalog rename toolbarActions.inlineCreate -> fieldActions.inlineCreate; see reports/relationtest-spec-workarounds-2026-07-07.md#post-revert-delta */).click();
                
        // check values
        // Inline-create row uses BooleanSelectEditInputCell (MUI TextField select) which adds wrapper divs;
        // the MdiIcon's span.JUDO-mdi-icon still carries the same class string.
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('span.JUDO-mdi-icon')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('');
        await page.waitForTimeout(800);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); 
        await page.waitForTimeout(200);

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');

        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('');
        await page.waitForTimeout(800);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); 

        await page.waitForTimeout(200);

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');
        await expect(page.getByText('Value does not match the pattern requirements.').nth(0)).toHaveText('Value does not match the pattern requirements.');

        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('')
        await page.waitForTimeout(800);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); 
        await page.waitForTimeout(200);

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');
        // await expect(page.getByText('Missing required attribute.').nth(1)).toHaveText('Missing required attribute.');
        await expect(page.getByText('Value does not match the pattern requirements.').nth(0)).toHaveText('Value does not match the pattern requirements.');

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('2024-12-04');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('judo@esm2.com');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('2024-12-03T14:31')
        await page.waitForTimeout(800);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); 
        await page.waitForTimeout(200);

        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('> div span')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCell(compontenLocator, 1, "dateAttr")).toContainText('12/04/2024');
        await expect(getGridCell(compontenLocator, 1, "doubleAttr")).toContainText('1.1');
        await expect(getGridCell(compontenLocator, 1, "emailAttr")).toContainText('judo@esm2.com');
        await expect(getGridCell(compontenLocator, 1, "intAttr")).toContainText('1');
        await expect(getGridCell(compontenLocator, 1, "stringAttr")).toContainText('Hello');
        await expect(getGridCell(compontenLocator, 1, "timestampAttr")).toContainText('12/03/2024, 14:31:00');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_V.actions.update.id), /.*get$/); 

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

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.inlineEditTransfer_View_Edit.manyAggregationComposition._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByTestId(Sidebar.navItems.accessTablePage9.id).click();

        await page.getByTestId(IE_T.toolbarActions.create.id).click();
        await page.getByTestId(IE_F.inlineEditTransfer_Form.field.id).locator('input').fill(inlineTransferName);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_F.actions.create.id), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: inlineTransferName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: inlineTransferName }).click();

        await page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.inlineEditTransfer_View_Edit.manyAggregationComposition.fieldActions.inlineCreate.id /* W5 post-revert: catalog rename toolbarActions.inlineCreate -> fieldActions.inlineCreate; see reports/relationtest-spec-workarounds-2026-07-07.md#post-revert-delta */).click();
                
        // check values
        // Inline-create row uses BooleanSelectEditInputCell (MUI TextField select) which adds wrapper divs;
        // the MdiIcon's span.JUDO-mdi-icon still carries the same class string.
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('span.JUDO-mdi-icon')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_V.actions.update.id), /.*get$/); 

        await compontenLocator.getByLabel('Edit').click();
        await page.waitForTimeout(200);

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('2025-12-10');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "doubleAttr").fill('1.2');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('judo@esm2.com');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "intAttr").fill('12');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "stringAttr").fill('Hello World');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('2024-12-03T14:31');
        await page.waitForTimeout(800);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_V.actions.update.id), /.*get$/); 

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

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.inlineEditTransfer_View_Edit.manyAggregationAssociation._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByTestId(Sidebar.navItems.accessTablePage9.id).click();

        await page.getByTestId(IE_T.toolbarActions.create.id).click();
        await page.getByTestId(IE_F.inlineEditTransfer_Form.field.id).locator('input').fill(inlineTransferName);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_F.actions.create.id), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: inlineTransferName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: inlineTransferName }).click();

        await page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.inlineEditTransfer_View_Edit.manyAggregationAssociation.fieldActions.inlineCreate.id /* W5 post-revert: catalog rename toolbarActions.inlineCreate -> fieldActions.inlineCreate; see reports/relationtest-spec-workarounds-2026-07-07.md#post-revert-delta */).click();
                
        // check values
        // Inline-create row uses BooleanSelectEditInputCell (MUI TextField select) which adds wrapper divs;
        // the MdiIcon's span.JUDO-mdi-icon still carries the same class string.
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('span.JUDO-mdi-icon')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_V.actions.update.id), /.*get$/); 

        await compontenLocator.getByLabel('Edit').click();
        await page.waitForTimeout(200);

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('2025-12-10');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "doubleAttr").fill('1.2');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('judo@esm2.com');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "intAttr").fill('12');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "stringAttr").fill('Hello World');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('2024-12-03T14:31');
        await page.waitForTimeout(800);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_V.actions.update.id), /.*get$/); 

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

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.inlineEditTransfer_View_Edit.manyAggregationComposition._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByTestId(Sidebar.navItems.accessTablePage9.id).click();

        await page.getByTestId(IE_T.toolbarActions.create.id).click();
        await page.getByTestId(IE_F.inlineEditTransfer_Form.field.id).locator('input').fill(inlineTransferName);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_F.actions.create.id), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: inlineTransferName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: inlineTransferName }).click();

        await page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.inlineEditTransfer_View_Edit.manyAggregationComposition.fieldActions.inlineCreate.id /* W5 post-revert: catalog rename toolbarActions.inlineCreate -> fieldActions.inlineCreate; see reports/relationtest-spec-workarounds-2026-07-07.md#post-revert-delta */).click();
                
        // check values
        // Inline-create row uses BooleanSelectEditInputCell (MUI TextField select) which adds wrapper divs;
        // the MdiIcon's span.JUDO-mdi-icon still carries the same class string.
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('span.JUDO-mdi-icon')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_V.actions.update.id), /.*get$/); 

        await compontenLocator.getByRole('button', { name: 'Edit' }).first().click();
        await page.waitForTimeout(200);

        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('2025-12-10');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "doubleAttr").fill('1.2');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('judo@esm2.com');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "intAttr").fill('12');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "stringAttr").fill('Hello World');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('2024-12-03T14:31');
        await page.waitForTimeout(800);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByLabel('Save'), /.*validate$/); ;
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_V.actions.update.id), /.*get$/); 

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

        const compontenLocator = page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.inlineEditTransfer_View_Edit.manyAggregationComposition._id).first();

        await apiHelper.gotoWithWait(page);

        await page.getByTestId(Sidebar.navItems.accessTablePage9.id).click();

        await page.getByTestId(IE_T.toolbarActions.create.id).click();
        await page.getByTestId(IE_F.inlineEditTransfer_Form.field.id).locator('input').fill(inlineTransferName);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_F.actions.create.id), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: inlineTransferName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: inlineTransferName }).click();

        await page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.inlineEditTransfer_View_Edit.manyAggregationComposition.fieldActions.inlineCreate.id /* W5 post-revert: catalog rename toolbarActions.inlineCreate -> fieldActions.inlineCreate; see reports/relationtest-spec-workarounds-2026-07-07.md#post-revert-delta */).click();
                
        // check values
        // Inline-create row uses BooleanSelectEditInputCell (MUI TextField select) which adds wrapper divs;
        // the MdiIcon's span.JUDO-mdi-icon still carries the same class string.
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('span.JUDO-mdi-icon')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');
        await compontenLocator.getByLabel('Save').nth(0).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_V.actions.update.id), /.*get$/); 

        await page.getByTestId(InlineEditTransferInlineEditTransfer_View_Edit.inlineEditTransfer_View_Edit.manyAggregationComposition.fieldActions.inlineCreate.id /* W5 post-revert: catalog rename toolbarActions.inlineCreate -> fieldActions.inlineCreate; see reports/relationtest-spec-workarounds-2026-07-07.md#post-revert-delta */).click();
        await page.waitForTimeout(200);

        // Inline-create row uses BooleanSelectEditInputCell (MUI TextField select) which adds wrapper divs;
        // the MdiIcon's span.JUDO-mdi-icon still carries the same class string.
        await expect(getGridCell(compontenLocator, 1, "booleanAttr").locator('span.JUDO-mdi-icon')).toHaveClass('mdi mdi-check-circle JUDO-mdi-icon true');
        await expect(getGridCellInput(compontenLocator, 1, "dateAttr")).toHaveValue('2024-11-04');
        await expect(getGridCellInput(compontenLocator, 1, "doubleAttr")).toHaveValue('1.1');
        await expect(getGridCellInput(compontenLocator, 1, "emailAttr")).toHaveValue('judo@esm.com');
        await expect(getGridCellInput(compontenLocator, 1, "intAttr")).toHaveValue('1');
        await expect(getGridCellInput(compontenLocator, 1, "stringAttr")).toHaveValue('Hello');
        await expect(getGridCellInput(compontenLocator, 1, "timestampAttr")).toHaveValue('2024-11-03T14:31');

        await compontenLocator.getByLabel('Save').nth(0).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_V.actions.update.id), /.*get$/); 

        await compontenLocator.getByRole('button', { name: 'Edit' }).first().click();
        await page.waitForTimeout(200);
        await compontenLocator.getByRole('button', { name: 'Edit' }).first().click();
        await page.waitForTimeout(200);

        // change values
        await getGridCellInput(compontenLocator, 1, "dateAttr").fill('2026-12-10');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "doubleAttr").fill('1.4');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "emailAttr").fill('judo@psm.com');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "intAttr").fill('13');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "stringAttr").fill('Hello Judo');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 1, "timestampAttr").fill('2025-12-03T14:32');
        await page.waitForTimeout(800);

        await getGridCellInput(compontenLocator, 2, "dateAttr").fill('2025-12-10');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 2, "doubleAttr").fill('1.2');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 2, "emailAttr").fill('judo@esm2.com');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 2, "intAttr").fill('12');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 2, "stringAttr").fill('Hello World');
        await page.waitForTimeout(800);
        await getGridCellInput(compontenLocator, 2, "timestampAttr").fill('2024-12-03T14:31');
        await page.waitForTimeout(800);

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

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(IE_V.actions.update.id), /.*get$/);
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
