import { test, expect, type Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';


test.describe('Identifier Attributes Test', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    test('Check the Identifier validation errors ', async ({ page }) => {
        await page.goto('');
        await page.getByRole('button', { name: 'EntityWithUniqueAttribute' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'UniqueString' }).click();
        await page.getByRole('textbox', { name: 'UniqueString' }).fill('str');
        await page.getByRole('checkbox', { name: 'UniqueBoolean' }).check();
        await page.getByPlaceholder('MM/DD/YYYY', { exact: true }).click();
        await page.getByPlaceholder('MM/DD/YYYY', { exact: true }).fill('01/5/2024');
        await page.getByRole('textbox', { name: 'UniqueDouble' }).click();
        await page.getByRole('textbox', { name: 'UniqueDouble' }).fill('1.234');
        await page.getByRole('textbox', { name: 'UniqueEmail' }).click();
        await page.getByRole('textbox', { name: 'UniqueEmail' }).fill('test@mail.com');
        await page.getByRole('textbox', { name: 'UniqueFloat' }).click();
        await page.getByRole('textbox', { name: 'UniqueFloat' }).fill('1.234');
        await page.getByRole('textbox', { name: 'UniqueInteger' }).click();
        await page.getByRole('textbox', { name: 'UniqueInteger' }).fill('123');
        await page.getByRole('textbox', { name: 'UniqueLong' }).click();
        await page.getByRole('textbox', { name: 'UniqueLong' }).fill('12,312,312,3123');
        await page.getByRole('textbox', { name: 'UniquePhone' }).click();
        await page.getByRole('textbox', { name: 'UniquePhone' }).fill('+36209844459');
        await page.getByLabel('UniqueText').click();
        await page.getByLabel('UniqueText').fill('text');
        await page.getByPlaceholder('hh:mm:ss', { exact: true }).click();
        await page.getByPlaceholder('hh:mm:ss', { exact: true }).fill('01:00:00');
        await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').click();
        await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').fill('01/05/2024 00:00:00');
        await page.getByLabel('UniqueURL').click();
        await page.getByLabel('UniqueURL').fill('https://blackbelt.hu');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/)

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), 'uniqueString')).toContainText("str");

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'UniqueString' }).click();
        await page.getByRole('textbox', { name: 'UniqueString' }).fill('str');
        await page.getByRole('checkbox', { name: 'UniqueBoolean' }).check();
        await page.getByPlaceholder('MM/DD/YYYY', { exact: true }).click();
        await page.getByPlaceholder('MM/DD/YYYY', { exact: true }).fill('01/05/2024');
        await page.getByRole('textbox', { name: 'UniqueDouble' }).click();
        await page.getByRole('textbox', { name: 'UniqueDouble' }).fill('1.234');
        await page.getByRole('textbox', { name: 'UniqueFloat' }).click();
        await page.getByRole('textbox', { name: 'UniqueFloat' }).fill('1.234');
        await page.getByRole('textbox', { name: 'UniqueEmail' }).click();
        await page.getByRole('textbox', { name: 'UniqueEmail' }).fill('test@mail.com');
        await page.getByRole('textbox', { name: 'UniqueInteger' }).click();
        await page.getByRole('textbox', { name: 'UniqueInteger' }).fill('123');
        await page.getByRole('textbox', { name: 'UniqueLong' }).click();
        await page.getByRole('textbox', { name: 'UniqueLong' }).fill('12,312,312,3123');
        await page.getByRole('textbox', { name: 'UniquePhone' }).click();
        await page.getByRole('textbox', { name: 'UniquePhone' }).fill('+36209844459');
        await page.getByLabel('UniqueText').click();
        await page.getByLabel('UniqueText').fill('text');
        await page.getByPlaceholder('hh:mm:ss', { exact: true }).click();
        await page.getByPlaceholder('hh:mm:ss', { exact: true }).fill('1:00:00');
        await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').click();
        await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').fill('01/05/2024 00:00:0');
        await page.getByLabel('UniqueURL').click();
        await page.getByLabel('UniqueURL').fill('https://blackbelt.hu');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/)

        await expect(page.getByText('Identifier attribute is not')).toHaveCount(13);

        await page.getByRole('textbox', { name: 'UniqueString' }).click();
        await page.getByRole('textbox', { name: 'UniqueString' }).fill('str1');
        await page.getByRole('checkbox', { name: 'UniqueBoolean' }).uncheck();
        await page.getByPlaceholder('MM/DD/YYYY', { exact: true }).click();
        await page.getByPlaceholder('MM/DD/YYYY', { exact: true }).fill('01/06/2024');
        await page.getByRole('textbox', { name: 'UniqueDouble' }).click();
        await page.getByRole('textbox', { name: 'UniqueDouble' }).fill('1.2345');
        await page.getByRole('textbox', { name: 'UniqueFloat' }).click();
        await page.getByRole('textbox', { name: 'UniqueFloat' }).fill('1.2345');
        await page.getByRole('textbox', { name: 'UniqueEmail' }).click();
        await page.getByRole('textbox', { name: 'UniqueEmail' }).fill('test1@mail.com');
        await page.getByRole('textbox', { name: 'UniqueInteger' }).click();
        await page.getByRole('textbox', { name: 'UniqueInteger' }).fill('1235');
        await page.getByRole('textbox', { name: 'UniqueLong' }).click();
        await page.getByRole('textbox', { name: 'UniqueLong' }).fill('1231231231235');
        await page.getByRole('textbox', { name: 'UniquePhone' }).click();
        await page.getByRole('textbox', { name: 'UniquePhone' }).fill('+36209844455');
        await page.getByLabel('UniqueText').click();
        await page.getByLabel('UniqueText').fill('text1');
        await page.getByPlaceholder('hh:mm:ss', { exact: true }).click();
        await page.getByPlaceholder('hh:mm:ss', { exact: true }).fill('02:00:00');
        await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').click();
        await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').fill('01/05/2024 01:00:00');
        await page.getByLabel('UniqueURL').click();
        await page.getByLabel('UniqueURL').fill('https://blackbelt.org');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/)

        await page.getByRole('cell', { name: 'str1' }).click();
        await page.getByLabel('UniqueString').fill('str');
        await page.getByRole('button', { name: '󰆓 Save' }).click();

        await expect(page.getByText('Identifier attribute is not')).toHaveCount(1);

        await page.getByLabel('UniqueString').click();
        await page.getByLabel('UniqueString').fill('str1');
        await page.getByRole('button', { name: '󰆓 Save' }).click();

        await expect(page.getByLabel('UniqueString')).toHaveValue('str1');

        await page.getByRole('button', { name: '󰗨 Delete' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), 'uniqueString')).toContainText("str");

        await page.getByRole('cell', { name: 'str' }).click();
        await page.getByLabel('UniqueString').click();
        await page.getByLabel('UniqueString').fill('str1');
        await page.getByRole('button', { name: '󰆓 Save' }).click();

        await expect(page.getByLabel('UniqueString')).toHaveValue('str1');

        await page.getByRole('button', { name: '󰁍 Back' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), 'uniqueString')).toContainText("str1");

        await page.getByLabel('Select row').check();
        await page.getByRole('button', { name: '󰗨 Delete' }).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
        await expect(page.getByRole('paragraph')).toContainText('100%');
        await page.getByRole('button', { name: 'Close', exact: true }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/)

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/)

        await expect(tableHelper.getRows(page)).toHaveCount(2);

        await page.getByLabel('Select all rows').check();
        await page.getByRole('button', { name: '󰗨 Delete' }).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
        await expect(page.getByRole('paragraph')).toContainText('100%');
        await page.getByRole('button', { name: 'Close', exact: true }).click();

    });
});
