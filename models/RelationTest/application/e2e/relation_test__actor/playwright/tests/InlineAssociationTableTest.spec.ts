import { test, expect, type Page } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { TEST_DATA_PREFIX, openAddAndApplyFilters, openClearAndApplyFilters, applyFilters, addFilter } from '../helpers/utils';

test.describe('Test the single association table component', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareOwner = async (page: Page, transferAName: string, transferB1Name: string, transferB2Name: string) => {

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

        await page.getByRole('button', { name: '󰌷' }).first().click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB1Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferB1Name }).click();
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󰌷' }).first().click();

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
    };

    test('Test Single Optional Association/Association Table Component (TransferB)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB3Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferAName, transferB1Name, transferB2Name);

        await expect(page.getByRole('combobox', { name: 'SingleOpAssAssB' })).toHaveValue(transferB1Name);
        await expect(page.getByLabel('SingleDerivedAssAssB')).toHaveValue(transferB1Name);

        await page.getByRole('button', { name: '󰈈' }).first().click();
        await expect(page.getByLabel('Field')).toHaveValue(transferB1Name);
        await page.getByRole('button', { name: '󰁍 Back' }).click();

        await page.getByRole('button', { name: '󰅀' }).first().click();
        await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();

        await expect(page.getByRole('combobox', { name: 'SingleOpAssAssB' })).toBeEmpty();
        await expect(page.getByLabel('SingleDerivedAssAssB')).toBeEmpty();

        await page.getByRole('button', { name: '󱪝' }).first().click();
        await page.getByLabel('Field').fill(transferB3Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*get$/); 

        await expect(page.getByRole('combobox', { name: 'SingleOpAssAssB' })).toHaveValue(transferB3Name);
        await expect(page.getByLabel('SingleDerivedAssAssB')).toHaveValue(transferB3Name);

        await page.getByRole('button', { name: '󰅀' }).first().click();
        await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();

        await expect(page.getByLabel('SingleDerivedAssAssB')).toBeEmpty();
        await expect(page.getByRole('combobox', { name: 'SingleOpAssAssB' })).toBeEmpty();


        await page.getByRole('button', { name: '󰌷' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB1Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferB1Name }).click();
        await page.getByText('BackSet').click();
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await page.waitForTimeout(200);
        await expect(page.getByRole('combobox', { name: 'SingleOpAssAssB' })).toHaveValue(transferB1Name);
        await expect(page.getByLabel('SingleDerivedAssAssB')).toHaveValue(transferB1Name);

    });

    test('Test Single Required Association/Association Table Component (TransferB)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB3Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferAName, transferB1Name, transferB2Name);

        await expect(page.getByRole('combobox', { name: 'SingleReqAssAssB' })).toHaveValue(transferB2Name);

        await page.getByRole('button', { name: '󰈈' }).first().click();
        await expect(page.getByLabel('Field')).toHaveValue(transferB1Name);
        await page.getByRole('button', { name: '󰁍 Back' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectB' }), /.*~list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB3Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'InlineSingleAssociations' }), /.*~list$/); 

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*get$/);

        await page.getByRole('button', { name: '󰅀' }).nth(1).click();
        await page.getByRole('menuitem', { name: '󰌷 Open selector dialog' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB3Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferB3Name }).click();
        await page.getByText('BackSet').click();
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await page.waitForTimeout(200);
        await expect(page.getByRole('combobox', { name: 'SingleReqAssAssB' })).toHaveValue(transferB3Name);

    });

    test('Test Single Required Association/Association Table Component (TransferB) Form throw error if not set', async ({ page }) => {
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectB' }), /.*~list$/); 

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB1Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/); 

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'InlineSingleAssociations' }), /.*~list$/); 
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('button', { name: '󰌷' }).first().click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB1Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferB1Name }).click();
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󰆓 Create' }).click(); 

        await Promise.all([
            page.waitForResponse(resp => resp.url().includes('api/RelationTest/Actor/Actor/inlineSingleAssociations/~create') && resp.status() === 400),
            page.getByRole('button', { name: '󰆓 Create' }).click()
        ]);
        await expect(page.getByRole('button', { name: '󰆓 Create' })).toBeVisible();

    });

    //https://blackbelt.atlassian.net/browse/JNG-5740
    test.skip('Test Single Derived Association/Association Table Component (TransferB)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB2Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferAName, transferB1Name, transferB2Name);

        await expect(page.getByRole('combobox', { name: 'SingleOpAssAssB' })).toHaveValue(transferB1Name);
        await expect(page.getByLabel('SingleDerivedAssAssB')).toHaveValue(transferB1Name);


        await page.getByRole('button', { name: '󰈈' }).nth(2).click();
        await expect(page.getByLabel('Field')).toHaveValue(transferB1Name);
        await page.getByRole('button', { name: '󰁍 Back' }).click();

        await page.getByRole('button', { name: '󰅀' }).nth(2).click();
        await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();


        await expect(page.getByLabel('SingleDerivedAssAssB')).toBeEmpty();
        await expect(page.getByRole('combobox', { name: 'SingleOpAssAssB' })).toBeEmpty();

    });

    test('Test Single Optional Compostition/Association Table Component (TransferD)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferD1Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferAName, transferB1Name, transferB2Name);

        await page.getByRole('button', { name: '󱪝' }).click();
        await page.getByLabel('Field').fill(transferD1Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*get$/); 

        await expect(page.getByLabel('SingleOpCompAssD')).toHaveValue(transferD1Name);
        await expect(page.getByLabel('SingleOpCompAssD')).toHaveValue(transferD1Name);

        await page.getByRole('button', { name: '󰈈' }).nth(3).click();
        await expect(page.getByLabel('Field')).toHaveValue(transferD1Name);
        await page.getByRole('button', { name: '󰁍 Back' }).click();

        await expect(page.getByLabel('singleDerivedCompAssB')).toHaveValue(transferD1Name);

        await page.getByRole('button', { name: '󰅀' }).nth(3).click();
        await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();

        await expect(page.getByLabel('SingleOpCompAssD')).toBeEmpty();
        await expect(page.getByLabel('singleDerivedCompAssB')).toBeEmpty();
    });
    
    //https://blackbelt.atlassian.net/browse/JNG-5740
    test.skip('Test Single Derived Compostition/Association Table Component (TransferD)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferD1Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferAName, transferB1Name, transferB2Name);

        await page.getByRole('button', { name: '󱪝' }).click();
        await page.getByLabel('Field').fill(transferD1Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*get$/); 

        await expect(page.getByLabel('SingleOpCompAssD')).toHaveValue(transferD1Name);
        await expect(page.getByLabel('SingleOpCompAssD')).toHaveValue(transferD1Name);

        await page.getByRole('button', { name: '󰈈' }).nth(4).click();
        await expect(page.getByLabel('Field')).toHaveValue(transferD1Name);
        await page.getByRole('button', { name: '󰁍 Back' }).click();

        await expect(page.getByLabel('singleDerivedCompAssB')).toHaveValue(transferD1Name);

        await page.getByRole('button', { name: '󰅀' }).nth(4).click();
        await page.getByRole('menuitem', { name: '󰗨 Delete element' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();

        await expect(page.getByLabel('SingleOpCompAssD')).toBeEmpty();
        await expect(page.getByLabel('singleDerivedCompAssB')).toBeEmpty();
    });


    test('Test Single Required Association/Association create overwrite in Table Component (TransferB)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB3Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferAName, transferB1Name, transferB2Name);

        await page.getByRole('button', { name: '󰅀' }).nth(1).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('menuitem', { name: '󰌷 Open selector dialog' }), /.*range$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB3Name);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*~get$/);

        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰈈' }).nth(1), /.*~get$/);
        await expect(page.getByLabel('Field')).toHaveValue(transferB3Name);
        await page.getByRole('button', { name: '󰁍 Back' }).click();

        await page.getByRole('button', { name: '󰅀' }).nth(1).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('menuitem', { name: '󰌷 Open selector dialog' }), /.*range$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB2Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferB2Name }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱫄 Set' }), /.*~get$/);
        await expect(page.getByRole('combobox', { name: 'SingleReqAssAssB' })).toHaveValue(transferB2Name);

    });

});
