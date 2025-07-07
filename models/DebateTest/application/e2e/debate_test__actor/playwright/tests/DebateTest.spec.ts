import { test, expect } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { TEST_DATA_PREFIX, openAddAndApplyFilters } from '../helpers/utils';

test.describe('Test CRUD on recursive Aggregation', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    test('Test Create, Update, Delete on recursive derived aggregation relations', async ({ page }) => {
        const title0 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description0 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description3 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description4 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description5 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description6 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description7 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description8 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const description9 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle0 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle3 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle4 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle5 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle6 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle7 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle8 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const argumentTitle9 = TEST_DATA_PREFIX + faker.string.alpha(10);

        await page.goto('');
        await page.getByRole('button', { name: 'DebateTO' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Title *').fill(title0);
        await page.getByLabel('Description *').click();
        await page.getByLabel('Description *').fill(description0);
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Title', startOption: 'Like', option: 'Equal', value: title0, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: title0 }), /.*get$/)

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createArgument' }), /.*~template$/);
        await page.getByRole('textbox', { name: 'Title' }).fill(argumentTitle0);
        await page.waitForTimeout(200);
        await page.getByLabel('Type').click();
        await page.getByRole('option', { name: 'PRO' }).click();
        await page.getByRole('textbox', { name: 'Description' }).click();
        await page.getByRole('textbox', { name: 'Description' }).fill(argumentTitle0);
        await page.getByRole('textbox', { name: 'Description' }).fill(description0);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createArgument' }), /.*~template$/);
        await page.waitForTimeout(200);
        await page.getByLabel('Type').click();
        await page.getByRole('option', { name: 'CON' }).click();
        await page.getByRole('textbox', { name: 'Title' }).click();
        await page.getByRole('textbox', { name: 'Title' }).fill(argumentTitle1);
        await page.getByRole('textbox', { name: 'Description' }).click();
        await page.getByRole('textbox', { name: 'Description' }).fill(description1);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: argumentTitle0, exact: true }), /.*get$/);
        await page.waitForTimeout(200);

        await expect(page.locator('input[name="voteUpCount"]')).toHaveValue('0');
        await expect(page.locator('input[name="voteDownCount"]')).toHaveValue('0');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 voteUp' }), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 voteUp' }), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 voteDown' }), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 voteUp' }), /.*~get$/);
        await page.waitForTimeout(200);

        await expect(page.locator('input[name="voteUpCount"]')).toHaveValue('3');
        await expect(page.locator('input[name="voteDownCount"]')).toHaveValue('1');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createArgument' }), /.*~template$/);
        await page.getByRole('textbox', { name: 'Title' }).fill(argumentTitle2);
        await page.waitForTimeout(200);
        await page.getByLabel('Type').click();
        await page.getByRole('option', { name: 'PRO' }).click();
        await page.getByRole('textbox', { name: 'Description' }).click();
        await page.getByRole('textbox', { name: 'Description' }).fill(description2);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);
        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createArgument' }), /.*~template$/);
        await page.getByRole('textbox', { name: 'Title' }).fill(argumentTitle3);
        await page.waitForTimeout(200);
        await page.getByLabel('Type').click();
        await page.getByRole('option', { name: 'PRO' }).click();
        await page.getByRole('textbox', { name: 'Description' }).click();
        await page.getByRole('textbox', { name: 'Description' }).fill(description3);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);
        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createArgument' }), /.*~template$/);
        await page.getByRole('textbox', { name: 'Title' }).fill(argumentTitle4);
        await page.waitForTimeout(200);
        await page.getByLabel('Type').click();
        await page.getByRole('option', { name: 'CON' }).click();
        await page.getByRole('textbox', { name: 'Description' }).click();
        await page.getByRole('textbox', { name: 'Description' }).fill(description4);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);
        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createArgument' }), /.*~template$/);
        await page.getByRole('textbox', { name: 'Title' }).fill(argumentTitle5);
        await page.waitForTimeout(200);
        await page.getByLabel('Type').click();
        await page.getByRole('option', { name: 'CON' }).click();
        await page.getByRole('textbox', { name: 'Description' }).click();
        await page.getByRole('textbox', { name: 'Description' }).fill(description5);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);
        await page.waitForTimeout(200);
        
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: argumentTitle2, exact: true }), /.*get$/)

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰁍 Back' }), /.*get$/);
        await page.waitForTimeout(200);

        await expect(page.getByRole('main')).toContainText(argumentTitle2);
        await expect(page.getByRole('main')).toContainText(argumentTitle3);
        await expect(page.getByRole('main')).toContainText(argumentTitle4);
        await expect(page.getByRole('main')).toContainText(argumentTitle5);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: argumentTitle2, exact: true }), /.*get$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 voteUp' }), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 voteDown' }), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 voteDown' }), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 voteDown' }), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 voteUp' }), /.*~get$/);
        await page.waitForTimeout(200);

        await expect(page.locator('input[name="voteUpCount"]')).toHaveValue('2');
        await expect(page.locator('input[name="voteDownCount"]')).toHaveValue('3');
        await expect(page.getByLabel('Title *')).toHaveValue(argumentTitle2);
        await expect(page.getByLabel('Description *')).toHaveValue(description2);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰁍 Back' }), /.*get$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: argumentTitle3, exact: true }), /.*get$/);

        await expect(page.getByLabel('Title *')).toHaveValue(argumentTitle3);
        await expect(page.getByLabel('Description *')).toHaveValue(description3);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰁍 Back' }), /.*get$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: argumentTitle4, exact: true }), /.*get$/);
        await page.waitForTimeout(200);

        await expect(page.getByLabel('Title *')).toHaveValue(argumentTitle4);
        await expect(page.getByLabel('Description *')).toHaveValue(description4);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 voteUp' }), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 voteUp' }), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 voteUp' }), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 voteUp' }), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 voteUp' }), /.*~get$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 voteDown' }), /.*~get$/);
        await page.waitForTimeout(200);

        await expect(page.locator('input[name="voteUpCount"]')).toHaveValue('5');
        await expect(page.locator('input[name="voteDownCount"]')).toHaveValue('1');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createArgument' }), /.*~template$/);
        await page.getByRole('textbox', { name: 'Title' }).fill(argumentTitle6);
        await page.waitForTimeout(200);
        await page.getByLabel('Type').click();
        await page.getByRole('option', { name: 'PRO' }).click();
        await page.getByRole('textbox', { name: 'Description' }).click();
        await page.getByRole('textbox', { name: 'Description' }).fill(description6);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);
        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createArgument' }), /.*~template$/);
        await page.getByRole('textbox', { name: 'Title' }).fill(argumentTitle7);
        await page.waitForTimeout(200);
        await page.getByLabel('Type').click();
        await page.getByRole('option', { name: 'CON' }).click();
        await page.getByRole('textbox', { name: 'Description' }).click();
        await page.getByRole('textbox', { name: 'Description' }).fill(description7);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);
        await page.waitForTimeout(200);

        await expect(page.getByRole('main')).toContainText(argumentTitle6);
        await expect(page.getByRole('main')).toContainText(argumentTitle7);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: argumentTitle6, exact: true }), /.*get$/);

        await expect(page.getByLabel('Title *')).toHaveValue(argumentTitle6);
        await expect(page.getByLabel('Description *')).toHaveValue(description6);
        await expect(page.locator('input[name="voteUpCount"]')).toHaveValue('0');
        await expect(page.locator('input[name="voteDownCount"]')).toHaveValue('0');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰁍 Back' }), /.*get$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰁍 Back' }), /.*get$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: argumentTitle2, exact: true }), /.*get$/)
        
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createArgument' }), /.*~template$/);
        await page.getByRole('textbox', { name: 'Title' }).fill(argumentTitle8);
        await page.getByRole('textbox', { name: 'Description' }).click();
        await page.getByRole('textbox', { name: 'Description' }).fill(description8);
        await page.waitForTimeout(200);
        await page.getByLabel('Type').click();
        await page.getByRole('option', { name: 'PRO' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 createArgument' }), /.*~template$/);
        await page.getByRole('textbox', { name: 'Title' }).fill(argumentTitle9);
        await page.waitForTimeout(200);
        await page.getByLabel('Type').click();
        await page.getByRole('option', { name: 'CON' }).click();
        await page.getByRole('textbox', { name: 'Description' }).click();
        await page.getByRole('textbox', { name: 'Description' }).fill(description9);
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

        await page.waitForTimeout(200);

        await expect(page.getByRole('main')).toContainText(argumentTitle8);
        await expect(page.getByRole('main')).toContainText(argumentTitle9);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰁍 Back' }), /.*get$/);

        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰁍 Back' }), /.*get$/);

        await page.getByRole('button', { name: '󰗨 Delete' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();
    });

});
