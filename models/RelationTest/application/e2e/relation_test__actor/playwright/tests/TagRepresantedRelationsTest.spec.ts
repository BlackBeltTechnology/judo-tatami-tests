import { test, expect, type Page } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { TEST_DATA_PREFIX, openAddAndApplyFilters, openClearAndApplyFilters, applyFilters, addFilter } from './utils';

test.describe('Test the collection relations as tag component', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareOwner = async (page: Page, transferAName: string, transferB1Name: string, transferC1Name: string,  transferE1Name: string) => {

        await page.goto('');
        await page.getByRole('button', { name: 'TransferObjectB' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferB1Name);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: 'TransferObjectC' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferC1Name);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: 'TransferObjectE' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferE1Name);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await page.getByRole('button', { name: 'TagContainerTransfer' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();

        await page.getByRole('textbox', { name: 'Field' }).click();
        await page.getByRole('textbox', { name: 'Field' }).fill(transferAName);


        await page.getByRole('button', { name: '󰌷' }).first().click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferC1Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferC1Name }).click();
        await page.getByRole('button', { name: '󱫄 Add' }).click(); 

        await page.getByRole('button', { name: '󰌷' }).nth(1).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferB1Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferB1Name }).click();
        await page.getByRole('button', { name: '󱫄 Add' }).click(); 

        await page.getByRole('button', { name: '󰌷' }).nth(2).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferE1Name, type: 'text' },
        ], true);

        await page.getByRole('gridcell', { name: transferE1Name }).click();
        await page.getByRole('button', { name: '󱫄 Add' }).click(); 

        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Field', startOption: 'Like', option: 'Like', value: transferAName, type: 'text' },
        ], true);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: transferAName }), /.*~get$/)
    };    


    test('Test Single Optional Association/Association Table Component (TransferB)', async ({ page }) => {
        const transferAName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferB1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferC1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const transferE1Name = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareOwner(page, transferAName, transferB1Name, transferC1Name, transferE1Name);

    });


});