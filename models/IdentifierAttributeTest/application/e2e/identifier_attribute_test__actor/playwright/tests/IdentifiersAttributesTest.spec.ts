import { test, expect, type Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';


test.describe('Identifier Attributes Test', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    test('Check the validation error ', async ({ page }) => {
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

        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), 'uniqueString')).toContainText("str");
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByRole('textbox', { name: 'UniqueString' }).click();
        await page.getByRole('textbox', { name: 'UniqueString' }).fill('str');
        await page.getByRole('checkbox', { name: 'UniqueBoolean' }).check();
        await page.getByPlaceholder('MM/DD/YYYY', { exact: true }).click();
        await page.getByPlaceholder('MM/DD/YYYY', { exact: true }).fill('01/05/2024');
        await page.getByRole('textbox', { name: 'UniqueDouble' }).click();
        await page.getByRole('textbox', { name: 'UniqueDouble' }).fill('1.234');
        await page.getByRole('textbox', { name: 'UniqueEmail' }).click();
        await page.getByRole('textbox', { name: 'UniqueEmail' }).fill('test');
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
        await page.getByPlaceholder('hh:mm:ss', { exact: true }).fill('10:00:0');
        await page.getByPlaceholder('hh:mm:ss', { exact: true }).press('ArrowLeft');
        await page.getByPlaceholder('hh:mm:ss', { exact: true }).press('ArrowLeft');
        await page.getByPlaceholder('hh:mm:ss', { exact: true }).fill('1:00:00');
        await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').click();
        await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').fill('01/05/2024 00:00:0');
        await page.getByLabel('UniqueURL').click();
        await page.getByLabel('UniqueURL').fill('https://blackbelt.hu');
        await page.getByRole('button', { name: '󰆓 Create' }).click();

        await expect(page.getByText('Identifier attribute is not')).toHaveCount(13);

        await page.getByText('BackCreate').click();
        await page.getByRole('button', { name: '󰁍 Back' }).click();
        await page.getByRole('cell', { name: 'str' }).click();
        await page.getByRole('button', { name: '󰁍 Back' }).click();

    });
});
