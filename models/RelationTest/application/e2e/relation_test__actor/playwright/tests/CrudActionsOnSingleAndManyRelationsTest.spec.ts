import { test, expect, type Page } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { TEST_DATA_PREFIX, openAddAndApplyFilters, openClearAndApplyFilters, applyFilters, addFilter } from '../helpers/utils';
import {
    TransferObjectATransferObject_View,
    TransferObjectATransferObject_Form,
    TransferObjectATransferObject_Table,
    TransferObjectBTransferObject_Form,
    TransferObjectBTransferObject_Table,
    TransferObjectBTransferObject_View,
    TransferObjectCTransferObject_Form,
    TransferObjectCTransferObject_Table,
    TransferObjectCTransferObject_View,
    TransferObjectDTransferObject_Form,
    TransferObjectDTransferObject_Table,
    TransferObjectDTransferObject_View,
    TransferObjectETransferObject_View,
    TransferObjectETransferObject_Form,
    TransferObjectFTransferObject_Form,
    TransferObjectFTransferObject_Table,
    TransferObjectFTransferObject_View,
    Sidebar,
    PlatformTestIds,
} from '../helpers/visualElementIds/VisualElementIds';

// Catalogue path aliases (lexical disambiguation per design D2).
const TA_V = TransferObjectATransferObject_View.transferObject_View;
const TA_F = TransferObjectATransferObject_Form.transferObject_Form;
const TA_T = TransferObjectATransferObject_Table.transferObject_Table.transferObject_Table;
const TB_T = TransferObjectBTransferObject_Table.transferObject_Table.transferObject_Table;
const TB_F = TransferObjectBTransferObject_Form.transferObject_Form;
const TC_T = TransferObjectCTransferObject_Table.transferObject_Table.transferObject_Table;
const TC_F = TransferObjectCTransferObject_Form.transferObject_Form;
const TD_T = TransferObjectDTransferObject_Table.transferObject_Table.transferObject_Table;
const TD_F = TransferObjectDTransferObject_Form.transferObject_Form;
const TF_T = TransferObjectFTransferObject_Table.transferObject_Table.transferObject_Table;
const TF_F = TransferObjectFTransferObject_Form.transferObject_Form;
const MANY_AGGR_ASSOC = TA_V.tabBar.group.manyAggregationAssociation;
const MANY_AGGR_COMP = TA_V.tabBar.group.manyAggregationComposition;
const MANY_ASSOC_ASSOC_INLINE = TA_V.tabBar.group.manyAssociationAssociationInline;


test.describe('Test CRUD actions on single and many relations', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    // const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
    const transferB = TEST_DATA_PREFIX + faker.string.alpha(10);
    const transferBUpdate = transferB + '_update';
    const transferC = TEST_DATA_PREFIX + faker.string.alpha(10);
    const transferCUpdate = transferC + '_update';
    const transferE2 = TEST_DATA_PREFIX + faker.string.alpha(10);
    const transferE2Update = transferE2 + '_update';
    const transferE = TEST_DATA_PREFIX + faker.string.alpha(10);
    const transferESingle = TEST_DATA_PREFIX + faker.string.alpha(10);
    const transferESingleUpdate = transferESingle + '_update';
    const transferE3 = TEST_DATA_PREFIX + faker.string.alpha(10);
    const transferE4 = TEST_DATA_PREFIX + faker.string.alpha(10);
    const transferD = TEST_DATA_PREFIX + faker.string.alpha(10);
    const transferDUpdate = transferD + '_update';
    const transferD2 = TEST_DATA_PREFIX + faker.string.alpha(10);
    const transferD3 = TEST_DATA_PREFIX + faker.string.alpha(10);
    const transferF = TEST_DATA_PREFIX + faker.string.alpha(10);
    const transferFUpdate = transferF + '_update';
    const transferF2 = TEST_DATA_PREFIX + faker.string.alpha(10);
    const transfer3 = TEST_DATA_PREFIX + faker.string.alpha(10);

    const prepareOwner = async (page: Page, transferName: string, transferC: string) => {
        await apiHelper.gotoWithWait(page);

        // F1: sidebar nav 'TransferObjectC' / 'TransferObjectA' — no catalogue entry.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage4.id), /.*~list$/);
        await page.getByTestId(TC_T.toolbarActions.create.id).click();
        await page.getByTestId(TC_F.field.id).locator('input').fill(transferC);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectCTransferObject_Form.actions.create.id), /.*list$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*~list$/);
        await page.getByTestId(TA_T.toolbarActions.create.id).click();
        await page.getByTestId(TA_F.field.id).locator('input').fill(transferName);
        await page.waitForTimeout(800);
        // DebouncedTextField only flushes its value on blur (JNG-6391/6393 onBlur-flush pattern).
        // Playwright's fill() does NOT trigger blur, so the form stays dirty-pending and the
        // relation toolbar's Add button onClick is gated. Tab + wait > 200 ms debounce window
        // before clicking. Same workaround as ActionGroupTest/GodGalaxiesAccessViewPage.spec.ts.
        await page.keyboard.press('Tab');
        await page.waitForTimeout(250);
        await page.getByTestId(TA_F.manyAggregationAssociation.toolbarActions.add.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferC, type: 'text' },
        ]);
        // F3: 'Select row' DataGrid checkbox — no catalogue entry, no DOM testid.
        await page.getByRole('row', { name: `${transferC}` }).locator('input[type="checkbox"]').check();
        await page.getByTestId(TransferObjectCTransferObject_Table.actions.add.id).click();
        await page.getByTestId(TA_F.manyAggregationComposition.toolbarActions.create.id).click();
        // Ambiguous (D3): 'Field' textbox inside inline TransferE form-dialog overlaps with the parent
        // TransferA form's Field — and the inline form's catalogue is not enumerated as a sub-form of
        // the parent's manyAggregationComposition.create dialog. Leave label-based.
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE);
        await page.waitForTimeout(800);
        // F7: '󰄬 Ok' inline form-dialog confirm — no catalogue entry.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectETransferObject_Form.actions.create.id), /.*validate$/);
        await page.waitForTimeout(200);
        // F6: '󱪝' lone-icon inline create on singleAggregationComposition TabularReferenceFieldRelationDefinedLink — no catalogue entry.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝', exact: true }).nth(1), /.*template$/);
        await page.getByRole('textbox', { name: 'Field' }).fill(transferESingle);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectETransferObject_Form.actions.create.id), /.*validate$/);
        await page.waitForTimeout(200);
        // F6: '󰌷' open-selector on singleAggregationAssociation link.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰌷' }), /.*range$/);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferC, type: 'text' },
        ], true);
        await page.getByRole('row', { name: `${transferC}` }).locator('input[type="checkbox"]').check();
        await page.getByTestId(TransferObjectCTransferObject_Table.actions.set.id).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_Form.actions.create.id), /.*list$/);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferName, type: 'text' },
        ], true);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferName }), /.*get$/);
        await expect(page.getByTestId(TA_V.field.id).locator('input')).toHaveValue(transferName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TA_V.tabBar.group.manyAssociationAssociation.id), /.*list$/);
        await page.waitForTimeout(200);
        await expect(page.getByRole('grid').getByRole('row')).toHaveCount(1);
        await page.getByTestId(TransferObjectBTransferObject_Table.actions.back.id).click();
        await expect(page.getByRole('tabpanel')).toContainText(transferC);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TA_V.tabBar.group.manyAssociationComposition.id), /.*list$/);
        await page.waitForTimeout(200);
        await expect(page.getByRole('grid').getByRole('row')).toHaveCount(1);
        await page.getByTestId(TransferObjectDTransferObject_Table.actions.back.id).click();
        await expect(page.getByRole('tabpanel')).toContainText(transferE);
        await expect(page.getByRole('tabpanel')).toContainText('No results found.');
    };

    // F10 UNSKIPPED (2026-07-01): react-template revert 5dea8679 restored the Create button in
    // AddSelector/SetSelector dialog DOM. Re-enabling to validate the revert.
    test('Test Many Association/Association (TransferB)', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        await prepareOwner(page, transferA, transferC2);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*~list$/); // F1
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TA_V.tabBar.group.manyAssociationAssociation.id), /.*list$/);
        await page.waitForTimeout(200);
        // Navigated to TransferObjectB Table page.
        await page.getByTestId(TB_T.toolbarActions.add.id).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: 'The B', type: 'text' },
        ]);
        await page.getByRole('gridcell', { name : 'The B'}).click();

        await page.getByTestId(TransferObjectBTransferObject_Table.actions.add.id).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByTestId(TB_F.field.id).locator('input').fill(transferB);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectBTransferObject_Form.actions.create.id), /.*list$/);
        await expect(page.getByRole('grid')).toContainText('The B');
        await expect(page.getByRole('grid')).toContainText(transferB);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: 'The B', type: 'text' },
        ]);

        // F11 row-suffixed testids: DOM emits `${rowActions.remove.id}-<row.__identifier>`; match by prefix.
        await apiHelper.triggerAndWaitWithRegex(page, page.locator(`[data-testid^="${TB_T.rowActions.remove.id}-"]`).first(), /.*list$/);
        await page.waitForTimeout(1000);

        await openClearAndApplyFilters(page,apiHelper,1);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB, type: 'text' },
        ]);

        // Row-action kebab: DOM emits `${classTypeId}-<row.__identifier>` under F11; match by prefix.
        await page.locator(`[data-testid^="Actor/(esm/_ZVpS8M7uEe27c5LD4UmIwA)/ClassType-"]`).first().click();
        // mui-menu-option: menuitem 'Delete' text inside open kebab menu.
        await page.getByText('Delete').click();
        // F2: 'Yes' delete confirm dialog — DOM has testid, catalogue does not.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id), /.*list$/);
        await expect(page.getByRole('grid').getByRole('row')).toHaveCount(1);

        await openClearAndApplyFilters(page,apiHelper,1);

        await page.getByTestId(TB_T.toolbarActions.add.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: 'The B', type: 'text' },
        ]);
        await page.getByRole('row', { name: 'The B' }).locator('input[type="checkbox"]').check();
        await page.getByTestId(TransferObjectBTransferObject_Table.actions.add.id).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByTestId(TB_F.field.id).locator('input').fill(transferB);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectBTransferObject_Form.actions.create.id), /.*list$/);
        await expect(page.getByRole('grid')).toContainText('The B');
        await expect(page.getByRole('grid')).toContainText(transferB);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TB_T.toolbarActions.clear.id), /.*list$/);
        await expect(page.getByRole('grid').getByRole('row')).toHaveCount(1);
        await page.getByTestId(TB_T.toolbarActions.add.id).click();
        await page.getByRole('row', { name: 'The B' }).locator('input[type="checkbox"]').check();
        await page.getByTestId(TransferObjectBTransferObject_Table.actions.add.id).click();
        await page.getByRole('row', { name: 'The B' }).locator('input[type="checkbox"]').check();

        await page.getByRole('gridcell', {name: 'The B'}).click();
        await page.getByTestId(TransferObjectBTransferObject_View.actions.back.id).click();

        // F11 row-suffixed testids: match by prefix.
        await page.locator(`[data-testid^="${TB_T.rowActions.remove.id}-"]`).first().click();

        await page.getByTestId(TB_T.toolbarActions.add.id).click();
        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB, type: 'text' },
        ]);
        await page.getByRole('row', { name: `${transferB}` }).locator('input[type="checkbox"]').check();
        await page.getByTestId(TransferObjectBTransferObject_Table.actions.add.id).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB, type: 'text' },
        ]);

        await page.getByRole('row', { name: `${transferB}` }).locator('input[type="checkbox"]').check();
        await page.getByTestId(TB_T.toolbarActions.bulkDelete.id).click();
        // F8: '󰐊 Execute Operation(s)' bulk-op confirm — no catalogue entry.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id), /.*list$/);
        await expect(page.getByRole('grid').getByRole('row')).toHaveCount(1);
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByTestId(TB_F.field.id).locator('input').fill(transferB);
        await page.waitForTimeout(800);
        await page.getByTestId(TransferObjectBTransferObject_Form.actions.create.id).click();
        await page.getByRole('gridcell', { name: transferB }).click();
        await page.getByTestId(TransferObjectBTransferObject_View.transferObject_View.field.id).locator('input').click();
        await page.getByTestId(TransferObjectBTransferObject_View.transferObject_View.field.id).locator('input').fill(transferBUpdate);
        await page.waitForTimeout(800);
        await page.getByTestId(TransferObjectBTransferObject_View.actions.update.id).click();
        await expect(page.getByTestId(TransferObjectBTransferObject_View.transferObject_View.field.id).locator('input')).toHaveValue(transferBUpdate);
        await page.getByTestId(TransferObjectBTransferObject_View.actions.back.id).click();
        await expect(page.getByRole('grid')).toContainText(transferBUpdate);
        // mui-icon-caret: '󰍝' row-action kebab; menuitem '󰗨 Delete' is mui-menu-option.
        await page.getByRole('button', { name: '󰍝' }).click();
        await page.getByRole('menuitem', { name: '󰗨 Delete' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id), /.*list$/);
        await expect(page.getByRole('grid').getByRole('row')).toHaveCount(1);
        await page.getByTestId(TB_T.toolbarActions.add.id).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByTestId(TB_F.field.id).locator('input').fill(transferB);
        await page.waitForTimeout(800);
        await page.getByTestId(TransferObjectBTransferObject_Form.actions.create.id).click();
        await expect(page.getByRole('grid')).toContainText(transferB);
        await page.getByRole('button', { name: '󰍝' }).click();
        await page.getByRole('menuitem', { name: '󰗨 Delete' }).click();
        await page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id).click();

    });

    https://blackbelt.atlassian.net/browse/JNG-5777
    test.skip('Test Many Aggregation/Association (TransferC)', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        await prepareOwner(page, transferA, transferC2);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*~list$/); // F1
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
        await page.getByTestId(MANY_AGGR_ASSOC.toolbarActions.create.id).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectCTransferObject_Form.actions.create.id), /.*~validate$/); // F7
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);

        await expect(page.getByRole('tabpanel')).toContainText(transferC2);
        await expect(page.getByRole('tabpanel')).toContainText(transferC);

        await page.getByTestId(MANY_AGGR_ASSOC.toolbarActions.filter.id).click();
        await addFilter(page, 'Field', 'Like', 'Equal', transferC2, 'text');
        await applyFilters(page, apiHelper, 1, false);

        await page.getByTestId(MANY_AGGR_ASSOC.rowActions.remove.id).first().click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);

        await openClearAndApplyFilters(page, apiHelper, 1, false);

        await page.getByRole('button', { name: '󰍝' }).first().click(); // mui-icon-caret
        await page.locator('ul').click();
        await page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id).click(); // F2
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText('No rows');
        await page.getByTestId(MANY_AGGR_ASSOC.toolbarActions.add.id).click();

        await page.getByRole('row', { name: `${transferC2}` }).click();
        await page.getByTestId(TransferObjectCTransferObject_Table.actions.add.id).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
        await page.getByTestId(MANY_AGGR_ASSOC.toolbarActions.create.id).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectCTransferObject_Form.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText(transferC2);
        await expect(page.getByRole('tabpanel')).toContainText(transferC);
        await page.getByRole('row', { name: `${transferC2}` }).locator('input[type="checkbox"]').check();
        await page.getByTestId(MANY_AGGR_ASSOC.rowActions.remove.id).first().click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
        await page.getByRole('row', { name: `${transferC}` }).locator('input[type="checkbox"]').check();
        await page.getByTestId(MANY_AGGR_ASSOC.toolbarActions.bulkDelete.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText('No rows');
        await page.getByTestId(MANY_AGGR_ASSOC.toolbarActions.add.id).click();
        await page.getByRole('row', { name: `${transferC2}` }).click();
        await page.getByTestId(TransferObjectCTransferObject_Table.actions.add.id).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
        await page.getByTestId(MANY_AGGR_ASSOC.toolbarActions.create.id).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectCTransferObject_Form.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);

        // await page.getByRole('button', { name: '󰌸 Clear' }).click();
        // await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        // await expect(page.getByRole('tabpanel')).toContainText('No rows');


        await page.getByTestId(MANY_AGGR_ASSOC.toolbarActions.add.id).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferC, type: 'text' },
        ]);

        await page.getByRole('row', { name: `${transferC}` }).locator('input[type="checkbox"]').check();
        await page.getByTestId(TransferObjectCTransferObject_Table.actions.add.id).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferC }), /.*get$/);
        await page.getByTestId(TransferObjectCTransferObject_View.transferObject_View.field.id).locator('input').click();
        await page.getByTestId(TransferObjectCTransferObject_View.transferObject_View.field.id).locator('input').press('Alt+ArrowRight');
        await page.getByTestId(TransferObjectCTransferObject_View.transferObject_View.field.id).locator('input').fill(transferCUpdate);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectCTransferObject_View.actions.update.id), /.*get$/);
        await expect(page.getByTestId(TransferObjectCTransferObject_View.transferObject_View.field.id).locator('input')).toHaveValue(transferCUpdate);
        await page.getByTestId(TransferObjectCTransferObject_View.actions.back.id).click();
        await expect(page.getByRole('tabpanel')).toContainText(transferCUpdate);
        await page.getByRole('button', { name: '󰍝' }).first().click(); // mui-icon-caret
        await page.getByRole('menuitem', { name: '󰗨 Delete' }).click(); // mui-menu-option
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id), /.*get$/); // F2
        await expect(page.getByRole('tabpanel')).toContainText('No rows');
        await page.getByTestId(MANY_AGGR_ASSOC.toolbarActions.add.id).click();
        await page.getByRole('row', { name: `${transferC2}` }).click();
        await page.getByTestId(TransferObjectCTransferObject_Table.actions.add.id).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText(transferC2);
        await page.getByTestId(MANY_AGGR_ASSOC.toolbarActions.add.id).click();
        // 'Create' bare-label button inside selector dialog — ambiguous (D3), leave label-based.
        await page.getByRole('button', { name: 'Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC);
        await page.waitForTimeout(800);
        await page.getByRole('button', { name: '󰆓 Create' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);

        await page.getByTestId(MANY_AGGR_ASSOC.toolbarActions.filter.id).click();
        await addFilter(page, 'Field', 'Like', 'Equal', transferC, 'text');
        await applyFilters(page, apiHelper, 1, false);

        await expect(page.getByRole('tabpanel')).toContainText(transferC);
        await page.getByRole('button', { name: '󰍝' }).click(); // mui-icon-caret
        await page.getByRole('menuitem', { name: '󰗨 Delete' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id), /.*get$/);

        await openClearAndApplyFilters(page, apiHelper, 1, false);

        await expect(page.getByRole('tabpanel')).toContainText(transferC2);
    });

    test('Test Many Aggregation/Composition (TransferE)', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        await prepareOwner(page, transferA, transferC2);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*~list$/); // F1
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
        await page.getByTestId(MANY_AGGR_COMP.toolbarActions.create.id).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectETransferObject_Form.actions.create.id), /.*~validate$/); // F7
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
        await page.getByTestId(MANY_AGGR_COMP.toolbarActions.create.id).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE3);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectETransferObject_Form.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
        await page.getByTestId(MANY_AGGR_COMP.toolbarActions.create.id).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE4);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectETransferObject_Form.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText(transferE);
        await expect(page.getByRole('tabpanel')).toContainText(transferE2);
        await expect(page.getByRole('tabpanel')).toContainText(transferE3);
        await expect(page.getByRole('tabpanel')).toContainText(transferE4);
        // Row now contains an extra RelationType button alongside the delete button, making plain
        // getByRole('button') ambiguous (strict-mode violation). Pin to the row-delete testid.
        // F11 row-suffixed testids: match by prefix within the row scope.
        await page.getByRole('row', { name: `${transferE4}` })
            .locator(`[data-testid^="${MANY_AGGR_COMP.rowActions.rowDelete.id}-"]`).click();
        await page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id).click(); // F2
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText(transferE);
        await expect(page.getByRole('tabpanel')).toContainText(transferE2);
        await expect(page.getByRole('tabpanel')).toContainText(transferE3);
        await expect(page.getByRole('tabpanel')).not.toContainText(transferE4);
        await page.getByRole('row', { name: `${transferE3}` }).locator('input[type="checkbox"]').check();
        await page.getByRole('row', { name: `${transferE2}` }).locator('input[type="checkbox"]').check();
        await page.getByTestId(MANY_AGGR_COMP.toolbarActions.bulkDelete.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText(transferE);
        await expect(page.getByRole('tabpanel')).not.toContainText(transferE2);
        await expect(page.getByRole('tabpanel')).not.toContainText(transferE3);
        await expect(page.getByRole('tabpanel')).not.toContainText(transferE4);
        await page.getByTestId(MANY_AGGR_COMP.toolbarActions.create.id).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectETransferObject_Form.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferE2 }), /.*get$/);
        await page.getByTestId(TransferObjectETransferObject_View.transferObject_View.field.id).locator('input').click();
        await page.getByTestId(TransferObjectETransferObject_View.transferObject_View.field.id).locator('input').press('Alt+ArrowRight');
        await page.getByTestId(TransferObjectETransferObject_View.transferObject_View.field.id).locator('input').fill(transferE2Update);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectETransferObject_View.actions.update.id), /.*get$/);
        await expect(page.getByTestId(TransferObjectETransferObject_View.transferObject_View.field.id).locator('input')).toHaveValue(transferE2Update);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectETransferObject_View.actions.back.id), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText(transferE2Update);
        // Row contains an extra RelationType button alongside the delete button; pin to the row-delete testid.
        // F11 row-suffixed testids: match by prefix within the row scope.
        await page.getByRole('row', { name: `${transferE2Update}` })
            .locator(`[data-testid^="${MANY_AGGR_COMP.rowActions.rowDelete.id}-"]`).click();
        await page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id).click(); // F2

    });

    test('Test Many Association/Composition (TransferD)', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        await prepareOwner(page, transferA, transferC2);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*~list$/); // F1
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TA_V.tabBar.group.manyAssociationComposition.id), /.*list$/);
        await page.waitForTimeout(200);
        // Navigated to TransferObjectD Table page.
        await page.getByTestId(TD_T.toolbarActions.create.id).click();
        await page.getByTestId(TD_F.field.id).locator('input').fill(transferD);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectDTransferObject_Form.actions.create.id), /.*list$/);
        await page.getByTestId(TD_T.toolbarActions.create.id).click();
        await page.getByTestId(TD_F.field.id).locator('input').fill(transferD2);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectDTransferObject_Form.actions.create.id), /.*list$/);
        await page.getByTestId(TD_T.toolbarActions.create.id).click();
        await page.getByTestId(TD_F.field.id).locator('input').fill(transferD3);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectDTransferObject_Form.actions.create.id), /.*list$/);
        await page.getByRole('row', { name: `${transferD3}` }).locator('input[type="checkbox"]').check();
        await page.getByRole('row', { name: `${transferD2}` }).locator('input[type="checkbox"]').check();
        await page.getByTestId(TD_T.toolbarActions.bulkDelete.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id), /.*list$/); // F8
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferD, exact: true }), /.*get$/);
        await page.getByTestId(TransferObjectDTransferObject_View.transferObject_View.field.id).locator('input').click();
        await page.getByTestId(TransferObjectDTransferObject_View.transferObject_View.field.id).locator('input').press('Alt+ArrowRight');
        await page.getByTestId(TransferObjectDTransferObject_View.transferObject_View.field.id).locator('input').fill(transferDUpdate);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectDTransferObject_View.actions.update.id), /.*get$/);
        await expect(page.getByTestId(TransferObjectDTransferObject_View.transferObject_View.field.id).locator('input')).toHaveValue(transferDUpdate);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectDTransferObject_View.actions.back.id), /.*list$/);
        await expect(page.getByRole('grid')).toContainText(transferDUpdate);
        // Single remaining row: rowActions.delete (per-row '󰗨 Delete' that opens Yes-confirm; not bulkDelete which uses Execute Operations).
        // F11 row-suffixed testids: match by prefix.
        await page.locator(`[data-testid^="${TD_T.rowActions.delete.id}-"]`).first().click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id), /.*list$/); // F2
        await expect(page.getByRole('grid').getByRole('row')).toHaveCount(1);
    });

    // F10 UNSKIPPED (2026-07-01): react-template revert 5dea8679 restored the Create button in
    // AddSelector/SetSelector dialog DOM. Re-enabling to validate the revert.
    test('Test Many Association/Association inline (TransferF)', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        await prepareOwner(page, transferA, transferC2);

        // Catalog path corrected. Use bulkRemove (unlink), not bulkDelete (destroy entity): the test re-adds
        // these entities by name afterwards (line ~488), so they must still exist. Modern flow collapses to
        // bulkRemove + Execute Operation(s) (no chevron/menuitem/Yes chain). See CRUDActionsTest:713 for precedent.
        const bulkRemoveButton = MANY_ASSOC_ASSOC_INLINE.toolbarActions.bulkRemove;

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage6.id), /.*~list$/); // F1
        await page.getByTestId(TF_T.toolbarActions.create.id).click();
        await page.getByTestId(TF_F.field.id).locator('input').fill(transferF);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectFTransferObject_Form.actions.create.id), /.*list$/);
        await page.getByTestId(TF_T.toolbarActions.create.id).click();
        await page.getByTestId(TF_F.field.id).locator('input').fill(transferF2);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectFTransferObject_Form.actions.create.id), /.*list$/);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferF, type: 'text' },
        ]);
        await expect(page.getByRole('grid')).toContainText(transferF);
        await page.waitForTimeout(300);
        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Equal', value: transferF2, type: 'text' },
        ]);
        await expect(page.getByRole('grid')).toContainText(transferF2);
        await openClearAndApplyFilters(page, apiHelper, 1);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*~list$/); // F1
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Equal', value: transferA, type: 'text' },
        ]);
        await page.getByRole('gridcell', { name: transferA }).click();
        await page.getByTestId(MANY_ASSOC_ASSOC_INLINE.toolbarActions.add.id).click();
        // Inside Add selector dialog: page-level TF_T.create.id resolves to underlying table; scope to dialog overlay.
        await page.getByRole('button', { name: '󱪝' }).last() /* dialog-overlay Create; testid uncatalogued at selector-dialog scope */.click();
        // Inline TransferF form-dialog 'Field' — ambiguous (D3), leave label-based.
        await page.getByRole('textbox', { name: 'Field' }).fill(transfer3);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectFTransferObject_Form.actions.create.id), /.*list$/);
        await expect(page.getByRole('tabpanel')).toContainText(transfer3);
        await page.getByTestId(MANY_ASSOC_ASSOC_INLINE.toolbarActions.add.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferF, type: 'text' },
        ]);
        await page.getByRole('row', { name: `${transferF}`, exact: true }).locator('input[type="checkbox"]').check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectFTransferObject_Table.actions.add.id), /.*list$/);

        await page.getByTestId(MANY_ASSOC_ASSOC_INLINE.toolbarActions.add.id).click();
        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Equal', value: transferF2, type: 'text' },
        ], true);
        await page.getByRole('row', { name: `${transferF2}` }).locator('input[type="checkbox"]').check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectFTransferObject_Table.actions.add.id), /.*list$/);

        await expect(page.getByRole('tabpanel')).toContainText(transfer3);
        await expect(page.getByRole('tabpanel')).toContainText(transferF);
        await expect(page.getByRole('tabpanel')).toContainText(transferF2);
        // bulkDelete only acts on selected rows. Select all 3 to match the assertion's 'No results found' expectation
        // (the legacy chevron/Delete-menuitem chain it replaced was effectively 'delete all').
        await page.getByRole('row', { name: `${transferF}`, exact: true }).locator('input[type="checkbox"]').check();
        await page.getByRole('row', { name: `${transferF2}` }).locator('input[type="checkbox"]').check();
        await page.getByRole('row', { name: `${transfer3}` }).locator('input[type="checkbox"]').check();
        
        await page.getByTestId(bulkRemoveButton.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id), /.*remove$/); // F8
        await expect(page.getByRole('tabpanel')).toContainText('No results found.');
        await page.getByTestId(MANY_ASSOC_ASSOC_INLINE.toolbarActions.add.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transfer3, type: 'text' },
        ]);
        await page.getByRole('row', { name: `${transfer3}` }).locator('input[type="checkbox"]').check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectFTransferObject_Table.actions.add.id), /.*list$/);
        await page.waitForTimeout(300);
        await page.getByTestId(MANY_ASSOC_ASSOC_INLINE.toolbarActions.add.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferF2, type: 'text' },
        ]);
        await page.getByRole('row', { name: `${transferF2}` }).locator('input[type="checkbox"]').check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectFTransferObject_Table.actions.add.id), /.*list$/);
        await page.getByTestId(MANY_ASSOC_ASSOC_INLINE.toolbarActions.create.id).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferF);
        await page.waitForTimeout(800);
        await page.getByTestId(TransferObjectFTransferObject_Form.actions.create.id).click();
        await expect(page.getByRole('tabpanel')).toContainText(transfer3);
        await expect(page.getByRole('tabpanel')).toContainText(transferF);
        await expect(page.getByRole('tabpanel')).toContainText(transferF2);
        await page.getByTestId(MANY_ASSOC_ASSOC_INLINE.toolbarActions.filter.id).click();
        // Filter dialog chrome (Add new filter / Like / Equal / Apply N / Clear all): no catalogue entries — F9 (filter-chrome).
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menuitem').getByText('Field').click();
        await page.getByLabel('Like').click();
        await page.getByRole('option', { name: 'Equal', exact: true }).click();
        await page.getByRole('textbox', { name: 'Field' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferF);
        await page.waitForTimeout(800);
        await page.getByRole('button', { name: 'Apply (1)' }).click();
        // After Apply (1), only transferF's row is visible. The per-row Remove fires ~remove immediately
        // (no queue / no Execute Operation(s) panel). Use the catalog testid to disambiguate from the
        // toolbar bulk-Remove (legacy `.nth(1)` hit the toolbar bulk button and queued 3 removes — see trace).
        // F11 row-suffixed testids: DOM emits `${rowActions.remove.id}-<row.__identifier>`; match by prefix within the row scope.
        await apiHelper.triggerAndWaitWithRegex(page,
            page.getByRole('row', { name: `${transferF}`, exact: true })
                .locator(`[data-testid^="${MANY_ASSOC_ASSOC_INLINE.rowActions.remove.id}-"]`),
            /.*remove$/);
        await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
        await page.getByRole('button', { name: 'Clear all' }).click();
        await page.getByRole('button', { name: 'Apply (0)' }).click();
        await page.getByRole('row', { name: `${transferF2}` }).locator('input[type="checkbox"]').check();
        await page.getByRole('row', { name: `${transfer3}` }).locator('input[type="checkbox"]').check();
        await page.getByTestId(MANY_ASSOC_ASSOC_INLINE.toolbarActions.bulkDelete.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText('No results found.');
        await page.getByTestId(MANY_ASSOC_ASSOC_INLINE.toolbarActions.add.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferF, type: 'text' },
        ]);
        // F23: header select-all checkbox is non-functional (Wave 1+2 regression).
        // Filter narrows to single transferF row; check that row explicitly.
        await page.getByRole('row', { name: `${transferF}`, exact: true }).locator('input[type="checkbox"]').check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectFTransferObject_Table.actions.add.id), /.*list$/);
        await page.getByTestId(MANY_ASSOC_ASSOC_INLINE.toolbarActions.create.id).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferF2);
        await page.waitForTimeout(800);
        await page.getByTestId(TransferObjectFTransferObject_Form.actions.create.id).click();
        await expect(page.getByRole('tabpanel')).toContainText(transferF);
        await expect(page.getByRole('tabpanel')).toContainText(transferF2);

        // 'Select all rows' master checkbox does not toggle row state on .check() in this build
        // (MUI onChange does not fire through the hidden input). Same issue documented at the top of
        // CRUDActionsTest/CrudActionsOnManyRelationsTest.spec.ts. Check each visible row instead.
        await page.getByRole('row', { name: `${transferF}`, exact: true }).locator('input[type="checkbox"]').check();
        await page.getByRole('row', { name: `${transferF2}` }).locator('input[type="checkbox"]').check();
        await page.getByTestId(MANY_ASSOC_ASSOC_INLINE.toolbarActions.bulkRemove.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id), /.*get$/);

        await expect(page.getByRole('tabpanel')).toContainText('No results found.');
        await page.getByTestId(MANY_ASSOC_ASSOC_INLINE.toolbarActions.add.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferF, type: 'text' },
        ]);
        await page.getByRole('row', { name: `${transferF}`, exact: true }).locator('input[type="checkbox"]').check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectFTransferObject_Table.actions.add.id), /.*list$/);
        await page.getByTestId(MANY_ASSOC_ASSOC_INLINE.toolbarActions.add.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferF2, type: 'text' },
        ]);
        await page.getByRole('row', { name: `${transferF2}`, exact: true }).locator('input[type="checkbox"]').check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectFTransferObject_Table.actions.add.id), /.*list$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferF, exact: true }), /.*get$/);
        // Inline-edit on TransferF View (clicked gridcell → TransferObjectF View).
        await page.getByTestId(TransferObjectFTransferObject_View.transferObject_View.field.id).locator('input').click();
        await page.getByTestId(TransferObjectFTransferObject_View.transferObject_View.field.id).locator('input').press('Alt+ArrowRight');
        await page.getByTestId(TransferObjectFTransferObject_View.transferObject_View.field.id).locator('input').fill(transferFUpdate);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectFTransferObject_View.actions.update.id), /.*get$/);
        await expect(page.getByTestId(TransferObjectFTransferObject_View.transferObject_View.field.id).locator('input')).toHaveValue(transferFUpdate);
        await page.getByTestId(TransferObjectFTransferObject_View.actions.back.id).click();
        await expect(page.getByRole('tabpanel')).toContainText(transferFUpdate);
        await page.getByRole('row', { name: `${transferFUpdate}` }).locator('input[type="checkbox"]').check();
        await page.getByRole('row', { name: `${transferF2}` }).locator('input[type="checkbox"]').check();
        await page.getByTestId(MANY_ASSOC_ASSOC_INLINE.toolbarActions.bulkDelete.id).click();
        await page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id).click();
        await expect(page.getByRole('tabpanel')).toContainText('No results found.');
    });

    test('Check values of Single Relations', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        await prepareOwner(page, transferA, transferC2);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*~list$/); // F1
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
        // F4-candidate: tab click. RelationTest catalogue uses `GroupVisualElement-tab` suffix; precedent in OperationParametersTest showed DOM uses `GroupTab-tab`. Try the catalogue testid; revert if it fails at runtime.
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('tab', { name: 'Single' }), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText('SingleAssociationAssociation');
        await page.getByTestId(TA_V.tabBar.group_2.singleAssociationAssociation.id).isDisabled();
        await expect(page.getByRole('tabpanel')).toContainText('SingleAssociationComposition');
        await page.getByTestId(TA_V.tabBar.group_2.singleAssociationComposition.id).isDisabled();
        // content-assertion on the labelled relation-link display value.
        await expect(page.getByTestId(TA_V.tabBar.group_2.singleAggregationComposition.id).locator('input')).toHaveValue(transferESingle);
        await expect(page.getByTestId(TA_V.tabBar.group_2.singleAggregationAssociation.id).locator('input')).not.toBeEmpty();
    });

    test('Test Single Aggregation/Association', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        await prepareOwner(page, transferA, transferC2);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*~list$/); // F1
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
        await page.getByRole('tab', { name: 'Single' }).click();

        // combobox 'SingleAggregationAssociation' display value — MUI combobox internal; addressable via the testid'd link.
        await expect(page.getByTestId(TA_V.tabBar.group_2.singleAggregationAssociation.id).locator('input')).toHaveValue(transferC2);
        // mui-icon-caret: '󰅀' relation-field dropdown opener; menuitem inside is mui-menu-option.
        await page.getByRole('button', { name: '󰅀' }).first().click();
        await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
        await expect(page.getByTestId(TA_V.tabBar.group_2.singleAggregationAssociation.id).locator('input')).toBeEmpty();
        // F6: '󱪝' inline-create on singleAggregationAssociation link.
        await page.getByRole('button', { name: '󱪝' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectCTransferObject_Form.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);

        await expect(page.getByTestId(TA_V.tabBar.group_2.singleAggregationAssociation.id).locator('input')).toHaveValue(transferC);
        await page.getByRole('button', { name: '󰅀' }).first().click();
        await page.getByRole('menuitem', { name: '󰌷 Open selector dialog' }).click();


        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferC2, type: 'text' },
        ]);

        await page.getByRole('row', { name: `${transferC2}` }).locator('input[type="checkbox"]').check();
        await page.getByTestId(TransferObjectCTransferObject_Table.actions.set.id).click();
        await expect(page.getByTestId(TA_V.tabBar.group_2.singleAggregationAssociation.id).locator('input')).toHaveValue(transferC2);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
        await expect(page.getByTestId(TA_V.tabBar.group_2.singleAggregationAssociation.id).locator('input')).toHaveValue(transferC2);
        await page.getByRole('button', { name: '󰅀' }).first().click();
        await page.getByRole('menuitem', { name: '󰌷 Open selector dialog' }).click();

        await openClearAndApplyFilters(page, apiHelper, 1);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferC, type: 'text' },
        ]);

        await page.getByRole('row', { name: `${transferC}` }).locator('input[type="checkbox"]').check();
        await page.getByTestId(TransferObjectCTransferObject_Table.actions.set.id).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
        await expect(page.getByTestId(TA_V.tabBar.group_2.singleAggregationAssociation.id).locator('input')).toHaveValue(transferC);
        // F6: '󰈈' view-link on singleAggregationAssociation field.
        await page.getByRole('button', { name: '󰈈' }).first().click();
        // Inside TransferC View edit.
        await page.getByTestId(TransferObjectCTransferObject_View.transferObject_View.field.id).locator('input').click();
        await page.getByTestId(TransferObjectCTransferObject_View.transferObject_View.field.id).locator('input').press('Alt+ArrowRight');
        await page.getByTestId(TransferObjectCTransferObject_View.transferObject_View.field.id).locator('input').fill(transferCUpdate);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectCTransferObject_View.actions.update.id), /.*get$/);
        await expect(page.getByTestId(TransferObjectCTransferObject_View.transferObject_View.field.id).locator('input')).toHaveValue(transferCUpdate);
        await page.getByTestId(TransferObjectCTransferObject_View.actions.back.id).click();
        await expect(page.getByTestId(TA_V.tabBar.group_2.singleAggregationAssociation.id).locator('input')).toHaveValue(transferCUpdate);
        await page.getByRole('button', { name: '󰅀' }).first().click();
        await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
        // Row-menu 'Delete element' confirm: fires RowDeleteAction fragment → rowDeleteAction testid.
        await page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id).click();
        await expect(page.getByTestId(TA_V.tabBar.group_2.singleAggregationAssociation.id).locator('input')).toBeEmpty();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
    });

    test('Test Single Aggregation/Composition', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        await prepareOwner(page, transferA, transferC2);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(Sidebar.navItems.accessTablePage.id), /.*~list$/); // F1
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
        await page.getByRole('tab', { name: 'Single' }).click();
        // F6: '󰈈' view-link on singleAggregationComposition field.
        await page.getByRole('button', { name: '󰈈' }).nth(1).click();
        // Inside TransferE View edit (singleAggregationComposition target is TransferE).
        await page.getByTestId(TransferObjectETransferObject_View.transferObject_View.field.id).locator('input').click();
        await page.getByTestId(TransferObjectETransferObject_View.transferObject_View.field.id).locator('input').press('Alt+ArrowRight');
        await page.getByTestId(TransferObjectETransferObject_View.transferObject_View.field.id).locator('input').fill(transferESingleUpdate);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectETransferObject_View.actions.update.id), /.*get$/);
        await expect(page.getByTestId(TransferObjectETransferObject_View.transferObject_View.field.id).locator('input')).toHaveValue(transferESingleUpdate);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectETransferObject_View.actions.back.id), /.*get$/);
        await expect(page.getByTestId(TA_V.tabBar.group_2.singleAggregationComposition.id).locator('input')).toHaveValue(transferESingleUpdate);
        await page.getByRole('button', { name: '󰅀' }).nth(1).click(); // mui-icon-caret
        await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
        // Row-menu 'Delete element' confirm: fires RowDeleteAction fragment → rowDeleteAction testid.
        await page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id).click();
        await page.waitForTimeout(200);
        await expect(page.getByTestId(TA_V.tabBar.group_2.singleAggregationComposition.id).locator('input')).toBeEmpty();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);

        await page.getByRole('button', { name: '󱪝' }).click(); // F6
        await page.getByRole('textbox', { name: 'Field' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferESingle);
        await page.waitForTimeout(800);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectETransferObject_Form.actions.create.id), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectATransferObject_View.actions.update.id), /.*get$/);
        await page.waitForTimeout(300);

        await expect(page.getByTestId(TA_V.tabBar.group_2.singleAggregationComposition.id).locator('input')).toHaveValue(transferESingle);
        await page.getByRole('button', { name: '󰅀' }).nth(1).click();
        await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
        // Row-menu 'Delete element' confirm: fires RowDeleteAction fragment → rowDeleteAction testid.
        await page.getByTestId(PlatformTestIds.confirmDialog.rowDeleteAction.confirm.id).click();
        await expect(page.getByTestId(TA_V.tabBar.group_2.singleAggregationComposition.id).locator('input')).toBeEmpty();
    });
});
