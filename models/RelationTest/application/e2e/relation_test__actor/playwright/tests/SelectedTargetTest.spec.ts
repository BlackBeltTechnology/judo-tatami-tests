import { test, expect, type Page } from '@playwright/test';
import { el, faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { TEST_DATA_PREFIX, openAddAndApplyFilters, openClearAndApplyFilters, applyFilters, addFilter } from '../helpers/utils';
import {
    InlineSingleAssociationsInlineSingleAssociations_Form,
    InlineSingleAssociationsInlineSingleAssociations_Table,
    InlineSingleAssociationsInlineSingleAssociations_View_Edit,
    TransferObjectATransferObject_Form,
    TransferObjectATransferObject_Table,
    TransferObjectATransferObject_View,
    TransferObjectBTransferObject_Form,
    TransferObjectBTransferObject_Table,
    TransferObjectCTransferObject_Form,
    TransferObjectCTransferObject_Table,
    TransferObjectDTransferObject_Form,
    TransferObjectETransferObject_Form,
    TransferObjectFTransferObject_Form,
    TransferObjectFTransferObject_Table,
    Sidebar,
    PlatformTestIds,
} from '../helpers/visualElementIds/VisualElementIds';

// Catalogue path aliases (lexical disambiguation per design D2).
const TA_F = TransferObjectATransferObject_Form.transferObject_Form;
const TA_F_ACTIONS = TransferObjectATransferObject_Form.actions;
const TA_T = TransferObjectATransferObject_Table.transferObject_Table.transferObject_Table;
const TA_V = TransferObjectATransferObject_View.transferObject_View;
const TA_V_ACTIONS = TransferObjectATransferObject_View.actions;
const TA_F_MAA = TA_F.manyAggregationAssociation; // inline table on TA Form, points to B
const TB_F = TransferObjectBTransferObject_Form.transferObject_Form;
const TB_F_ACTIONS = TransferObjectBTransferObject_Form.actions;
const TB_T = TransferObjectBTransferObject_Table.transferObject_Table.transferObject_Table;
const TB_T_ACTIONS = TransferObjectBTransferObject_Table.actions;
const TC_F = TransferObjectCTransferObject_Form.transferObject_Form;
const TC_F_ACTIONS = TransferObjectCTransferObject_Form.actions;
const TC_T = TransferObjectCTransferObject_Table.transferObject_Table.transferObject_Table;
const TD_F = TransferObjectDTransferObject_Form.transferObject_Form;
const TD_F_ACTIONS = TransferObjectDTransferObject_Form.actions;
const TE_F = TransferObjectETransferObject_Form.transferObject_Form;
const TE_F_ACTIONS = TransferObjectETransferObject_Form.actions;
const TF_F = TransferObjectFTransferObject_Form.transferObject_Form;
const TF_F_ACTIONS = TransferObjectFTransferObject_Form.actions;
const TF_T = TransferObjectFTransferObject_Table.transferObject_Table.transferObject_Table;
const ISA_F = InlineSingleAssociationsInlineSingleAssociations_Form.inlineSingleAssociations_Form;
const ISA_F_ACTIONS = InlineSingleAssociationsInlineSingleAssociations_Form.actions;
const ISA_T = InlineSingleAssociationsInlineSingleAssociations_Table.inlineSingleAssociations_Table.inlineSingleAssociations_Table;
const ISA_V = InlineSingleAssociationsInlineSingleAssociations_View_Edit.inlineSingleAssociations_View_Edit;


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

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage4.id), /.*list$/); 

        if (options.transferC) { 
            await page.getByTestId(TC_T.toolbarActions.create.id).click();
            await page.getByTestId(TC_F.field.id).locator('input').fill(options.transferC);
            await page.waitForTimeout(800);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TC_F_ACTIONS.create.id), /.*list$/); 
        }

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*list$/); 
        await page.getByTestId(TA_T.toolbarActions.create.id).click();

        await page.getByTestId(TA_F.field.id).locator('input').fill(transferA);
        await page.waitForTimeout(800);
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
            await page.getByTestId(TE_F.field.id).locator('input').fill(options.transferE);
            await page.waitForTimeout(800);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectETransferObject_Form.actions.create.id), /.*validate$/);
            await page.waitForTimeout(200);
        }
    
        if (options.transferESingle) {
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝', exact: true }).nth(1), /.*template$/);
            await page.getByTestId(TE_F.field.id).locator('input').fill(options.transferESingle);
            await page.waitForTimeout(800);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectETransferObject_Form.actions.create.id), /.*validate$/);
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

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TA_F_ACTIONS.create.id), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ], true);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
        await expect(page.getByTestId(TA_V.field.id).locator('input')).toHaveValue(transferA);
            
        await page.getByTestId(TA_V.tabBar.group.manyAssociationAssociation.id).click();
        await page.waitForTimeout(200);
        await expect(page.getByRole('grid').getByRole('row')).toHaveCount(1);
        await page.getByTestId(TB_T_ACTIONS.back.id).click();
        
        if (options.transferC) {
            await expect(page.getByRole('tabpanel')).toContainText(options.transferC);
        }

        await page.getByTestId(TA_V.tabBar.group.manyAssociationComposition.id).click();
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

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage4.id), /.*~list$/); 

        await page.getByTestId(TC_T.toolbarActions.create.id).click();
        await page.getByTestId(TC_F.field.id).locator('input').fill(transferC2);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TC_F_ACTIONS.create.id), /.*list$/); 

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*~list$/); 
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('tab', { name: 'Single' }), /.*get$/);
        await page.waitForTimeout(200);

        await expect(page.getByTestId(TA_V.tabBar.group_2.singleAggregationAssociation.id).locator('input')).toHaveValue(transferC1);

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
       
        await expect(page.getByTestId(TA_V.tabBar.group_2.singleAggregationComposition.id).locator('input')).toHaveValue(transferESingle);

        await page.getByRole('button', { name: '󰅀' }).nth(0).click();
        await expect(page.getByRole('menuitem')).not.toContainText('󰌷 Open selector dialog');

    });

    // Check inline association association selector 
    test('Check selected relation element is disabled in the selector list (Single Association Association Inline)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB2Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage5.id), /.*~list$/); 

        await page.getByTestId(TB_T.toolbarActions.create.id).click();
        await page.getByTestId(TB_F.field.id).locator('input').fill(transferB1Name);
        await page.waitForTimeout(800);
        await page.getByTestId(TB_F_ACTIONS.create.id).click();

        await page.getByTestId(TB_T.toolbarActions.create.id).click();
        await page.getByTestId(TB_F.field.id).locator('input').fill(transferB2Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TB_F_ACTIONS.create.id), /.*list$/); 

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage7.id), /.*~list$/); 
        await page.getByTestId(ISA_T.toolbarActions.create.id).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰌷' }).first(), /.*~range$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB1Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferB1Name }).click();
        await page.getByTestId(TB_T_ACTIONS.set.id).click();
        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰌷' }).first(), /.*~range$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB2Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferB2Name }).click();
        await page.getByTestId(TB_T_ACTIONS.set.id).click();
        await page.waitForTimeout(200);
        
        await page.getByTestId(ISA_F.name.id).locator('input').click(); 
        await page.getByTestId(ISA_F.name.id).locator('input').fill(transferAName);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ISA_F_ACTIONS.create.id), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: transferAName, type: 'text' },
        ], true);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*~get$/)
        await page.waitForTimeout(200);

        await expect(page.getByTestId(ISA_V.singleOpAssAssB.id).locator('input')).toHaveValue(transferB1Name);

        await checkSelectorItemForSingle(page, transferB1Name, 0, false);
        await checkSelectorItemForSingle(page, transferB2Name, 0, true);

        await expect(page.getByTestId(ISA_V.singleReqAssAssB.id).locator('input')).toHaveValue(transferB2Name);

        await checkSelectorItemForSingle(page, transferB1Name, 1, true);
        await checkSelectorItemForSingle(page, transferB2Name, 1, false);

    });

    // Check no selector option for compositions
    test('Check no selector list for Inline Single Composition Association', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferBName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferDName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage5.id), /.*~list$/); 

        await page.getByTestId(TB_T.toolbarActions.create.id).click();
        await page.getByTestId(TB_F.field.id).locator('input').fill(transferBName);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TB_F_ACTIONS.create.id), /.*list$/); 

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage7.id), /.*~list$/); 
        await page.getByTestId(ISA_T.toolbarActions.create.id).click();

        await page.getByRole('button', { name: '󰌷' }).nth(1).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferBName, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferBName }).click();
        await page.getByTestId(TB_T_ACTIONS.set.id).click();

        await page.getByTestId(ISA_F.name.id).locator('input').click();
        await page.getByTestId(ISA_F.name.id).locator('input').fill(transferAName);
        await page.waitForTimeout(800);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ISA_F_ACTIONS.create.id), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: transferAName, type: 'text' },
        ], true);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*~get$/)
        
        await page.getByRole('button', { name: '󱪝' }).nth(1).click();
        await page.getByTestId(TD_F.field.id).locator('input').fill(transferDName);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TD_F_ACTIONS.create.id), /.*get$/); 

        await expect(page.getByTestId(ISA_V.singleOpCompAssD.id).locator('input')).toHaveValue(transferDName);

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

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage5.id), /.*~list$/); 

        await page.getByTestId(TB_T.toolbarActions.create.id).click();
        await page.getByTestId(TB_F.field.id).locator('input').fill(transferB1);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TB_F_ACTIONS.create.id), /.*list$/);

        await page.getByTestId(TB_T.toolbarActions.create.id).click();
        await page.getByTestId(TB_F.field.id).locator('input').fill(transferB2);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TB_F_ACTIONS.create.id), /.*list$/);

        await page.getByTestId(TB_T.toolbarActions.create.id).click();
        await page.getByTestId(TB_F.field.id).locator('input').fill(transferB3);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TB_F_ACTIONS.create.id), /.*list$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*~list$/); 
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);

        // ManyAggregationAssociation (B)
    
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TA_V.tabBar.group.manyAssociationAssociation.id), /.*~list$/);
        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TB_T.toolbarActions.add.id), /.*~range$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB1, type: 'text' },
        ], true);
        await page.getByRole('gridcell', { name: transferB1}).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TB_T_ACTIONS.add.id), /.*list$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TB_T.toolbarActions.add.id), /.*~range$/);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB2, type: 'text' },
        ], true);
        await page.getByRole('gridcell', { name: transferB2}).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TB_T_ACTIONS.add.id), /.*list$/);
        await page.waitForTimeout(200);

        await checkSelectorItemForCollection(page, transferB1, 0, false);
        await checkSelectorItemForCollection(page, transferB2, 0, false);
        await checkSelectorItemForCollection(page, transferB3, 0, true);

    });

    test('Check no selector list for Many Composition Association', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
      
        await prepareOwner(page, transferA, {});

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*~list$/); 
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
       
        await page.getByTestId(TA_V.tabBar.group.manyAssociationComposition.id).click();

        await expect(page.getByRole('main')).not.toContainText("󱫄 Add");

    });

    test('Check selected relation element is disabled in the selector list (Collection Association Aggregation)', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC3 = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferA, {});

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage4.id), /.*~list$/); 

        await page.getByTestId(TC_T.toolbarActions.create.id).click();
        await page.getByTestId(TC_F.field.id).locator('input').fill(transferC1);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TC_F_ACTIONS.create.id), /.*list$/);

        await page.getByTestId(TC_T.toolbarActions.create.id).click();
        await page.getByTestId(TC_F.field.id).locator('input').fill(transferC2);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TC_F_ACTIONS.create.id), /.*list$/);

        await page.getByTestId(TC_T.toolbarActions.create.id).click();
        await page.getByTestId(TC_F.field.id).locator('input').fill(transferC3);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TC_F_ACTIONS.create.id), /.*list$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*~list$/); 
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

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TA_V_ACTIONS.update.id), /.*manyAssociationAssociationInline\/~list$/);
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

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage6.id), /.*~list$/); 

        await page.getByTestId(TF_T.toolbarActions.create.id).click();
        await page.getByTestId(TF_F.field.id).locator('input').fill(transferF1);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TF_F_ACTIONS.create.id), /.*list$/);

        await page.getByTestId(TF_T.toolbarActions.create.id).click();
        await page.getByTestId(TF_F.field.id).locator('input').fill(transferF2);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TF_F_ACTIONS.create.id), /.*list$/);

        await page.getByTestId(TF_T.toolbarActions.create.id).click();
        await page.getByTestId(TF_F.field.id).locator('input').fill(transferF3);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TF_F_ACTIONS.create.id), /.*list$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*~list$/); 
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

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*~list$/); 
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);

        await expect(compontenLocator).not.toContainText("󱫄 Add");

    });

});
