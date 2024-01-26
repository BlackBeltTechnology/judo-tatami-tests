import { test, expect } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { TableHelper } from '../helpers/TableHelper';

test.describe('Galaxies Access Create Modal', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    test('Missing mandatory fields trigger validation error on Galaxies Create Form', async ({ page }) => {
        await page.goto('');

        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        await page.getByRole('button', { name: '󱪝 Create' }).click();


        await page.getByRole('button', { name: '󰆓 Create' }).click();
        await expect(page.getByText('Missing required attribute.').nth(0)).toBeDefined();
        await expect(page.getByText('Missing required attribute.').nth(1)).toBeDefined();
        await expect(page.getByLabel('Name *')).toBeEmpty();
        await expect(page.getByLabel('Constellation *')).toBeEmpty();


    });

    test('Primitive types can be filled out on Galaxies Create Form and created view page has the previously filled data', async ({ page }) => {
        await page.goto('');

        try {
                await page.goto('');
                await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
                await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
                await page.getByRole('button', { name: 'Add new filter' }).click();
                await page.getByRole('menu').getByText('Name').click();
                await page.getByRole('textbox', { name: 'Name' }).click();
                await page.getByRole('textbox', { name: 'Name' }).fill('GalaxyAcces');
                await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: 'Apply (1)' }));
                await page.getByLabel('Select all rows').check();
                await page.getByRole('button', { name: '󰗨 Delete' }).click();
                await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
                await expect(page.getByRole('paragraph')).toContainText('100%');
                await page.getByRole('button', { name: 'Close', exact: true }).click();
        }
        catch {
        }

        await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
        await page.getByRole('button', { name: 'Clear all' }).click();
        await page.getByRole('button', { name: 'Apply (0)' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();

        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill('GalaxyAcces');
        await page.getByRole('checkbox', { name: 'Real' }).check();
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill('GalaxyAccesCons');
        await page.getByRole('checkbox', { name: 'Naked Eye' }).check();
        await page.getByRole('textbox', { name: 'Magnitude' }).click();
        await page.getByRole('textbox', { name: 'Magnitude' }).fill('3.2');
        await page.getByLabel('OriginOfName').click();
        await page.getByLabel('OriginOfName').fill('Origin');
        await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').click();
        await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').fill('11/05/2024 12:12:12');

        await expect(page.getByLabel('Name *')).toHaveValue('GalaxyAcces');
        await expect(page.getByLabel('Constellation *')).toHaveValue('GalaxyAccesCons');
        await expect(page.getByRole('checkbox', { name: 'Real' })).toBeChecked();
        await expect(page.getByRole('textbox', { name: 'Magnitude' })).toHaveValue('3.2');
        await expect(page.getByRole('checkbox', { name: 'Naked Eye' })).toBeChecked();
        await expect(page.getByLabel('OriginOfName')).toHaveValue('Origin');
        await expect(page.getByPlaceholder('MM/DD/YYYY hh:mm:ss')).toHaveValue('11/05/2024 12:12:12');

        await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: '󰆓 Create' }));

        await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('Name').click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('GalaxyAcces');
        await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: 'Apply (1)' }));

        await page.getByRole('cell', { name: 'GalaxyAcces', exact: true }).click();

        await expect(page.getByLabel('Name *')).toHaveValue('GalaxyAcces');
        await expect(page.getByLabel('Constellation *')).toHaveValue('GalaxyAccesCons');
        await expect(page.getByLabel('Real')).toBeChecked();
        await expect(page.getByLabel('Magnitude')).toHaveValue('3.2');
        await expect(page.getByLabel('Naked Eye')).toBeChecked();
        await expect(page.getByLabel('Origin Of Name')).toHaveValue('Origin');
        await expect(page.getByPlaceholder('MM/DD/YYYY hh:mm:ss')).toHaveValue('11/05/2024 12:12:12');
        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();

        await page.getByLabel('Select all rows').check();
        await page.getByRole('button', { name: '󰗨 Delete' }).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
        await expect(page.getByRole('paragraph')).toContainText('100%');
        await page.getByRole('button', { name: 'Close', exact: true }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);

    });

    test('Default values are filled correctly on Creatures (rewarded, punished)', async ({ page }) => {
        await page.goto('');

        await page.getByRole('button', { name: '󰇧 Earth' }).click();
        await page.getByRole('cell', { name: 'Adam' }).click();
        await expect(page.getByLabel('Rewarded')).toHaveValue('0');
        await expect(page.getByLabel('Punished')).toHaveValue('0');
        await expect(page.getByLabel('Name')).toHaveValue('Adam');
        await expect(page.getByLabel('ID *')).toHaveValue('1');

    });
});
