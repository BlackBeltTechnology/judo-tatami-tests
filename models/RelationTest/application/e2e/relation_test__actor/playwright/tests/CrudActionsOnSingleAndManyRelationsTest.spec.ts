import { test, expect, type Page } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { TEST_DATA_PREFIX, openAddAndApplyFilters, openClearAndApplyFilters, applyFilters, addFilter } from '../helpers/utils';
import { TransferObjectATransferObject_View, TransferObjectATransferObject_Form } from '../helpers/visualElementIds/VisualElementIds';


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

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectC' }), /.*~list$/); 
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectA' }), /.*~list$/); 
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferName);
        // DebouncedTextField only flushes its value on blur (JNG-6391/6393 onBlur-flush pattern).
        // Playwright's fill() does NOT trigger blur, so the form stays dirty-pending and the
        // relation toolbar's Add button onClick is gated. Tab + wait > 200 ms debounce window
        // before clicking. Same workaround as ActionGroupTest/GodGalaxiesAccessViewPage.spec.ts.
        await page.keyboard.press('Tab');
        await page.waitForTimeout(250);
        await page.getByTestId(TransferObjectATransferObject_Form.transferObject_Form.manyAggregationAssociation.toolbarActions.add.id).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferC, type: 'text' },
        ]);
        await page.getByRole('row', { name: `Select row ${transferC}` }).getByLabel('Select row').check();
        await page.getByRole('dialog').last().getByRole('button', { name: '󱫄 Add' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).nth(1).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝', exact: true }).nth(1), /.*template$/);
        await page.getByRole('textbox', { name: 'Field' }).fill(transferESingle);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰌷' }), /.*range$/);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferC, type: 'text' },
        ], true);
        await page.getByRole('row', { name: `Select row ${transferC}` }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferName, type: 'text' },
        ], true);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferName }), /.*get$/);
        await expect(page.getByRole('textbox', { name: 'Field' })).toHaveValue(transferName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰠷 ManyAssociationAssociation' }), /.*list$/);
        await page.waitForTimeout(200);
        await expect(page.getByRole('grid').getByRole('row')).toHaveCount(1);
        await page.getByRole('button', { name: '󰁍 Back' }).click();
        await expect(page.getByRole('tabpanel')).toContainText(transferC);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰠷 ManyAssociationComposition' }), /.*list$/);
        await page.waitForTimeout(200);
        await expect(page.getByRole('grid').getByRole('row')).toHaveCount(1);
        await page.getByRole('button', { name: '󰁍 Back' }).click();
        await expect(page.getByRole('tabpanel')).toContainText(transferE);
        await expect(page.getByRole('tabpanel')).toContainText('No results found.');
    };

    test('Test Many Association/Association (TransferB)', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        await prepareOwner(page, transferA, transferC2);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectA' }), /.*~list$/); 
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰠷 ManyAssociationAssociation' }), /.*list$/);
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Add' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: 'The B', type: 'text' },
        ]);
        await page.getByRole('gridcell', { name : 'The B'}).click();

        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);
        await expect(page.getByRole('grid')).toContainText('The B');
        await expect(page.getByRole('grid')).toContainText(transferB);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: 'The B', type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰌸 Remove' }).first(), /.*list$/);
        await page.waitForTimeout(1000);

        await openClearAndApplyFilters(page,apiHelper,1);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB, type: 'text' },
        ]);

        await page.getByTestId('Actor/(esm/_ZVpS8M7uEe27c5LD4UmIwA)/ClassType').click();
        await page.getByText('Delete').click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes' }), /.*list$/);
        await expect(page.getByRole('grid').getByRole('row')).toHaveCount(1);

        await openClearAndApplyFilters(page,apiHelper,1);

        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: 'The B', type: 'text' },
        ]);
        await page.getByRole('row', { name: 'Select row The B' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);
        await expect(page.getByRole('grid')).toContainText('The B');
        await expect(page.getByRole('grid')).toContainText(transferB);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰌸 Clear' }), /.*list$/);
        await expect(page.getByRole('grid').getByRole('row')).toHaveCount(1);
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.getByRole('row', { name: 'Select row The B' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.getByRole('row', { name: 'Select row The B' }).getByLabel('Select row').check();

        await page.getByRole('gridcell', {name: 'The B'}).click();
        await page.getByRole('button', {name: 'Back'}).click();

        await page.getByRole('button', { name: '󰌸 Remove', exact: true }).first().click();

        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB, type: 'text' },
        ]);
        await page.getByRole('row', { name: `Select row ${transferB}` }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB, type: 'text' },
        ]);

        await page.getByRole('row', { name: `Select row ${transferB}` }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󰗨 Delete' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰐊 Execute Operation(s)' }), /.*list$/);
        await expect(page.getByRole('grid').getByRole('row')).toHaveCount(1);
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB);
        await page.getByRole('button', { name: '󰆓 Create' }).click();
        await page.getByRole('gridcell', { name: transferB }).click();
        await page.getByLabel('Field').click();
        await page.getByLabel('Field').fill(transferBUpdate);
        await page.getByRole('button', { name: '󰆓 Update' }).click();
        await expect(page.getByLabel('Field')).toHaveValue(transferBUpdate);
        await page.getByRole('button', { name: '󰁍 Back' }).click();
        await expect(page.getByRole('grid')).toContainText(transferBUpdate);
        await page.getByRole('button', { name: '󰍝' }).click();
        await page.getByRole('menuitem', { name: '󰗨 Delete' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes' }), /.*list$/);
        await expect(page.getByRole('grid').getByRole('row')).toHaveCount(1);
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB);
        await page.getByRole('button', { name: '󰆓 Create' }).click();
        await expect(page.getByRole('grid')).toContainText(transferB);
        await page.getByRole('button', { name: '󰍝' }).click();
        await page.getByRole('menuitem', { name: '󰗨 Delete' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();

    });

    https://blackbelt.atlassian.net/browse/JNG-5777
    test.skip('Test Many Aggregation/Association (TransferC)', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        await prepareOwner(page, transferA, transferC2);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectA' }), /.*~list$/); 
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
        await page.getByRole('button', { name: '󱪝 Create' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByRole('tabpanel')).toContainText(transferC2);
        await expect(page.getByRole('tabpanel')).toContainText(transferC);

        await page.getByRole('button', { name: '󰈲 Filter' }).first().click();
        await addFilter(page, 'Field', 'Like', 'Equal', transferC2, 'text');
        await applyFilters(page, apiHelper, 1, false);

        await page.getByRole('button', { name: '󰌸 Remove' }).first().click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await openClearAndApplyFilters(page, apiHelper, 1, false);

        await page.getByRole('button', { name: '󰍝' }).first().click();
        await page.locator('ul').click();
        await page.getByRole('button', { name: 'Yes' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText('No rows');
        await page.getByRole('button', { name: '󱫄 Add' }).first().click();

        await page.getByRole('row', { name: `Select row ${transferC2}` }).click();
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await page.getByRole('button', { name: '󱪝 Create' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText(transferC2);
        await expect(page.getByRole('tabpanel')).toContainText(transferC);
        await page.getByRole('row', { name: `Select row ${transferC2}` }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󰌸 Remove' }).first().click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await page.getByRole('row', { name: `Select row ${transferC}` }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText('No rows');
        await page.getByRole('button', { name: '󱫄 Add' }).first().click();
        await page.getByRole('row', { name: `Select row ${transferC2}` }).click();
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await page.getByRole('button', { name: '󱪝 Create' }).first().click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        // await page.getByRole('button', { name: '󰌸 Clear' }).click();
        // await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        // await expect(page.getByRole('tabpanel')).toContainText('No rows');


        await page.getByRole('button', { name: '󱫄 Add' }).first().click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferC, type: 'text' },
        ]);

        await page.getByRole('row', { name: `Select row ${transferC}` }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferC }), /.*get$/);
        await page.getByLabel('Field').click();
        await page.getByLabel('Field').press('Alt+ArrowRight');
        await page.getByLabel('Field').fill(transferCUpdate);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await expect(page.getByLabel('Field')).toHaveValue(transferCUpdate);
        await page.getByRole('button', { name: '󰁍 Back' }).click();
        await expect(page.getByRole('tabpanel')).toContainText(transferCUpdate);
        await page.getByRole('button', { name: '󰍝' }).first().click();
        await page.getByRole('menuitem', { name: '󰗨 Delete' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes' }), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText('No rows');
        await page.getByRole('button', { name: '󱫄 Add' }).first().click();
        await page.getByRole('row', { name: `Select row ${transferC2}` }).click();
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText(transferC2);
        await page.getByRole('button', { name: '󱫄 Add' }).first().click();
        await page.getByRole('button', { name: 'Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC);
        await page.getByRole('button', { name: '󰆓 Create' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await page.getByRole('button', { name: '󰈲 Filter' }).first().click();
        await addFilter(page, 'Field', 'Like', 'Equal', transferC, 'text');
        await applyFilters(page, apiHelper, 1, false);

        await expect(page.getByRole('tabpanel')).toContainText(transferC);
        await page.getByRole('button', { name: '󰍝' }).click();
        await page.getByRole('menuitem', { name: '󰗨 Delete' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes' }), /.*get$/);

        await openClearAndApplyFilters(page, apiHelper, 1, false);

        await expect(page.getByRole('tabpanel')).toContainText(transferC2);
    });

    test('Test Many Aggregation/Composition (TransferE)', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        await prepareOwner(page, transferA, transferC2);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectA' }), /.*~list$/); 
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
        await page.getByRole('button', { name: '󱪝 Create' }).nth(1).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await page.getByRole('button', { name: '󱪝 Create' }).nth(1).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE3);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await page.getByRole('button', { name: '󱪝 Create' }).nth(1).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE4);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText(transferE);
        await expect(page.getByRole('tabpanel')).toContainText(transferE2);
        await expect(page.getByRole('tabpanel')).toContainText(transferE3);
        await expect(page.getByRole('tabpanel')).toContainText(transferE4);
        // Row now contains an extra RelationType button alongside the delete button, making plain
        // getByRole('button') ambiguous (strict-mode violation). Pin to the row-delete testid.
        await page.getByRole('row', { name: `Select row ${transferE4}` })
            .getByTestId(TransferObjectATransferObject_View.transferObject_View.tabBar.group.manyAggregationComposition.rowActions.rowDelete.id).click();
        await page.getByRole('button', { name: 'Yes' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText(transferE);
        await expect(page.getByRole('tabpanel')).toContainText(transferE2);
        await expect(page.getByRole('tabpanel')).toContainText(transferE3);
        await expect(page.getByRole('tabpanel')).not.toContainText(transferE4);
        await page.getByRole('row', { name: `Select row ${transferE3}` }).getByLabel('Select row').check();
        await page.getByRole('row', { name: `Select row ${transferE2}` }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText(transferE);
        await expect(page.getByRole('tabpanel')).not.toContainText(transferE2);
        await expect(page.getByRole('tabpanel')).not.toContainText(transferE3);
        await expect(page.getByRole('tabpanel')).not.toContainText(transferE4);
        await page.getByRole('button', { name: '󱪝 Create' }).nth(1).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE2);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferE2 }), /.*get$/);
        await page.getByLabel('Field').click();
        await page.getByLabel('Field').press('Alt+ArrowRight');
        await page.getByLabel('Field').fill(transferE2Update);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await expect(page.getByLabel('Field')).toHaveValue(transferE2Update);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰁍 Back' }), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText(transferE2Update);
        // Row contains an extra RelationType button alongside the delete button; pin to the row-delete testid.
        await page.getByRole('row', { name: `Select row ${transferE2Update}` })
            .getByTestId(TransferObjectATransferObject_View.transferObject_View.tabBar.group.manyAggregationComposition.rowActions.rowDelete.id).click();
        await page.getByRole('button', { name: 'Yes' }).click();

    });

    test('Test Many Association/Composition (TransferD)', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        await prepareOwner(page, transferA, transferC2);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectA' }), /.*~list$/); 
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰠷 ManyAssociationComposition' }), /.*list$/);
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferD);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferD2);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferD3);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);
        await page.getByRole('row', { name: `Select row ${transferD3}` }).getByLabel('Select row').check();
        await page.getByRole('row', { name: `Select row ${transferD2}` }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󰗨 Delete' }).first().click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰐊 Execute Operation(s)' }), /.*list$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferD, exact: true }), /.*get$/);
        await page.getByLabel('Field').click();
        await page.getByLabel('Field').press('Alt+ArrowRight');
        await page.getByLabel('Field').fill(transferDUpdate);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await expect(page.getByLabel('Field')).toHaveValue(transferDUpdate);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰁍 Back' }), /.*list$/);
        await expect(page.getByRole('grid')).toContainText(transferDUpdate);
        await page.getByRole('button', { name: '󰗨 Delete' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes' }), /.*list$/);
        await expect(page.getByRole('grid').getByRole('row')).toHaveCount(1);
    });

    test('Test Many Association/Association inline (TransferF)', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        await prepareOwner(page, transferA, transferC2);

        // Catalog path corrected. Use bulkRemove (unlink), not bulkDelete (destroy entity): the test re-adds
        // these entities by name afterwards (line ~488), so they must still exist. Modern flow collapses to
        // bulkRemove + Execute Operation(s) (no chevron/menuitem/Yes chain). See CRUDActionsTest:713 for precedent.
        const bulkRemoveButton = TransferObjectATransferObject_View.transferObject_View.tabBar.group.manyAssociationAssociationInline.toolbarActions.bulkRemove;

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectF' }), /.*~list$/); 
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferF);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferF2);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);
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
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectA' }), /.*~list$/); 
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Equal', value: transferA, type: 'text' },
        ]);
        await page.getByRole('gridcell', { name: transferA }).click();
        await page.getByRole('button', { name: '󱫄 Add' }).nth(1).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transfer3);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);
        await expect(page.getByRole('tabpanel')).toContainText(transfer3);
        await page.getByRole('button', { name: '󱫄 Add' }).nth(1).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferF, type: 'text' },
        ]);
        await page.getByRole('row', { name: `Select row ${transferF}`, exact: true }).getByLabel('Select row').check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*list$/);

        await page.getByRole('button', { name: '󱫄 Add' }).nth(1).click();
        await openClearAndApplyFilters(page, apiHelper, 1);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Equal', value: transferF2, type: 'text' },
        ], true);
        await page.getByRole('row', { name: `Select row ${transferF2}` }).getByLabel('Select row').check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*list$/);

        await expect(page.getByRole('tabpanel')).toContainText(transfer3);
        await expect(page.getByRole('tabpanel')).toContainText(transferF);
        await expect(page.getByRole('tabpanel')).toContainText(transferF2);
        // bulkDelete only acts on selected rows. Select all 3 to match the assertion's 'No results found' expectation
        // (the legacy chevron/Delete-menuitem chain it replaced was effectively 'delete all').
        await page.getByRole('row', { name: `Select row ${transferF}`, exact: true }).getByLabel('Select row').check();
        await page.getByRole('row', { name: `Select row ${transferF2}` }).getByLabel('Select row').check();
        await page.getByRole('row', { name: `Select row ${transfer3}` }).getByLabel('Select row').check();
        
        await page.getByTestId(bulkRemoveButton.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰐊 Execute Operation(s)' }), /.*remove$/);
        await expect(page.getByRole('tabpanel')).toContainText('No results found.');
        await page.getByRole('button', { name: '󱫄 Add' }).nth(1).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transfer3, type: 'text' },
        ]);
        await page.getByRole('row', { name: `Select row ${transfer3}` }).getByLabel('Select row').check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*list$/);
        await page.waitForTimeout(300);
        await page.getByRole('button', { name: '󱫄 Add' }).nth(1).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferF2, type: 'text' },
        ]);
        await page.getByRole('row', { name: `Select row ${transferF2}` }).getByLabel('Select row').check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*list$/);
        await page.getByRole('button', { name: '󱪝 Create' }).nth(2).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferF);
        await page.getByRole('button', { name: '󰆓 Create' }).click();
        await expect(page.getByRole('tabpanel')).toContainText(transfer3);
        await expect(page.getByRole('tabpanel')).toContainText(transferF);
        await expect(page.getByRole('tabpanel')).toContainText(transferF2);
        await page.getByRole('button', { name: '󰈲 Filter' }).nth(2).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menuitem').getByText('Field').click();
        await page.getByLabel('Like').click();
        await page.getByRole('option', { name: 'Equal', exact: true }).click();
        await page.getByRole('textbox', { name: 'Field' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferF);
        await page.getByRole('button', { name: 'Apply (1)' }).click();
        // After Apply (1), only transferF's row is visible. The per-row Remove fires ~remove immediately
        // (no queue / no Execute Operation(s) panel). Use the catalog testid to disambiguate from the
        // toolbar bulk-Remove (legacy `.nth(1)` hit the toolbar bulk button and queued 3 removes — see trace).
        await apiHelper.triggerAndWaitWithRegex(page,
            page.getByRole('row', { name: `Select row ${transferF}`, exact: true })
                .getByTestId(TransferObjectATransferObject_View.transferObject_View.tabBar.group.manyAssociationAssociationInline.rowActions.remove.id),
            /.*remove$/);
        await page.getByRole('button', { name: '󰈲 Filter (1)' }).click();
        await page.getByRole('button', { name: 'Clear all' }).click();
        await page.getByRole('button', { name: 'Apply (0)' }).click();
        await page.getByRole('row', { name: `Select row ${transferF2}` }).getByLabel('Select row').check();
        await page.getByRole('row', { name: `Select row ${transfer3}` }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰐊 Execute Operation(s)' }), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText('No results found.');
        await page.getByRole('button', { name: '󱫄 Add' }).nth(1).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferF, type: 'text' },
        ]);
        await page.getByRole('checkbox', { name: 'Select row' }).check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*list$/);
        await page.getByRole('button', { name: '󱪝 Create' }).nth(2).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferF2);
        await page.getByRole('button', { name: '󰆓 Create' }).click();
        await expect(page.getByRole('tabpanel')).toContainText(transferF);
        await expect(page.getByRole('tabpanel')).toContainText(transferF2);

        // 'Select all rows' master checkbox does not toggle row state on .check() in this build
        // (MUI onChange does not fire through the hidden input). Same issue documented at the top of
        // CRUDActionsTest/CrudActionsOnManyRelationsTest.spec.ts. Check each visible row instead.
        await page.getByRole('row', { name: `Select row ${transferF}`, exact: true }).getByLabel('Select row').check();
        await page.getByRole('row', { name: `Select row ${transferF2}` }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󰌸 Remove selected' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰐊 Execute Operation(s)' }), /.*get$/);

        await expect(page.getByRole('tabpanel')).toContainText('No results found.');
        await page.getByRole('button', { name: '󱫄 Add' }).nth(1).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferF, type: 'text' },
        ]);
        await page.getByRole('row', { name: `Select row ${transferF}`, exact: true }).getByLabel('Select row').check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*list$/);
        await page.getByRole('button', { name: '󱫄 Add' }).nth(1).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferF2, type: 'text' },
        ]);
        await page.getByRole('row', { name: `Select row ${transferF2}`, exact: true }).getByLabel('Select row').check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Add' }), /.*list$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferF, exact: true }), /.*get$/);
        await page.getByLabel('Field').click();
        await page.getByLabel('Field').press('Alt+ArrowRight');
        await page.getByLabel('Field').fill(transferFUpdate);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await expect(page.getByLabel('Field')).toHaveValue(transferFUpdate);
        await page.getByRole('button', { name: '󰁍 Back' }).click();
        await expect(page.getByRole('tabpanel')).toContainText(transferFUpdate);
        await page.getByRole('row', { name: `Select row ${transferFUpdate}` }).getByLabel('Select row').check();
        await page.getByRole('row', { name: `Select row ${transferF2}` }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
        await expect(page.getByRole('tabpanel')).toContainText('No results found.');
    });

    test('Check values of Single Relations', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        await prepareOwner(page, transferA, transferC2);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectA' }), /.*~list$/); 
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('tab', { name: 'Single' }), /.*get$/);
        await expect(page.getByRole('tabpanel')).toContainText('SingleAssociationAssociation');
        await page.getByRole('tabpanel').getByRole('button', { name: 'SingleAssociationAssociation' }).isDisabled();
        await expect(page.getByRole('tabpanel')).toContainText('SingleAssociationComposition');
        await page.getByRole('tabpanel').getByRole('button', { name: 'SingleAssociationComposition' }).isDisabled();
        await expect(page.getByLabel('SingleAggregationComposition')).toHaveValue(transferESingle);
        await expect(page.getByRole('combobox', { name: 'SingleAggregationAssociation' })).not.toBeEmpty();
    });

    test('Test Single Aggregation/Association', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        await prepareOwner(page, transferA, transferC2);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectA' }), /.*~list$/); 
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
        await page.getByRole('tab', { name: 'Single' }).click();
    
        await expect(page.getByRole('combobox', { name: 'SingleAggregationAssociation' })).toHaveValue(transferC2);
        await page.getByRole('button', { name: '󰅀' }).first().click();
        await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await expect(page.getByRole('combobox', { name: 'SingleAggregationAssociation' })).toBeEmpty();
        await page.getByRole('button', { name: '󱪝' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await expect(page.getByRole('combobox', { name: 'SingleAggregationAssociation' })).toHaveValue(transferC);
        await page.getByRole('button', { name: '󰅀' }).first().click();
        await page.getByRole('menuitem', { name: '󰌷 Open selector dialog' }).click();


        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferC2, type: 'text' },
        ]);

        await page.getByRole('row', { name: `Select row ${transferC2}` }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await expect(page.getByRole('combobox', { name: 'SingleAggregationAssociation' })).toHaveValue(transferC2);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await expect(page.getByRole('combobox', { name: 'SingleAggregationAssociation' })).toHaveValue(transferC2);
        await page.getByRole('button', { name: '󰅀' }).first().click();
        await page.getByRole('menuitem', { name: '󰌷 Open selector dialog' }).click();

        await openClearAndApplyFilters(page, apiHelper, 1);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferC, type: 'text' },
        ]);

        await page.getByRole('row', { name: `Select row ${transferC}` }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await expect(page.getByRole('combobox', { name: 'SingleAggregationAssociation' })).toHaveValue(transferC);
        await page.getByRole('button', { name: '󰈈' }).first().click();
        await page.getByLabel('Field').click();
        await page.getByLabel('Field').press('Alt+ArrowRight');
        await page.getByLabel('Field').fill(transferCUpdate);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await expect(page.getByLabel('Field')).toHaveValue(transferCUpdate);
        await page.getByRole('button', { name: '󰁍 Back' }).click();
        await expect(page.getByRole('combobox', { name: 'SingleAggregationAssociation' })).toHaveValue(transferCUpdate);
        await page.getByRole('button', { name: '󰅀' }).first().click();
        await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();
        await expect(page.getByRole('combobox', { name: 'SingleAggregationAssociation' })).toBeEmpty();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
    });

    test('Test Single Aggregation/Composition', async ({ page }) => {
        const transferA = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        await prepareOwner(page, transferA, transferC2);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectA' }), /.*~list$/); 
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferA, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferA }), /.*get$/);
        await page.getByRole('tab', { name: 'Single' }).click();
        await page.getByRole('button', { name: '󰈈' }).nth(1).click();
        await page.getByLabel('Field').click();
        await page.getByLabel('Field').press('Alt+ArrowRight');
        await page.getByLabel('Field').fill(transferESingleUpdate);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await expect(page.getByLabel('Field')).toHaveValue(transferESingleUpdate);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰁍 Back' }), /.*get$/);
        await expect(page.getByLabel('SingleAggregationComposition')).toHaveValue(transferESingleUpdate);
        await page.getByRole('button', { name: '󰅀' }).nth(1).click();
        await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();
        await page.waitForTimeout(200);
        await expect(page.getByLabel('SingleAggregationComposition')).toBeEmpty();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);

        await page.getByRole('button', { name: '󱪝' }).click();
        await page.getByRole('textbox', { name: 'Field' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferESingle);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*get$/);
        await page.waitForTimeout(300);

        await expect(page.getByLabel('SingleAggregationComposition')).toHaveValue(transferESingle);
        await page.getByRole('button', { name: '󰅀' }).nth(1).click();
        await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();
        await expect(page.getByLabel('SingleAggregationComposition')).toBeEmpty();
    });
});
