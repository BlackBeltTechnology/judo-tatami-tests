import { test, expect, type Page } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { TEST_DATA_PREFIX, openAddAndApplyFilters, openClearAndApplyFilters, applyFilters, addFilter } from '../helpers/utils';
import {
    InlineSingleAssociationsInlineSingleAssociations_Form,
    InlineSingleAssociationsInlineSingleAssociations_Table,
    InlineSingleAssociationsInlineSingleAssociations_View_Edit,
    TransferObjectBTransferObject_Form,
    TransferObjectBTransferObject_Table,
    TransferObjectBTransferObject_View,
    TransferObjectDTransferObject_Form,
    TransferObjectDTransferObject_View,
    Sidebar,
    PlatformTestIds,
} from '../helpers/visualElementIds/VisualElementIds';

// Catalogue path aliases (lexical disambiguation per design D2).
const ISA_F = InlineSingleAssociationsInlineSingleAssociations_Form.inlineSingleAssociations_Form;
const ISA_F_ACTIONS = InlineSingleAssociationsInlineSingleAssociations_Form.actions;
const ISA_T = InlineSingleAssociationsInlineSingleAssociations_Table.inlineSingleAssociations_Table.inlineSingleAssociations_Table;
const ISA_V = InlineSingleAssociationsInlineSingleAssociations_View_Edit.inlineSingleAssociations_View_Edit;
const TB_F = TransferObjectBTransferObject_Form.transferObject_Form;
const TB_F_ACTIONS = TransferObjectBTransferObject_Form.actions;
const TB_T = TransferObjectBTransferObject_Table.transferObject_Table.transferObject_Table;
const TB_T_ACTIONS = TransferObjectBTransferObject_Table.actions;
const TB_V = TransferObjectBTransferObject_View.transferObject_View;
const TB_V_ACTIONS = TransferObjectBTransferObject_View.actions;
const TD_F = TransferObjectDTransferObject_Form.transferObject_Form;
const TD_F_ACTIONS = TransferObjectDTransferObject_Form.actions;
const TD_V = TransferObjectDTransferObject_View.transferObject_View;
const TD_V_ACTIONS = TransferObjectDTransferObject_View.actions;

test.describe('Test the single association table component', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareOwner = async (page: Page, transferAName: string, transferB1Name: string, transferB2Name: string) => {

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

        await page.getByRole('button', { name: '󰌷' }).first().click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB1Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferB1Name }).click();
        await page.getByTestId(TB_T_ACTIONS.set.id).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󰌷' }).first().click();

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
    };

    test('Test Single Optional Association/Association Table Component (TransferB)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB3Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferAName, transferB1Name, transferB2Name);

        await expect(page.getByTestId(ISA_V.singleOpAssAssB.id).locator('input')).toHaveValue(transferB1Name);
        await expect(page.getByTestId(ISA_V.singleDerivedAssAssB.id).locator('input')).toHaveValue(transferB1Name);

        await page.getByRole('button', { name: '󰈈' }).first().click();
        await expect(page.getByTestId(TB_V.field.id).locator('input')).toHaveValue(transferB1Name);
        await page.getByTestId(TB_V_ACTIONS.back.id).click();

        await page.getByRole('button', { name: '󰅀' }).first().click();
        await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();

        await expect(page.getByTestId(ISA_V.singleOpAssAssB.id).locator('input')).toBeEmpty();
        await expect(page.getByTestId(ISA_V.singleDerivedAssAssB.id).locator('input')).toBeEmpty();

        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByTestId(TB_F.field.id).locator('input').fill(transferB3Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TB_F_ACTIONS.create.id), /.*get$/); 

        await expect(page.getByTestId(ISA_V.singleOpAssAssB.id).locator('input')).toHaveValue(transferB3Name);
        await expect(page.getByTestId(ISA_V.singleDerivedAssAssB.id).locator('input')).toHaveValue(transferB3Name);

        await page.getByRole('button', { name: '󰅀' }).first().click();
        await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
        // Row-menu 'Delete element' confirm: fires RowDeleteAction fragment → rowDeleteAction testid.
        await page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id).click();

        await expect(page.getByTestId(ISA_V.singleDerivedAssAssB.id).locator('input')).toBeEmpty();
        await expect(page.getByTestId(ISA_V.singleOpAssAssB.id).locator('input')).toBeEmpty();


        await page.getByRole('button', { name: '󰌷' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB1Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferB1Name }).click();
        await page.getByText('BackSet').click();
        await page.getByTestId(TB_T_ACTIONS.set.id).click();
        await page.waitForTimeout(200);
        await expect(page.getByTestId(ISA_V.singleOpAssAssB.id).locator('input')).toHaveValue(transferB1Name);
        await expect(page.getByTestId(ISA_V.singleDerivedAssAssB.id).locator('input')).toHaveValue(transferB1Name);

    });

    test('Test Single Required Association/Association Table Component (TransferB)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB3Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferAName, transferB1Name, transferB2Name);

        await expect(page.getByTestId(ISA_V.singleReqAssAssB.id).locator('input')).toHaveValue(transferB2Name);

        await page.getByRole('button', { name: '󰈈' }).first().click();
        await expect(page.getByTestId(TB_V.field.id).locator('input')).toHaveValue(transferB1Name);
        await page.getByTestId(TB_V_ACTIONS.back.id).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage5.id), /.*~list$/); 

        await page.getByTestId(TB_T.toolbarActions.create.id).click();
        await page.getByTestId(TB_F.field.id).locator('input').fill(transferB3Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TB_F_ACTIONS.create.id), /.*list$/); 

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage7.id), /.*~list$/); 

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*get$/);

        await page.getByRole('button', { name: '󰅀' }).nth(1).click();
        await page.getByRole('menuitem', { name: '󰌷 Open selector dialog' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB3Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferB3Name }).click();
        await page.getByText('BackSet').click();
        await page.getByTestId(TB_T_ACTIONS.set.id).click();
        await page.waitForTimeout(200);
        await expect(page.getByTestId(ISA_V.singleReqAssAssB.id).locator('input')).toHaveValue(transferB3Name);

    });

    test('Test Single Required Association/Association Table Component (TransferB) Form throw error if not set', async ({ page }) => {
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage5.id), /.*~list$/); 

        await page.getByTestId(TB_T.toolbarActions.create.id).click();
        await page.getByTestId(TB_F.field.id).locator('input').fill(transferB1Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TB_F_ACTIONS.create.id), /.*list$/); 

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage7.id), /.*~list$/); 
        await page.getByTestId(ISA_T.toolbarActions.create.id).click();
        await page.getByRole('button', { name: '󰌷' }).first().click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB1Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferB1Name }).click();
        await page.getByTestId(TB_T_ACTIONS.set.id).click();
        await page.waitForTimeout(200);
        await page.getByTestId(ISA_F_ACTIONS.create.id).click(); 

        await Promise.all([
            page.waitForResponse(resp => resp.url().includes('api/RelationTest/Actor/Actor/inlineSingleAssociations/~create') && resp.status() === 400),
            page.getByTestId(ISA_F_ACTIONS.create.id).click()
        ]);
        await expect(page.getByTestId(ISA_F_ACTIONS.create.id)).toBeVisible();

    });

    //https://blackbelt.atlassian.net/browse/JNG-5740
    test.skip('Test Single Derived Association/Association Table Component (TransferB)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB2Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferAName, transferB1Name, transferB2Name);

        await expect(page.getByTestId(ISA_V.singleOpAssAssB.id).locator('input')).toHaveValue(transferB1Name);
        await expect(page.getByTestId(ISA_V.singleDerivedAssAssB.id).locator('input')).toHaveValue(transferB1Name);


        await page.getByRole('button', { name: '󰈈' }).nth(2).click();
        await expect(page.getByTestId(TB_V.field.id).locator('input')).toHaveValue(transferB1Name);
        await page.getByTestId(TB_V_ACTIONS.back.id).click();

        await page.getByRole('button', { name: '󰅀' }).nth(2).click();
        await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
        // Row-menu 'Delete element' confirm: fires RowDeleteAction fragment → rowDeleteAction testid.
        await page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id).click();


        await expect(page.getByTestId(ISA_V.singleDerivedAssAssB.id).locator('input')).toBeEmpty();
        await expect(page.getByTestId(ISA_V.singleOpAssAssB.id).locator('input')).toBeEmpty();

    });

    test('Test Single Optional Compostition/Association Table Component (TransferD)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferD1Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferAName, transferB1Name, transferB2Name);

        await page.getByRole('button', { name: '󱪝' }).click();
        await page.getByTestId(TD_F.field.id).locator('input').fill(transferD1Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TD_F_ACTIONS.create.id), /.*get$/); 

        await expect(page.getByTestId(ISA_V.singleOpCompAssD.id).locator('input')).toHaveValue(transferD1Name);
        await expect(page.getByTestId(ISA_V.singleOpCompAssD.id).locator('input')).toHaveValue(transferD1Name);

        await page.getByRole('button', { name: '󰈈' }).nth(3).click();
        await expect(page.getByTestId(TD_V.field.id).locator('input')).toHaveValue(transferD1Name);
        await page.getByTestId(TD_V_ACTIONS.back.id).click();

        await expect(page.getByTestId(ISA_V.singleDerivedCompAssB.id).locator('input')).toHaveValue(transferD1Name);

        await page.getByRole('button', { name: '󰅀' }).nth(3).click();
        await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
        // Row-menu 'Delete element' confirm: fires RowDeleteAction fragment → rowDeleteAction testid.
        await page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id).click();

        await expect(page.getByTestId(ISA_V.singleOpCompAssD.id).locator('input')).toBeEmpty();
        await expect(page.getByTestId(ISA_V.singleDerivedCompAssB.id).locator('input')).toBeEmpty();
    });
    
    //https://blackbelt.atlassian.net/browse/JNG-5740
    test.skip('Test Single Derived Compostition/Association Table Component (TransferD)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferD1Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferAName, transferB1Name, transferB2Name);

        await page.getByRole('button', { name: '󱪝' }).click();
        await page.getByTestId(TD_F.field.id).locator('input').fill(transferD1Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TD_F_ACTIONS.create.id), /.*get$/); 

        await expect(page.getByTestId(ISA_V.singleOpCompAssD.id).locator('input')).toHaveValue(transferD1Name);
        await expect(page.getByTestId(ISA_V.singleOpCompAssD.id).locator('input')).toHaveValue(transferD1Name);

        await page.getByRole('button', { name: '󰈈' }).nth(4).click();
        await expect(page.getByTestId(TD_V.field.id).locator('input')).toHaveValue(transferD1Name);
        await page.getByTestId(TD_V_ACTIONS.back.id).click();

        await expect(page.getByTestId(ISA_V.singleDerivedCompAssB.id).locator('input')).toHaveValue(transferD1Name);

        await page.getByRole('button', { name: '󰅀' }).nth(4).click();
        await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
        // Row-menu 'Delete element' confirm: fires RowDeleteAction fragment → rowDeleteAction testid.
        await page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id).click();

        await expect(page.getByTestId(ISA_V.singleOpCompAssD.id).locator('input')).toBeEmpty();
        await expect(page.getByTestId(ISA_V.singleDerivedCompAssB.id).locator('input')).toBeEmpty();
    });


    // F10: tests the Create-from-AddSelector/OpenSelectorDialog flow. Wave 1+2 deliberately
    // hides OpenCreateFormAction-bound buttons in selector-dialog mode (see template comment in
    // judo-ui-react-template/src/main/resources/actor/src/components/table/LazyTable.tsx.hbs).
    // The Create button no longer exists inside the AddSelector/SetSelector dialog DOM, so no
    // testid (or label) can locate it. Re-enable when an equivalent flow is provided upstream.
    test.skip('Test Single Required Association/Association create overwrite in Table Component (TransferB)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB3Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferAName, transferB1Name, transferB2Name);

        await page.getByRole('button', { name: '󰅀' }).nth(1).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('menuitem', { name: '󰌷 Open selector dialog' }), /.*range$/);

        // Selector-dialog Create (uncatalogued at dialog scope; page-level TB_T.create.id resolves to overlaid table).
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝' }).last() /* dialog-overlay Create; testid uncatalogued at selector-dialog scope */, /.*template$/);
        await page.getByTestId(TB_F.field.id).locator('input').fill(transferB3Name);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TB_F_ACTIONS.create.id), /.*~get$/);

        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰈈' }).nth(1), /.*~get$/);
        await expect(page.getByTestId(TB_V.field.id).locator('input')).toHaveValue(transferB3Name);
        await page.getByTestId(TB_V_ACTIONS.back.id).click();

        await page.getByRole('button', { name: '󰅀' }).nth(1).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('menuitem', { name: '󰌷 Open selector dialog' }), /.*range$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB2Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferB2Name }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TB_T_ACTIONS.set.id), /.*~get$/);
        await expect(page.getByTestId(ISA_V.singleReqAssAssB.id).locator('input')).toHaveValue(transferB2Name);

    });

});
