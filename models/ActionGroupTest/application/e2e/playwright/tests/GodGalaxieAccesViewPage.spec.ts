import { test, expect, Page } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { TableHelper } from '../helpers/TableHelper';

test.describe('Galaxies Access View Page', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page, galaxyName) => {
        try {
            await page.goto('');
            await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
            await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
            await page.getByRole('button', { name: 'Add new filter' }).click();
            await page.getByRole('menu').getByText('Name').click();
            await page.getByRole('textbox', { name: 'Name' }).click();
            await page.getByRole('textbox', { name: 'Name' }).fill(galaxyName);
            await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: 'Apply (1)' }));
            await page.getByLabel('Select all rows').check();
            await page.getByRole('button', { name: '󰗨 Delete' }).click();
            await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
            await expect(page.getByRole('paragraph')).toContainText('100%');
            await page.getByRole('button', { name: 'Close', exact: true }).click();
        }
        catch {
        }

        await page.goto('');
        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        
        await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
        await page.getByRole('button', { name: 'Clear all' }).click();
        await page.getByRole('button', { name: 'Apply (0)' }).click();

        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill(galaxyName);
        await page.getByRole('checkbox', { name: 'Real' }).check();
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill('Aries');
        await page.getByLabel('OriginOfName').click();
        await page.getByLabel('OriginOfName').fill('Origin...');
        await page.getByRole('checkbox', { name: 'Naked Eye' }).check();
        await page.getByRole('textbox', { name: 'Magnitude' }).click();
        await page.getByRole('textbox', { name: 'Magnitude' }).fill('2.34');
        await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').click();
        await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').fill('11/05/2024 12:12:12');
        await page.getByLabel('Astronomer').click();
        await page.getByRole('option', { name: 'Jocelyn Bell Burnell' }).click();
        await page.getByRole('button', { name: '󰆓 Create' }).click();

    };

    const tearDownTest = async (page, galaxyName) => {
        await page.goto('');
        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('Name').click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill(galaxyName);
        await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: 'Apply (1)' }));
      
        await page.getByLabel('Select all rows').check();
        await page.getByRole('button', { name: '󰗨 Delete' }).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
        await expect(page.getByRole('paragraph')).toContainText('100%');
        await page.getByRole('button', { name: 'Close', exact: true }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);

        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
        await page.getByRole('button', { name: 'Clear all' }).click();
        await page.getByRole('button', { name: 'Apply (0)' }).click();
   }


    test('Primitive types are present, values are fine on Access View page', async ({ page }) => {
        let galaxyName = 'T01_TestGalaxy';

        await prepareTest(page, galaxyName);
        
        await page.goto('');
        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('Name').click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill(galaxyName);
        await page.getByRole('button', { name: 'Apply (1)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await page.getByRole('cell', { name: galaxyName }).click();

        await expect(page.getByLabel('Constellation *')).toHaveValue('Aries');
        await expect(page.getByLabel('Magnitude')).toHaveValue('2.34');
        await expect(page.getByLabel('Naked Eye')).toBeChecked();
        await expect(page.getByLabel('Real')).toBeChecked();
        await expect(page.getByLabel('Origin Of Name')).toHaveValue('Origin...');
        await expect(page.getByPlaceholder('MM/DD/YYYY hh:mm:ss')).toHaveValue('11/05/2024 12:12:12');

        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
        await page.getByRole('button', { name: 'Clear all' }).click();
        await page.getByRole('button', { name: 'Apply (0)' }).click();

        await tearDownTest(page, galaxyName);

    });

    test('Relation types are present on Access View page', async ({ page }) => {
        let galaxyName = 'T02_TestGalaxy';
        await prepareTest(page, galaxyName);

        try {
            await page.goto('');
            await page.getByRole('button', { name: '󰻉 Matter' }).click();
            await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
            await page.getByRole('button', { name: 'Add new filter' }).click();
            await page.getByRole('menu').getByText('mass').click();
            await page.getByRole('spinbutton', { name: 'mass' }).click();
            await page.getByRole('spinbutton', { name: 'mass' }).fill('34');
            await apiHelper.waitJudoRequest(page, page.getByRole('button', { name: 'Apply (1)' }));
            await page.getByLabel('Select all rows').check();
            await page.getByRole('button', { name: '󰗨 Delete' }).first().click();
            await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();
            await expect(page.getByRole('paragraph')).toContainText('100%');
            await page.getByRole('button', { name: 'Close', exact: true }).click();

            await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
            await page.getByRole('button', { name: 'Clear all' }).click();
            await page.getByRole('button', { name: 'Apply (0)' }).click();
        }
        catch {
        }

        await page.goto('');
        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('Name').click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill(galaxyName);
        await page.getByRole('button', { name: 'Apply (1)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await page.getByRole('cell', { name: galaxyName }).click();

        await expect(page.getByRole('combobox', { name: 'Astronomer' })).toHaveValue('Jocelyn Bell Burnell');

        await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
        await page.getByText('Create Dark Matter').click();
        await page.getByLabel('Mass').fill('34');
        await page.getByLabel('ShortNote').click();
        await page.getByLabel('ShortNote').fill('dark');
        await page.getByRole('button', { name: '󰅂 Submit' }).click();

        await page.getByRole('button', { name: 'Matter 󰁔' }).click();
        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "type")).toContainText('dark');
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), "mass")).toContainText('34');
        await page.getByRole('button', { name: '󰁍 Back' }).click();

        await expect(page.getByLabel('Constellation *')).toHaveValue('Aries');
        await expect(page.getByLabel('Magnitude')).toHaveValue('2.34');
        await expect(page.getByLabel('Naked Eye')).toBeChecked();
        await expect(page.getByLabel('Real')).toBeChecked();
        await expect(page.getByLabel('Origin Of Name')).toHaveValue('Origin...');
        await expect(page.getByPlaceholder('MM/DD/YYYY hh:mm:ss')).toHaveValue('11/05/2024 12:12:12');

        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
        await page.getByRole('button', { name: 'Clear all' }).click();
        await page.getByRole('button', { name: 'Apply (0)' }).click();

        await tearDownTest(page, galaxyName);
    });

    test('Edit primitives in Access View page', async ({ page }) => {
        let galaxyName = 'T03_TestGalaxy';
        await prepareTest(page, galaxyName);

        await page.goto('');
        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        await page.getByRole('button', { name: '󰈲 Set Filters' }).click();
        await page.getByRole('button', { name: 'Add new filter' }).click();
        await page.getByRole('menu').getByText('Name').click();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill(galaxyName);
        await page.getByRole('button', { name: 'Apply (1)' }).click();
        await page.getByRole('cell', { name: galaxyName }).click();
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill(galaxyName + "1");
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill('Aries1');
        await page.getByLabel('Magnitude').click();
        await page.getByLabel('Magnitude').fill('');
        await page.getByLabel('Real').uncheck();
        await page.getByLabel('Naked Eye').uncheck();
        await page.getByLabel('Origin Of Name').click();
        await page.getByLabel('Origin Of Name').fill('Origin of');
        await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').click();
        await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').fill('11/04/2024 11:11:11');
        await page.getByRole('button', { name: '󰆓 Save' }).click();
        await page.getByLabel('Constellation *').click();
        await expect(page.getByLabel('Name *')).toHaveValue(galaxyName + "1");
        await expect(page.getByLabel('Constellation *')).toHaveValue('Aries1');
        await expect(page.getByLabel('Magnitude')).toHaveValue('');
        await expect(page.getByLabel('Naked Eye')).not.toBeChecked();
        await expect(page.getByLabel('Real')).not.toBeChecked();
        await expect(page.getByLabel('Origin Of Name')).toHaveValue('Origin of');
        await expect(page.getByPlaceholder('MM/DD/YYYY hh:mm:ss')).toHaveValue('11/04/2024 11:11:11');

        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        await page.getByRole('button', { name: '󰈲 Set Filters (1)' }).click();
        await page.getByRole('button', { name: 'Clear all' }).click();
        await page.getByRole('button', { name: 'Apply (0)' }).click();

        await tearDownTest(page, galaxyName);
    });


    test('Derived primitives cannot be set', async ({ page }) => {
        await page.goto('');
        await page.getByRole('button', { name: '󰇧 Earth' }).click();
        await expect(page.locator('label').filter({ hasText: 'Habitable' })).toBeVisible();
        await expect(page.locator('label').filter({ hasText: 'Inhabited' })).toBeVisible();
        await expect(page.locator('label').filter({ hasText: 'Peaceful' })).toBeVisible();

        await expect(page.locator('label').filter({ hasText: 'Habitable' })).toBeDisabled();
        await expect(page.locator('label').filter({ hasText: 'Inhabited' })).toBeDisabled();
        await expect(page.locator('label').filter({ hasText: 'Peaceful' })).toBeDisabled();
    });

    test('Removing required primitive value in edit mode triggers validation error when submitting the form', async ({ page }) => {
        await page.goto('');
        await page.getByRole('button', { name: '󰝵 Galaxies' }).click();
        await page.getByRole('cell', { name: 'Antennae Galaxies' }).click();
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill('');
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill('');
        await page.getByRole('button', { name: '󰆓 Save' }).click();
        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');
        await expect(page.getByText('Missing required attribute.').nth(1)).toHaveText('Missing required attribute.');
    });

});
