import { test, expect, type Page } from '@playwright/test';
import { el, faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { TEST_DATA_PREFIX, openAddAndApplyFilters, openClearAndApplyFilters, applyFilters, addFilter } from '../helpers/utils';
import { TransferObjectATransferObject_View } from '../helpers/visualElementIds/VisualElementIds';


interface TransferOptions {
    transferC?: string,
    transferE?: string,
    transferESingle?: string
}

test.describe('Test selected range items are not selectable in the selector dialog.', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareOwner = async (page: Page, transferA: string, options : TransferOptions) => {
        await apiHelper.gotoWithWait(page);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectC' }), /.*list$/); 

        if (options.transferC) { 
            await page.getByRole('button', { name: '󱪝 Create' }).click();
            await page.getByRole('textbox', { name: 'Field' }).fill(options.transferC);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 
        }

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectA' }), /.*list$/); 
        await page.getByRole('button', { name: '󱪝 Create' }).click();

        await page.getByRole('textbox', { name: 'Field' }).fill(transferA);
        // DebouncedTextField only flushes its value on blur (JNG-6391/6393 onBlur-flush pattern).
        // Playwright's fill() does NOT trigger blur, so the form stays dirty-pending and the
        // relation toolbar's Add button onClick is gated. Tab + wait > 200 ms debounce window
        // before clicking. Same workaround as ActionGroupTest/GodGalaxiesAccessViewPage.spec.ts.
        await page.keyboard.press('Tab');
        await page.waitForTimeout(250);

        if (options.transferC) {
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
            await openAddAndApplyFilters(page, apiHelper, [
                { attributeName: 'Field', startOption: 'Like', option: 'Like', value: options.transferC, type: 'text' },
            ]);
            await page.getByRole('row', { name: `Select row ${options.transferC}` }).getByLabel('Select row').check();

            await page.getByRole('button', { name: '󱫄 Add' }).click();
            await page.waitForTimeout(200);
        }

        if (options.transferE) {
            await page.getByRole('button', { name: '󱪝 Create' }).nth(1).click();
            await page.getByRole('textbox', { name: 'Field' }).fill(options.transferE);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
            await page.waitForTimeout(200);
        }
    
        if (options.transferESingle) {
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝', exact: true }).nth(1), /.*template$/);
            await page.getByRole('textbox', { name: 'Field' }).fill(options.transferESingle);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
            await page.waitForTimeout(300);
        }    

        if (options.transferC) {
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰌷' }), /.*range$/);
            await openAddAndApplyFilters(page, apiHelper, [
                { attributeName: 'Field', startOption: 'Like', option: 'Like', value: options.transferC, type: 'text' },
            ], true);
            await page.getByRole('row', { name: `Select row ${options.transferC}` }).getByLabel('Select row').check();
            await page.getByRole('button', { name: '󱫄 Set' }).click();
            await page.waitForTimeout(300);
        }

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ], true);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
        await expect(page.getByRole('textbox', { name: 'Field' })).toHaveValue(transferA);
            
        await page.getByRole('button', { name: '󰠷 ManyAssociationAssociation' }).click();
        await page.waitForTimeout(200);
        await expect(page.getByRole('grid').getByRole('row')).toHaveCount(1);
        await page.getByRole('button', { name: '󰁍 Back' }).click();
        
        if (options.transferC) {
            await expect(page.getByRole('tabpanel')).toContainText(options.transferC);
        }

        await page.getByRole('button', { name: '󰠷 ManyAssociationComposition' }).click();
        await expect(page.getByRole('grid').getByRole('row')).toHaveCount(1);
        await page.getByRole('button', { name: '󰁍 Back' }).click();

        if (options.transferE) {
            await expect(page.getByRole('tabpanel')).toContainText(options.transferE);
        }
        
        await expect(page.getByRole('tabpanel')).toContainText('No results found.');
    };


    // Single selector dialog tests
    // * Single Ass Ass Inline
    // * Single Ass Agg
    // * Check Single Comp Agg doesn't have selector dialog

    const checkSelectorItemForSingle = async (page: Page, transferName: string, numberOfSelector: number, isEnabled: boolean) => {
        await page.getByRole('button', { name: '󰅀' }).nth(numberOfSelector).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('menuitem', { name: '󰌷 Open selector dialog' }), /.*~range$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferName, type: 'text' },
        ]);

        if (isEnabled) {
            await expect(page.getByRole('row').nth(1).getByRole('gridcell').first().getByRole('checkbox')).toBeEnabled();
        } else {
            await expect(page.getByRole('row').nth(1).getByRole('gridcell').first().getByRole('checkbox')).toBeDisabled();
        }

        await page.getByRole('button', { name: '󰁍 Back' }).click();        
        
    }

    test('Check selected relation element is disabled in the selector list (Single Association Aggregation)', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);


        await prepareOwner(page, transferA, {transferC : transferC1});

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectC' }), /.*~list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC2);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectA' }), /.*~list$/); 
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('tab', { name: 'Single' }), /.*get$/);
        await page.waitForTimeout(200);

        await expect(page.getByLabel("SingleAggregationAssociation")).toHaveValue(transferC1);

        await checkSelectorItemForSingle(page, transferC1, 0, false);
        await checkSelectorItemForSingle(page, transferC2, 0, true);

    });

    // Check no selector option for compositions
    test('Check no selector list for Single Composition Aggregation', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferESingle = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferA, {transferESingle : transferESingle});

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('tab', { name: 'Single' }), /.*get$/);
        await page.waitForTimeout(200);

        // SingleAggregationComposition (E)
       
        await expect(page.getByLabel("SingleAggregationComposition")).toHaveValue(transferESingle);

        await page.getByRole('button', { name: '󰅀' }).nth(0).click();
        await expect(page.getByRole('menuitem')).not.toContainText('󰌷 Open selector dialog');

    });

    // Check inline association association selector 
    test('Check selected relation element is disabled in the selector list (Single Association Association Inline)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB2Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectB' }), /.*~list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB1Name);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB2Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'InlineSingleAssociations' }), /.*~list$/); 
        await page.getByRole('button', { name: '󱪝 Create' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰌷' }).first(), /.*~range$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB1Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferB1Name }).click();
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰌷' }).first(), /.*~range$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB2Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferB2Name }).click();
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await page.waitForTimeout(200);
        
        await page.getByRole('textbox', { name: 'Name' }).click(); 
        await page.getByRole('textbox', { name: 'Name' }).fill(transferAName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: transferAName, type: 'text' },
        ], true);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*~get$/)
        await page.waitForTimeout(200);

        await expect(page.getByLabel("SingleOpAssAssB")).toHaveValue(transferB1Name);

        await checkSelectorItemForSingle(page, transferB1Name, 0, false);
        await checkSelectorItemForSingle(page, transferB2Name, 0, true);

        await expect(page.getByLabel("SingleReqAssAssB")).toHaveValue(transferB2Name);

        await checkSelectorItemForSingle(page, transferB1Name, 1, true);
        await checkSelectorItemForSingle(page, transferB2Name, 1, false);

    });

    // Check no selector option for compositions
    test('Check no selector list for Inline Single Composition Association', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferBName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferDName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectB' }), /.*~list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferBName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'InlineSingleAssociations' }), /.*~list$/); 
        await page.getByRole('button', { name: '󱪝 Create' }).click();

        await page.getByRole('button', { name: '󰌷' }).nth(1).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferBName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferBName }).click();
        await page.getByRole('button', { name: '󱫄 Set' }).click();

        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill(transferAName);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: transferAName, type: 'text' },
        ], true);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*~get$/)
        
        await page.getByRole('button', { name: '󱪝' }).nth(1).click();
        await page.getByLabel('Field').fill(transferDName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*get$/); 

        await expect(page.getByLabel('SingleOpCompAssD')).toHaveValue(transferDName);

        await page.getByRole('button', { name: '󰅀' }).nth(1).click();
        await expect(page.getByRole('menuitem')).not.toContainText('󰌷 Open selector dialog');

    });

    const checkSelectorItemForCollection = async (page: Page, transferName: string, numberOfSelector: number, isEnabled: boolean) => {
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }).nth(numberOfSelector), /.*~range$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferName, type: 'text' },
        ]);

        if (isEnabled) {
            await expect(page.getByRole('row').nth(1).getByRole('gridcell').first().getByRole('checkbox')).toBeEnabled();
        } else {
            await expect(page.getByRole('row').nth(1).getByRole('gridcell').first().getByRole('checkbox')).toBeDisabled();
        }

        await page.getByRole('button', { name: '󰁍 Back' }).click();        
    }

    // Collection selector dialog tests
    // * Many Ass Ass
    // * Many Comp Ass doesn't have selector dialog (add button)
    // * Many Ass Agg
    // * Many Ass Ass Inline
    // * Many Comp Agg doesn't have selector dialog (add button)

    test('Check selected relation element is disabled in the selector list (Collection Association Association)', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB3 = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferA, {});

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectB' }), /.*~list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB1);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB2);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB3);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectA' }), /.*~list$/); 
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);

        // ManyAggregationAssociation (B)
    
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'ManyAssociationAssociation' }), /.*~list$/);
        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*~range$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB1, type: 'text' },
        ], true);
        await page.getByRole('gridcell', { name: transferB1}).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*list$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*~range$/);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB2, type: 'text' },
        ], true);
        await page.getByRole('gridcell', { name: transferB2}).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*list$/);
        await page.waitForTimeout(200);

        await checkSelectorItemForCollection(page, transferB1, 0, false);
        await checkSelectorItemForCollection(page, transferB2, 0, false);
        await checkSelectorItemForCollection(page, transferB3, 0, true);

    });

    test('Check no selector list for Many Composition Association', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
      
        await prepareOwner(page, transferA, {});

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectA' }), /.*~list$/); 
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
       
        await page.getByRole('button', { name: 'ManyAssociationComposition' }).click();

        await expect(page.getByRole('main')).not.toContainText("󱫄 Add");

    });

    test('Check selected relation element is disabled in the selector list (Collection Association Aggregation)', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC3 = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferA, {});

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectC' }), /.*~list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC1);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC2);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC3);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectA' }), /.*~list$/); 
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
    
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }).nth(0), /.*~range$/);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferC1, type: 'text' },
        ], true);
        await page.getByRole('gridcell', { name: transferC1}).click();
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }).nth(0), /.*~range$/);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferC2, type: 'text' },
        ], true);
        await page.getByRole('gridcell', { name: transferC2}).click();
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*manyAssociationAssociationInline\/~list$/);
        await page.waitForTimeout(200);

        await checkSelectorItemForCollection(page, transferC1, 0, false);
        await checkSelectorItemForCollection(page, transferC2, 0, false);
        await checkSelectorItemForCollection(page, transferC3, 0, true);

    });

    test('Check selected relation element is disabled in the selector list (Collection Association Association Inline)', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferF1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferF2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferF3 = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferA, {});

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectF' }), /.*~list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferF1);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferF2);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferF3);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectA' }), /.*~list$/); 
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
    
        await page.getByRole('button', { name: '󱫄 Add' }).nth(1).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferF1, type: 'text' },
        ], true);
        await page.getByRole('gridcell', { name: transferF1}).click();
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);

        await page.getByRole('button', { name: '󱫄 Add' }).nth(1).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferF2, type: 'text' },
        ], true);
        await page.getByRole('gridcell', { name: transferF2}).click();
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);

        await checkSelectorItemForCollection(page, transferF1, 1, false);
        await checkSelectorItemForCollection(page, transferF2, 1, false);
        await checkSelectorItemForCollection(page, transferF3, 1, true);

    });

    test('Check no selector list for Many Composition Aggregation', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
       
        const compontenLocator = page.getByTestId(TransferObjectATransferObject_View.transferObject_View.tabBar.group.manyAggregationComposition._id).first();

        await prepareOwner(page, transferA, {});

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectA' }), /.*~list$/); 
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);

        await expect(compontenLocator).not.toContainText("󱫄 Add");

    });

});
