import { test, expect } from '@playwright/test';
import { ApiHelper } from '../../../action_group_test__god/playwright/helpers/ApiHelper';
import { TableHelper } from '../../../action_group_test__god/playwright/helpers/TableHelper';
import { Galaxy } from '../../../frontend-react/action_group_test__god/src/services/data-api/model/Galaxy';

test.describe('Galaxies Access Create Modal', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    test('Missing mandatory fields trigger validation error on Galaxies Create Form', async ({ page }) => {
        await page.goto('');

        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();


        await page.getByRole('button', { name: '󰆓 Create' }).click();
        await expect(page.getByText('Missing required attribute.').nth(0)).toBeDefined();
        await expect(page.getByText('Missing required attribute.').nth(1)).toBeDefined();
        await expect(page.getByLabel('Name *')).toBeEmpty();
        await expect(page.getByLabel('Constellation *')).toBeEmpty();


    });

    test('Primitive types can be filled out on Galaxies Create Form and created view page has the previously filled data', async ({ page }) => {
        await page.goto('');

        const galaxyName = 'T12_TestGalaxy'

        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();

        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill(galaxyName);
        await page.getByRole('checkbox', { name: 'Real' }).check();
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill(galaxyName + 'Cons');
        await page.getByRole('checkbox', { name: 'Naked Eye' }).check();
        await page.getByRole('textbox', { name: 'Magnitude' }).click();
        await page.getByRole('textbox', { name: 'Magnitude' }).fill('3.2');
        await page.getByLabel('OriginOfName').click();
        await page.getByLabel('OriginOfName').fill('Origin');
        await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').click();
        await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').fill('11/05/2024 12:12:12');

        await expect(page.getByLabel('Name *')).toHaveValue(galaxyName);
        await expect(page.getByLabel('Constellation *')).toHaveValue(galaxyName + 'Cons');
        await expect(page.getByRole('checkbox', { name: 'Real' })).toBeChecked();
        await expect(page.getByRole('textbox', { name: 'Magnitude' })).toHaveValue('3.2');
        await expect(page.getByRole('checkbox', { name: 'Naked Eye' })).toBeChecked();
        await expect(page.getByLabel('OriginOfName')).toHaveValue('Origin');
        await expect(page.getByPlaceholder('MM/DD/YYYY hh:mm:ss')).toHaveValue('11/05/2024 12:12:12');

        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Create' }));

        await page.getByRole('button', { name: '󰈲 Filter' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('Name').click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill(galaxyName);
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: 'Apply (1)' }));

        await page.getByRole('cell', { name: galaxyName, exact: true }).click();

        await expect(page.getByLabel('Name *')).toHaveValue(galaxyName);
        await expect(page.getByLabel('Constellation *')).toHaveValue(galaxyName + 'Cons');
        await expect(page.getByLabel('Real')).toBeChecked();
        await expect(page.getByLabel('Magnitude')).toHaveValue('3.2');
        await expect(page.getByLabel('Naked Eye')).toBeChecked();
        await expect(page.getByLabel('Origin Of Name')).toHaveValue('Origin');
        await expect(page.getByPlaceholder('MM/DD/YYYY hh:mm:ss')).toHaveValue('11/05/2024 12:12:12');
        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();

        await page.getByLabel('Select all rows').check();
        await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);

    });

    test('Test name of Galaxy is unique', async ({ page }) => {
        await page.goto('');
        await page.getByRole('button', { name: '󰵲 Galaxies' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Name *').fill('AAA');
        await page.locator('label').filter({ hasText: 'Constellation *' }).locator('span').click();
        await page.getByLabel('Constellation *').fill('Cons');
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Create' }));
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Name *').fill('AAA');
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill('Cons2');
        await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Create' }));
        await expect(page.getByRole('paragraph')).toContainText('Identifier attribute is not unique.');
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill('AAAA');
        //await apiHelper.triggerAndWait(page, page.getByRole('button', { name: '󰆓 Create' }));
        await apiHelper.triggerAndWaitWithRegex(page, await page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);
        await expect(page.getByRole('grid')).toContainText('AAA');
        await expect(page.getByRole('grid')).toContainText('AAAA');
        await page.getByRole('row', { name: 'Select row AAA 󰍴 Cons 󰍴 ' }).getByLabel('Select row').check();
        await page.getByRole('row', { name: 'Select row AAAA 󰍴 Cons2 󰍴' }).getByLabel('Select row').check();
        await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
    });

    test('Default values are filled correctly on Creatures (rewarded, punished)', async ({ page }) => {
        await page.goto('');

        await page.getByRole('button', { name: '󰇧 Planet' }).click();
        await page.getByRole('cell', { name: 'Adam' }).click();
        await expect(page.getByLabel('Rewarded')).toHaveValue('0');
        await expect(page.getByLabel('Punished')).toHaveValue('0');
        await expect(page.getByLabel('Name')).toHaveValue('Adam');
        await expect(page.getByLabel('ID *')).toHaveValue('1');

    });
});
