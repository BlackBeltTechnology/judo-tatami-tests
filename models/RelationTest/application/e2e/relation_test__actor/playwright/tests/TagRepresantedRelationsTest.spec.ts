import { test, expect, type Page } from '@playwright/test';
import { faker, tr } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { TEST_DATA_PREFIX, openAddAndApplyFilters, openClearAndApplyFilters, applyFilters, addFilter } from '../helpers/utils';
import {
    TagContainerTransferTagContainerTransfer_Form,
    TagContainerTransferTagContainerTransfer_Table,
    TagContainerTransferTagContainerTransfer_View_Edit,
    TransferObjectBTransferObject_Form,
    TransferObjectBTransferObject_Table,
    TransferObjectCTransferObject_Form,
    TransferObjectCTransferObject_Table,
    TransferObjectETransferObject_Form,
    TransferObjectETransferObject_Table,
    Sidebar,
    PlatformTestIds,
} from '../helpers/visualElementIds/VisualElementIds';

// Catalogue path aliases (lexical disambiguation per design D2).
const TCT_F = TagContainerTransferTagContainerTransfer_Form.tagContainerTransfer_Form;
const TCT_F_ACTIONS = TagContainerTransferTagContainerTransfer_Form.actions;
const TCT_T = TagContainerTransferTagContainerTransfer_Table.tagContainerTransfer_Table.tagContainerTransfer_Table;
const TCT_V_ACTIONS = TagContainerTransferTagContainerTransfer_View_Edit.actions;
const TB_F = TransferObjectBTransferObject_Form.transferObject_Form;
const TB_F_ACTIONS = TransferObjectBTransferObject_Form.actions;
const TB_T = TransferObjectBTransferObject_Table.transferObject_Table.transferObject_Table;
const TC_F = TransferObjectCTransferObject_Form.transferObject_Form;
const TC_F_ACTIONS = TransferObjectCTransferObject_Form.actions;
const TC_T = TransferObjectCTransferObject_Table.transferObject_Table.transferObject_Table;
const TE_F = TransferObjectETransferObject_Form.transferObject_Form;
const TE_F_ACTIONS = TransferObjectETransferObject_Form.actions;
const TE_T = TransferObjectETransferObject_Table.transferObject_Table.transferObject_Table;

test.describe('Test the collection relations as tag component', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareOwner = async (page: Page, transferAName: string, transferC1Name: string,  transferE1Name: string) => {

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage4.id), /.*~list$/); 

        await page.getByTestId(TC_T.toolbarActions.create.id).click();
        await page.getByTestId(TC_F.field.id).locator('input').fill(transferC1Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TC_F_ACTIONS.create.id), /.*list$/); 

        await page.getByTestId(Sidebar.navItems.accessTablePage8.id).click();
        await page.getByTestId(TCT_T.toolbarActions.create.id).click();

        await page.getByTestId(TCT_F.field.id).locator('input').click();
        await page.getByTestId(TCT_F.field.id).locator('input').fill(transferAName);
        await page.waitForTimeout(800);

        // create
        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE1Name);
        await page.waitForTimeout(800);
        await page.getByTestId(TransferObjectETransferObject_Form.actions.create.id).click();

        await page.getByRole('button', { name: '󰌷' }).first().click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferC1Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferC1Name }).click();
        await page.getByRole('button', { name: '󱫄 Add' }).click(); 

        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TCT_F_ACTIONS.create.id), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferAName, type: 'text' },
        ], true);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*~get$/)
    };

    test('Test Collection Aggregation Composition Tag componenet (create, remove, removeAll) in Form Page (TransferE)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE3Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        const manyAggregationCompostionId = TagContainerTransferTagContainerTransfer_View_Edit.tagContainerTransfer_View_Edit.manyAggregationCompostion._id;
        
        await apiHelper.gotoWithWait(page);

        await page.getByTestId(Sidebar.navItems.accessTablePage8.id).click();
        await page.getByTestId(TCT_T.toolbarActions.create.id).click();

        await page.getByTestId(TCT_F.field.id).locator('input').click();
        await page.getByTestId(TCT_F.field.id).locator('input').fill(transferAName);

        await page.waitForTimeout(800);

        // create 
        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE1Name);
        await page.waitForTimeout(800);
        await page.getByTestId(TransferObjectETransferObject_Form.actions.create.id).click();

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferE1Name);


        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2Name);
        await page.waitForTimeout(800);
        await page.getByTestId(TransferObjectETransferObject_Form.actions.create.id).click();

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferE1Name)
        await expect(page.getByRole('dialog')).toContainText(transferE2Name)

        // No clear all element in Aggregation Composition
        // clear all 
        // await page.getByRole('button', { name: '󰅖' }).first().click();

        // remove elements
        await page.getByRole('button', { name: transferE1Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).not.toContainText(transferE1Name)
        await expect(page.getByRole('dialog')).not.toContainText(transferE2Name)

        // create
        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE1Name);
        await page.waitForTimeout(800);
        await page.getByTestId(TransferObjectETransferObject_Form.actions.create.id).click();

        await page.waitForTimeout(200);

        // create
        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2Name);
        await page.waitForTimeout(800);
        await page.getByTestId(TransferObjectETransferObject_Form.actions.create.id).click();

        await page.waitForTimeout(200);

        // create
        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE3Name);
        await page.waitForTimeout(800);
        await page.getByTestId(TransferObjectETransferObject_Form.actions.create.id).click();

        await page.waitForTimeout(200);

        // remove element
        await page.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();

        //check
        await expect(page.getByRole('dialog')).toContainText(transferE1Name);
        await expect(page.getByRole('dialog')).not.toContainText(transferE2Name);
        await expect(page.getByRole('dialog')).toContainText(transferE3Name);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TCT_F_ACTIONS.create.id), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferAName, type: 'text' },
        ], true);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*~get$/)


        TagContainerTransferTagContainerTransfer_View_Edit.tagContainerTransfer_View_Edit.manyAggregationCompostion

        await expect(page.getByTestId(manyAggregationCompostionId).first()).toContainText(transferE1Name)
        await expect(page.getByTestId(manyAggregationCompostionId).first()).not.toContainText(transferE2Name)
        await expect(page.getByTestId(manyAggregationCompostionId).first()).toContainText(transferE3Name)

    });

    const selectTagElement = async (page, number, name, waitForResponse = false) => {
        await page.getByRole('button', { name: '󰌷' }).nth(number).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: name }).click();
        if(waitForResponse) {
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*manyDerivedAssociationAssociation\/~list$/); 
            await page.waitForTimeout(200);
        } else {
            await page.getByRole('button', { name: '󱫄 Add' }).click(); 
            await page.waitForTimeout(200);
        }
    }

    test('Test Collection Aggregation Association Tag componenet (add, remove, removeAll) (TransferC)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC3Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        const manyAggregationAssociationTagComponentId = TagContainerTransferTagContainerTransfer_View_Edit.tagContainerTransfer_View_Edit.manyAggregationAssociation._id;
        
        await apiHelper.gotoWithWait(page);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage4.id), /.*~list$/); 

        await page.getByTestId(TC_T.toolbarActions.create.id).click();
        await page.getByTestId(TC_F.field.id).locator('input').fill(transferC1Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TC_F_ACTIONS.create.id), /.*list$/); 

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage4.id), /.*~list$/); 

        await page.getByTestId(TC_T.toolbarActions.create.id).click();
        await page.getByTestId(TC_F.field.id).locator('input').fill(transferC2Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TC_F_ACTIONS.create.id), /.*list$/); 

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage4.id), /.*~list$/); 

        await page.getByTestId(TC_T.toolbarActions.create.id).click();
        await page.getByTestId(TC_F.field.id).locator('input').fill(transferC3Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TC_F_ACTIONS.create.id), /.*list$/); 

        await page.getByTestId(Sidebar.navItems.accessTablePage8.id).click();
        await page.getByTestId(TCT_T.toolbarActions.create.id).click();

        await page.getByTestId(TCT_F.field.id).locator('input').click();
        await page.getByTestId(TCT_F.field.id).locator('input').fill(transferAName);

        await page.waitForTimeout(800);

        await selectTagElement(page, 0, transferC1Name);

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferC1Name);

        // automatic completion
        await Promise.all([page.waitForResponse(/.*range$/), page.getByRole('combobox').nth(1).fill(transferC2Name)])
        await page.waitForTimeout(800);
        await page.getByRole('option', { name: transferC2Name }).click();

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferC1Name);
        await expect(page.getByRole('dialog')).toContainText(transferC2Name);

        //clear all
        // await page.getByRole('button', { name: '󰅖' }).nth(1).click();
        await page.getByRole('button', { name: '󰅖' }).nth(0).click();

        await page.waitForTimeout(200);

        await expect(page.getByRole('dialog')).not.toContainText(transferC1Name);
        await expect(page.getByRole('dialog')).not.toContainText(transferC2Name);

        // seleciton dialog
        await selectTagElement(page, 0, transferC1Name);
        await page.waitForTimeout(200);

        // seleciton dialog
        await selectTagElement(page, 0, transferC2Name);
        await page.waitForTimeout(200);

        // seleciton dialog
        await selectTagElement(page, 0, transferC3Name);
        await page.waitForTimeout(200);

        // remove one element
        await page.getByRole('button', { name: transferC2Name , exact : true}).locator(`> svg`).click();

        //check
        await expect(page.getByRole('dialog')).toContainText(transferC1Name);
        await expect(page.getByRole('dialog')).not.toContainText(transferC2Name);
        await expect(page.getByRole('dialog')).toContainText(transferC3Name);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TCT_F_ACTIONS.create.id), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferAName, type: 'text' },
        ], true);

        // navigation
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*~get$/)

        await expect(page.getByTestId(manyAggregationAssociationTagComponentId).first()).toContainText(transferC1Name)
        await expect(page.getByTestId(manyAggregationAssociationTagComponentId).first()).not.toContainText(transferC2Name)
        await expect(page.getByTestId(manyAggregationAssociationTagComponentId).first()).toContainText(transferC3Name)

    });

    test('Test Collection Transient Tag componenet (add, remove, removeAll) (TransferE) on Form', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE3Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);

        const manyTransientTagComponentId = TagContainerTransferTagContainerTransfer_View_Edit.tagContainerTransfer_View_Edit.manyTransient._id;
        
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage2.id), /.*~list$/); 

        await page.getByTestId(TE_T.toolbarActions.create.id).click();
        await page.getByTestId(TE_F.field.id).locator('input').fill(transferE1Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TE_F_ACTIONS.create.id), /.*list$/); 

        await page.getByTestId(TE_T.toolbarActions.create.id).click();
        await page.getByTestId(TE_F.field.id).locator('input').fill(transferE2Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TE_F_ACTIONS.create.id), /.*list$/); 

        await page.getByTestId(TE_T.toolbarActions.create.id).click();
        await page.getByTestId(TE_F.field.id).locator('input').fill(transferE3Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TE_F_ACTIONS.create.id), /.*list$/); 

        await page.getByTestId(Sidebar.navItems.accessTablePage8.id).click();
        await page.getByTestId(TCT_T.toolbarActions.create.id).click();

        await page.getByTestId(TCT_F.field.id).locator('input').click();
        await page.getByTestId(TCT_F.field.id).locator('input').fill(transferAName);
        await page.waitForTimeout(800);

        // selector dialog
        await selectTagElement(page, 1, transferE1Name);

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferE1Name)

        // selector dialog
        await selectTagElement(page, 1, transferE2Name);

        await page.waitForTimeout(200);

        // check
        await expect(page.getByRole('dialog')).toContainText(transferE1Name)
        await expect(page.getByRole('dialog')).toContainText(transferE2Name)

        // clear all button missing
        // await page.getByRole('button', { name: '󰅖' }).nth(2).click();
        await page.getByRole('button', { name: transferE1Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);

        await expect(page.getByRole('dialog')).not.toContainText(transferE1Name)
        await expect(page.getByRole('dialog')).not.toContainText(transferE2Name)

        // selector dialog
        await selectTagElement(page, 1, transferE1Name);
        await page.waitForTimeout(200);

        // selector dialog
        await selectTagElement(page, 1, transferE2Name);
        await page.waitForTimeout(200);

        // selector dialog
        await selectTagElement(page, 1, transferE3Name);
        await page.waitForTimeout(200);


        await page.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();

        //check
        await expect(page.getByRole('dialog')).toContainText(transferE1Name)
        await expect(page.getByRole('dialog')).not.toContainText(transferE2Name)
        await expect(page.getByRole('dialog')).toContainText(transferE3Name)

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TCT_F_ACTIONS.create.id), /.*list$/); 

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferAName, type: 'text' },
        ], true);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*~get$/)

        await expect(page.getByTestId(manyTransientTagComponentId).first()).not.toContainText(transferE1Name)
        await expect(page.getByTestId(manyTransientTagComponentId).first()).not.toContainText(transferE2Name)
        await expect(page.getByTestId(manyTransientTagComponentId).first()).not.toContainText(transferE3Name)

    });

    // https://blackbelt.atlassian.net/browse/JNG-5969
    test.skip('Test Collection Aggregation Composition Tag componenet (create, remove, removeAll) (TransferE) in Page', async ({ page }) => {
        
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE3Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferAName, transferC1Name, transferE1Name);

        const compontenLocator = page.getByTestId(TagContainerTransferTagContainerTransfer_View_Edit.tagContainerTransfer_View_Edit.manyAggregationCompostion._id).first();
        const derivedCompontenLocator = page.getByTestId(TagContainerTransferTagContainerTransfer_View_Edit.tagContainerTransfer_View_Edit.manyDerivedAggregationCompostion._id).first();

        await expect(compontenLocator).toContainText(transferE1Name)

        // create
        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2Name);
        await page.waitForTimeout(800);
        await page.getByTestId(TransferObjectETransferObject_Form.actions.create.id).click();

        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TCT_V_ACTIONS.update.id), /.*get$/); 

        // check
        await expect(compontenLocator).toContainText(transferE1Name);
        await expect(compontenLocator).toContainText(transferE2Name);
        await expect(derivedCompontenLocator).toContainText(transferE1Name);
        await expect(derivedCompontenLocator).toContainText(transferE2Name);

        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE3Name);
        await page.waitForTimeout(800);
        await page.getByTestId(TransferObjectETransferObject_Form.actions.create.id).click();

        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TCT_V_ACTIONS.update.id), /.*get$/); 

        // check
        await expect(compontenLocator).toContainText(transferE1Name);
        await expect(compontenLocator).toContainText(transferE2Name);
        await expect(compontenLocator).toContainText(transferE3Name);
        await expect(derivedCompontenLocator).toContainText(transferE1Name);
        await expect(derivedCompontenLocator).toContainText(transferE2Name);
        await expect(derivedCompontenLocator).toContainText(transferE3Name);

        // clear all button missing
        //await compontenLocator.getByRole('button', { name: '󰅖' }).click();
        await compontenLocator.getByRole('button', { name: transferE1Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);
        await compontenLocator.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);
        await compontenLocator.getByRole('button', { name: transferE3Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);

        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TCT_V_ACTIONS.update.id), /.*get$/); 

        // check
        await expect(compontenLocator).not.toContainText(transferE1Name);
        await expect(compontenLocator).not.toContainText(transferE2Name);
        await expect(compontenLocator).not.toContainText(transferE3Name);
        await expect(derivedCompontenLocator).not.toContainText(transferE1Name);
        await expect(derivedCompontenLocator).not.toContainText(transferE2Name);
        await expect(derivedCompontenLocator).not.toContainText(transferE3Name);

        // create
        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE1Name);
        await page.waitForTimeout(800);
        await page.getByTestId(TransferObjectETransferObject_Form.actions.create.id).click();
        await page.waitForTimeout(200);

        // create
        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2Name);
        await page.waitForTimeout(800);
        await page.getByTestId(TransferObjectETransferObject_Form.actions.create.id).click();
        await page.waitForTimeout(200);

        // create
        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE3Name);
        await page.waitForTimeout(800);
        await page.getByTestId(TransferObjectETransferObject_Form.actions.create.id).click();
        await page.waitForTimeout(200);

        await compontenLocator.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TCT_V_ACTIONS.update.id), /.*get$/); 

        // //check
        await expect(compontenLocator).toContainText(transferE1Name);
        await expect(compontenLocator).not.toContainText(transferE2Name);
        await expect(compontenLocator).toContainText(transferE3Name);
        await expect(derivedCompontenLocator).toContainText(transferE1Name);
        await expect(derivedCompontenLocator).not.toContainText(transferE2Name);
        await expect(derivedCompontenLocator).toContainText(transferE3Name);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByRole('button', { name: transferE1Name , exact : true}), /.*get$/);
        await expect(page.getByRole('main')).toContainText(transferE1Name);

    });

    // Create is not enable in the tag component
    test('Test Collection Aggregation Association Tag componenet (create, remove, removeAll) (TransferC) in Page', async ({ page }) => {
        
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC3Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE1Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage4.id), /.*~list$/); 

        await page.getByTestId(TC_T.toolbarActions.create.id).click();
        await page.getByTestId(TC_F.field.id).locator('input').fill(transferC2Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TC_F_ACTIONS.create.id), /.*list$/); 

        await page.getByTestId(TC_T.toolbarActions.create.id).click();
        await page.getByTestId(TC_F.field.id).locator('input').fill(transferC3Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TC_F_ACTIONS.create.id), /.*list$/); 

        await prepareOwner(page, transferAName, transferC1Name, transferE1Name);

        const compontenLocator = page.getByTestId(TagContainerTransferTagContainerTransfer_View_Edit.tagContainerTransfer_View_Edit.manyAggregationAssociation._id).first();
        const componteInputLocator = page.getByTestId(TagContainerTransferTagContainerTransfer_View_Edit.tagContainerTransfer_View_Edit.manyAggregationAssociation._id).first().locator(" .MuiInputBase-root > input").first();

        const derivedCompontenLocator = page.getByTestId(TagContainerTransferTagContainerTransfer_View_Edit.tagContainerTransfer_View_Edit.manyDerivedAggregationAssociation._id).first();

        await expect(compontenLocator).toContainText(transferC1Name);

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferC2Name)])
        await page.waitForTimeout(800);
        await page.getByRole('option', { name: transferC2Name }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TCT_V_ACTIONS.update.id), /.*get$/); 

        // check
        await expect(compontenLocator).toContainText(transferC1Name);
        await expect(compontenLocator).toContainText(transferC2Name);
        await expect(derivedCompontenLocator).toContainText(transferC1Name);
        await expect(derivedCompontenLocator).toContainText(transferC2Name);

        await selectTagElement(page, 0, transferC3Name);
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TCT_V_ACTIONS.update.id), /.*get$/); 

        // check
        await expect(compontenLocator).toContainText(transferC1Name);
        await expect(compontenLocator).toContainText(transferC2Name);
        await expect(compontenLocator).toContainText(transferC3Name);
        await expect(derivedCompontenLocator).toContainText(transferC1Name);
        await expect(derivedCompontenLocator).toContainText(transferC2Name);
        await expect(derivedCompontenLocator).toContainText(transferC3Name);

        // clear all
        // await compontenLocator.getByRole('button', { name: '󰅖' }).click();
        await compontenLocator.getByRole('button', { name: transferC1Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);
        await compontenLocator.getByRole('button', { name: transferC2Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);
        await compontenLocator.getByRole('button', { name: transferC3Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);

        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TCT_V_ACTIONS.update.id), /.*get$/); 

        // check
        await expect(compontenLocator).not.toContainText(transferC1Name);
        await expect(compontenLocator).not.toContainText(transferC2Name);
        await expect(compontenLocator).not.toContainText(transferC3Name);
        await expect(derivedCompontenLocator).not.toContainText(transferC1Name);
        await expect(derivedCompontenLocator).not.toContainText(transferC2Name);
        await expect(derivedCompontenLocator).not.toContainText(transferC3Name);

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferC1Name)])
        await page.waitForTimeout(800);
        await page.getByRole('option', { name: transferC1Name }).click();
        await page.waitForTimeout(200);

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferC2Name)])
        await page.waitForTimeout(800);
        await page.getByRole('option', { name: transferC2Name }).click();
        await page.waitForTimeout(200);

        await selectTagElement(page, 0, transferC3Name);
        await page.waitForTimeout(200);

        await compontenLocator.getByRole('button', { name: transferC2Name , exact : true}).locator(`> svg`).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TCT_V_ACTIONS.update.id), /.*get$/); 

        // //check
        await expect(compontenLocator).toContainText(transferC1Name);
        await expect(compontenLocator).not.toContainText(transferC2Name);
        await expect(compontenLocator).toContainText(transferC3Name);
        await expect(derivedCompontenLocator).toContainText(transferC1Name);
        await expect(derivedCompontenLocator).not.toContainText(transferC2Name);
        await expect(derivedCompontenLocator).toContainText(transferC3Name);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByRole('button', { name: transferC1Name , exact : true}), /.*get$/);
        await expect(page.getByRole('main')).toContainText(transferC1Name);

    });

    test('Test Collection Transient Tag componenet (add, remove, removeAll) (TransferE) on View Page', async ({ page }) => {
        
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE3Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage2.id), /.*~list$/); 

        await page.getByTestId(TE_T.toolbarActions.create.id).click();
        await page.getByTestId(TE_F.field.id).locator('input').fill(transferE2Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TE_F_ACTIONS.create.id), /.*list$/); 

        await page.getByTestId(TE_T.toolbarActions.create.id).click();
        await page.getByTestId(TE_F.field.id).locator('input').fill(transferE3Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TE_F_ACTIONS.create.id), /.*list$/); 

        await prepareOwner(page, transferAName, transferC1Name, transferE1Name);

        await page.waitForTimeout(200);

        const compontenLocator = page.getByTestId(TagContainerTransferTagContainerTransfer_View_Edit.tagContainerTransfer_View_Edit.manyTransient._id).first();
        const componteInputLocator = page.getByTestId(TagContainerTransferTagContainerTransfer_View_Edit.tagContainerTransfer_View_Edit.manyTransient._id).first().locator(" .MuiInputBase-root > input").first();

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferE2Name)])
        await page.waitForTimeout(800);
        await page.getByRole('option', { name: transferE2Name }).click();
        await page.waitForTimeout(200);

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferE1Name)])
        await page.waitForTimeout(800);
        await page.getByRole('option', { name: transferE1Name }).click();
        await page.waitForTimeout(200);

        // check
        await expect(compontenLocator).toContainText(transferE1Name);
        await expect(compontenLocator).toContainText(transferE2Name);

        await selectTagElement(page, 2, transferE3Name);
        await page.waitForTimeout(200);

        // check
        await expect(compontenLocator).toContainText(transferE1Name);
        await expect(compontenLocator).toContainText(transferE2Name);
        await expect(compontenLocator).toContainText(transferE3Name);

        // clear all
        // await compontenLocator.getByRole('button', { name: '󰅖' }).click();
        await compontenLocator.getByRole('button', { name: transferE1Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);
        await compontenLocator.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);
        await compontenLocator.getByRole('button', { name: transferE3Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);

        // check
        await expect(compontenLocator).not.toContainText(transferE1Name);
        await expect(compontenLocator).not.toContainText(transferE2Name);
        await expect(compontenLocator).not.toContainText(transferE3Name);

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferE1Name)])
        await page.waitForTimeout(800);
        await page.getByRole('option', { name: transferE1Name }).click();
        await page.waitForTimeout(200);

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferE2Name)])
        await page.waitForTimeout(800);
        await page.getByRole('option', { name: transferE2Name }).click();
        await page.waitForTimeout(200);

        await selectTagElement(page, 2, transferE3Name);
        await page.waitForTimeout(200);

        await compontenLocator.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();
        await page.waitForTimeout(200);
        
        // //check
        await expect(compontenLocator).toContainText(transferE1Name);
        await expect(compontenLocator).not.toContainText(transferE2Name);
        await expect(compontenLocator).toContainText(transferE3Name);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TCT_V_ACTIONS.update.id), /.*list$/); 
        
        await expect(compontenLocator).not.toContainText(transferE1Name);
        await expect(compontenLocator).not.toContainText(transferE2Name);
        await expect(compontenLocator).not.toContainText(transferE3Name);
    });

    // Association Tag components
    test('Test Collection Association Composition Tag componenet (create, remove, removeAll) (TransferE) in Page', async ({ page }) => {
        
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE3Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE4Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);

        await prepareOwner(page, transferAName, transferC1Name, transferE1Name);

        const compontenLocator = page.getByTestId(TagContainerTransferTagContainerTransfer_View_Edit.tagContainerTransfer_View_Edit.manyAssociationComposition._id).first();
        const derivedCompontenLocator = page.getByTestId(TagContainerTransferTagContainerTransfer_View_Edit.tagContainerTransfer_View_Edit.manyDerivedAssociationComposition._id).first();

        // create
        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*manyAssociationComposition\/~list$/); 

        // check
        await expect(compontenLocator).toContainText(transferE2Name);
        await expect(derivedCompontenLocator).toContainText(transferE2Name);

        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE3Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*manyAssociationComposition\/~list$/); 

        // check
        await expect(compontenLocator).toContainText(transferE2Name);
        await expect(compontenLocator).toContainText(transferE3Name);
        await expect(derivedCompontenLocator).toContainText(transferE2Name);
        await expect(derivedCompontenLocator).toContainText(transferE3Name);

        // clear all button missing
        //await compontenLocator.getByRole('button', { name: '󰅖' }).click();

        await compontenLocator.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id), /.*manyAssociationComposition\/~list$/);

        await compontenLocator.getByRole('button', { name: transferE3Name , exact : true}).locator(`> svg`).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id), /.*manyAssociationComposition\/~list$/);

        // check
        await expect(compontenLocator).not.toContainText(transferE2Name);
        await expect(compontenLocator).not.toContainText(transferE3Name);
        await expect(derivedCompontenLocator).not.toContainText(transferE2Name);
        await expect(derivedCompontenLocator).not.toContainText(transferE3Name);

        // create
        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*manyAssociationComposition\/~list$/);
        await page.waitForTimeout(200);
        // create
        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE3Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*manyAssociationComposition\/~list$/);
        await page.waitForTimeout(200);

        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE4Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*manyAssociationComposition\/~list$/);
        await page.waitForTimeout(200);

        await compontenLocator.getByRole('button', { name: transferE2Name , exact : true}).locator(`> svg`).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id), /.*manyAssociationComposition\/~list$/);

        await page.waitForTimeout(200);
        // check
        await expect(compontenLocator).not.toContainText(transferE2Name);
        await expect(compontenLocator).toContainText(transferE3Name);
        await expect(compontenLocator).toContainText(transferE4Name);
        await expect(derivedCompontenLocator).not.toContainText(transferE2Name);
        await expect(derivedCompontenLocator).toContainText(transferE3Name);
        await expect(derivedCompontenLocator).toContainText(transferE4Name);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByRole('button', { name: transferE3Name , exact : true}), /.*get$/);
        await expect(page.getByRole('main')).toContainText(transferE3Name);

    });

    test('Test Collection Association Association Tag componenet (create, remove, removeAll) (TransferB) in View Page', async ({ page }) => {
        
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB3Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE1Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await Promise.all([page.waitForResponse(/.*judo-color-logo.png$/), page.goto('')]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage5.id), /.*~list$/); 

        await page.getByTestId(TB_T.toolbarActions.create.id).click();
        await page.getByTestId(TB_F.field.id).locator('input').fill(transferB1Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TB_F_ACTIONS.create.id), /.*list$/); 

        await prepareOwner(page, transferAName, transferC1Name, transferE1Name);

        const compontenLocator = page.getByTestId(TagContainerTransferTagContainerTransfer_View_Edit.tagContainerTransfer_View_Edit.manyAssociationAssociation._id).first();
        const componteInputLocator = page.getByTestId(TagContainerTransferTagContainerTransfer_View_Edit.tagContainerTransfer_View_Edit.manyAssociationAssociation._id).first().locator(" .MuiInputBase-root > input").first();

        const derivedCompontenLocator = page.getByTestId(TagContainerTransferTagContainerTransfer_View_Edit.tagContainerTransfer_View_Edit.manyDerivedAssociationAssociation._id).first();

        // await expect(compontenLocator).toContainText(transferB1Name);

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferB1Name)])
        await page.waitForTimeout(800);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('option', { name: transferB1Name }), /.*manyDerivedAssociationAssociation\/~list$/);
        await page.waitForTimeout(200);

        // check
        await expect(compontenLocator).toContainText(transferB1Name);
        await expect(derivedCompontenLocator).toContainText(transferB1Name);

        // create
        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB2Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*manyDerivedAssociationAssociation\/~list$/);
        await page.waitForTimeout(200);

        await compontenLocator.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB3Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*manyDerivedAssociationAssociation\/~list$/); 
        await page.waitForTimeout(200);

        // check
        await expect(compontenLocator).toContainText(transferB1Name);
        await expect(compontenLocator).toContainText(transferB2Name);
        await expect(compontenLocator).toContainText(transferB3Name);
        await expect(derivedCompontenLocator).toContainText(transferB1Name);
        await expect(derivedCompontenLocator).toContainText(transferB2Name);
        await expect(derivedCompontenLocator).toContainText(transferB3Name);

        // cleare all        
        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByRole('button', { name: '󰅖' }), /.*manyDerivedAssociationAssociation\/~list$/); 
        await page.waitForTimeout(200);

        // check
        await expect(compontenLocator).not.toContainText(transferB1Name);
        await expect(compontenLocator).not.toContainText(transferB2Name);
        await expect(compontenLocator).not.toContainText(transferB3Name);
        await expect(derivedCompontenLocator).not.toContainText(transferB1Name);
        await expect(derivedCompontenLocator).not.toContainText(transferB2Name);
        await expect(derivedCompontenLocator).not.toContainText(transferB3Name);

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferB1Name)])
        await page.waitForTimeout(800);
        await page.getByRole('option', { name: transferB1Name }).click();
        await page.waitForTimeout(200);

        await Promise.all([page.waitForResponse(/.*range$/), componteInputLocator.fill(transferB2Name)])
        await page.waitForTimeout(800);
        await page.getByRole('option', { name: transferB2Name }).click();
        await page.waitForTimeout(200);

        await selectTagElement(page, 1, transferB3Name, true);
        await page.waitForTimeout(200);

        // Remove
        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByRole('button', { name: transferB2Name , exact : true}).locator(`> svg`), /.*manyDerivedAssociationAssociation\/~list$/); 
        await page.waitForTimeout(200);

        //check
        await expect(compontenLocator).toContainText(transferB1Name);
        await expect(compontenLocator).not.toContainText(transferB2Name);
        await expect(compontenLocator).toContainText(transferB3Name);
        await expect(derivedCompontenLocator).toContainText(transferB1Name);
        await expect(derivedCompontenLocator).not.toContainText(transferB2Name);
        await expect(derivedCompontenLocator).toContainText(transferB3Name);

        await apiHelper.triggerAndWaitWithRegex(page, compontenLocator.getByRole('button', { name: transferB1Name , exact : true}), /.get$/);
        await expect(page.getByRole('main')).toContainText(transferB1Name);

    });


});
