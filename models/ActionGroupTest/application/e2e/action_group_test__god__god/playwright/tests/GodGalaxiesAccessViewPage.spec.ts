import { test, expect, Page } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { assertRows, formatNumber, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from './utils';

test.describe('Galaxies Access View Page', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, galaxyName: string): Promise<void> => {
        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);
        
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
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
        await apiHelper.triggerAndWaitWithRegex(page, page.getByLabel('Astronomer'), /.*range$/);
        await page.getByRole('option', { name: 'Jocelyn Bell Burnell' }).click();
        page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);
    };

    test('Primitive types are present, values are fine on Access View page', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, galaxyName);
        
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);

        await page.getByRole('gridcell', { name: galaxyName }).click();

        await expect(page.getByLabel('Constellation *')).toHaveValue('Aries');
        await expect(page.getByLabel('Magnitude')).toHaveValue('2.34');
        await expect(page.getByLabel('Naked Eye')).toBeChecked();
        await expect(page.getByLabel('Real')).toBeChecked();
        await expect(page.getByLabel('Origin Of Name')).toHaveValue('Origin...');
        await expect(page.getByPlaceholder('MM/DD/YYYY hh:mm:ss')).toHaveValue('11/05/2024 12:12:12');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);
        await openClearAndApplyFilters(page, apiHelper, 1);
    });

    test('Relation types are present on Access View page', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const mass0 = faker.number.int({min: 1000, max: 1000000})
        await prepareTest(page, galaxyName);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);

        await page.getByRole('gridcell', { name: galaxyName }).click();

        await expect(page.getByRole('combobox', { name: 'Astronomer' })).toHaveValue('Jocelyn Bell Burnell');

        await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
        await page.getByText('Create Dark Matter').click();
        await page.getByLabel('Mass').fill(mass0.toString());
        await page.getByLabel('ShortNote').click();
        await page.getByLabel('ShortNote').fill('dark');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 Submit' }), /.*get$/);

        await page.getByRole('button', { name: '󰗣 Matter', exact: true }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'type', textOperation: 'Contain', value: 'dark' }, { cellName: 'mass', textOperation: 'Contain', value: formatNumber(mass0) }],
        ]);

        await page.getByRole('button', { name: '󰁍 Back' }).click();

        await expect(page.getByLabel('Constellation *')).toHaveValue('Aries');
        await expect(page.getByLabel('Magnitude')).toHaveValue('2.34');
        await expect(page.getByLabel('Naked Eye')).toBeChecked();
        await expect(page.getByLabel('Real')).toBeChecked();
        await expect(page.getByLabel('Origin Of Name')).toHaveValue('Origin...');
        await expect(page.getByPlaceholder('MM/DD/YYYY hh:mm:ss')).toHaveValue('11/05/2024 12:12:12');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);
        await openClearAndApplyFilters(page, apiHelper, 1);

        await page.getByRole('button', { name: '󰗣 Matters' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'mass', startOption: 'Equal', option: 'Equal', value: mass0.toString(), type: 'numeric' },
        ]);

        await assertRows(tableHelper, page, [
            [{ cellName: 'mass', textOperation: 'Have', value: formatNumber(mass0) }],
        ]);
    });

    test('Edit primitives in Access View page', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const galaxyName1 = galaxyName + '1';
        await prepareTest(page, galaxyName);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: galaxyName }).click();

        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill(galaxyName1);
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
        await page.getByRole('button', { name: '󰆓 Update' }).click();
        await page.getByLabel('Constellation *').click();

        await expect(page.getByLabel('Name *')).toHaveValue(galaxyName1);
        await expect(page.getByLabel('Constellation *')).toHaveValue('Aries1');
        await expect(page.getByLabel('Magnitude')).toHaveValue('');
        await expect(page.getByLabel('Naked Eye')).not.toBeChecked();
        await expect(page.getByLabel('Real')).not.toBeChecked();
        await expect(page.getByLabel('Origin Of Name')).toHaveValue('Origin of');
        await expect(page.getByPlaceholder('MM/DD/YYYY hh:mm:ss')).toHaveValue('11/04/2024 11:11:11');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);
        await openClearAndApplyFilters(page, apiHelper, 1);
    });


    test('Derived primitives cannot be set', async ({ page }) => {
        await apiHelper.gotoWithWait(page);
        await page.getByRole('button', { name: '󰇧 Planet' }).click();

        await expect(page.locator('label').filter({ hasText: 'Habitable' })).toBeVisible();
        await expect(page.locator('label').filter({ hasText: 'Inhabited' })).toBeVisible();
        await expect(page.locator('label').filter({ hasText: 'Peaceful' })).toBeVisible();

        await expect(page.locator('label').filter({ hasText: 'Habitable' })).toBeDisabled();
        await expect(page.locator('label').filter({ hasText: 'Inhabited' })).toBeDisabled();
        await expect(page.locator('label').filter({ hasText: 'Peaceful' })).toBeDisabled();
    });

    test('Removing required primitive value in edit mode triggers validation error when submitting the form', async ({ page }) => {
        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'Like', option: 'Like', value: 'Antennae Galaxies', type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: 'Antennae Galaxies' }).click();

        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill('');
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill('');
        await page.getByRole('button', { name: '󰆓 Update' }).click();
        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');
        await expect(page.getByText('Missing required attribute.').nth(1)).toHaveText('Missing required attribute.');
    });

    test('Removing required primitive value in edit mode not cause validation error in nested validation', async ({ page }) => {
        await apiHelper.gotoWithWait(page);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'Like', option: 'Like', value: 'Antennae Galaxies', type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: 'Antennae Galaxies' }).click();

        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill('');
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill('');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);

        await expect(page.getByText('Missing required attribute.')).toBeVisible();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('A');
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Update' }), /.*~update$/);

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');
        await expect(page.getByText('Missing required attribute.').nth(1)).toHaveText('Missing required attribute.');
    });

    test.skip('The table action are not available when the view is in edit mode (composition aggregations)', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const starName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, galaxyName);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: galaxyName }), /.*get$/);
        
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill(starName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);

        await page.getByRole('textbox', { name: 'Name' }).first().click();
        await page.getByRole('textbox', { name: 'Name' }).first().fill(galaxyName + '_Diff');
        await page.getByRole('textbox', { name: 'Constellation' }).first().click();
        await page.getByRole('textbox', { name: 'Constellation' }).first().fill('Aries_Diff');
        await page.waitForTimeout(200);

        await expect(page.getByRole('row', { name: 'Select row ' + starName }).getByRole('button')).toBeDisabled();
        await expect(page.getByRole('button', { name: '󱪝 Create' })).toBeDisabled();
        await expect(page.getByRole('button', { name: '󱀮 Export' })).toBeDisabled();
        await expect(page.getByRole('button', { name: '󰈲 Filter' })).toBeEnabled();

        await page.getByRole('button', { name: '󰆓 Update' }).click();

        await expect(page.getByRole('row', { name: 'Select row ' + starName }).getByRole('button')).toBeEnabled();
        await expect(page.getByRole('button', { name: '󱪝 Create' })).toBeEnabled();
        await expect(page.getByRole('button', { name: '󱀮 Export' })).toBeEnabled();
        await expect(page.getByRole('button', { name: '󰈲 Filter' })).toBeEnabled();
        
    });

});
