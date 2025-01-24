import { test, expect } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { formatNumber, openAddAndApplyFilters, TEST_DATA_PREFIX } from './utils';

test.describe('Galaxies Access Create Modal', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    test('Missing mandatory fields trigger validation error on Galaxies Create Form', async ({ page }) => {
        await apiHelper.gotoWithWait(page);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);

        await expect(page.getByText('Missing required attribute.').nth(0)).toBeDefined();
        await expect(page.getByText('Missing required attribute.').nth(1)).toBeDefined();
        await expect(page.getByLabel('Name *')).toBeEmpty();
        await expect(page.getByLabel('Constellation *')).toBeEmpty();
    });

    test('Primitive types can be filled out on Galaxies Create Form and created view page has the previously filled data', async ({ page }) => {
        await apiHelper.gotoWithWait(page);

        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const magnitude0 = faker.number.int({ min: 10, max: 5000 });

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);

        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill(galaxyName);
        await page.getByRole('checkbox', { name: 'Real' }).check();
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill(galaxyName + 'Cons');
        await page.getByRole('checkbox', { name: 'Naked Eye' }).check();
        await page.getByRole('textbox', { name: 'Magnitude' }).click();
        await page.getByRole('textbox', { name: 'Magnitude' }).fill(magnitude0.toString());
        await page.getByLabel('OriginOfName').click();
        await page.getByLabel('OriginOfName').fill('Origin');
        await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').click();
        await page.getByPlaceholder('MM/DD/YYYY hh:mm:ss').fill('11/05/2024 12:12:12');

        await expect(page.getByLabel('Name *')).toHaveValue(galaxyName);
        await expect(page.getByLabel('Constellation *')).toHaveValue(galaxyName + 'Cons');
        await expect(page.getByRole('checkbox', { name: 'Real' })).toBeChecked();
        await expect(page.getByRole('textbox', { name: 'Magnitude' })).toHaveValue(formatNumber(magnitude0));
        await expect(page.getByRole('checkbox', { name: 'Naked Eye' })).toBeChecked();
        await expect(page.getByLabel('OriginOfName')).toHaveValue('Origin');
        await expect(page.getByPlaceholder('MM/DD/YYYY hh:mm:ss')).toHaveValue('11/05/2024 12:12:12');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: galaxyName, exact: true }).click();

        await expect(page.getByLabel('Name *')).toHaveValue(galaxyName);
        await expect(page.getByLabel('Constellation *')).toHaveValue(galaxyName + 'Cons');
        await expect(page.getByLabel('Real')).toBeChecked();
        await expect(page.getByLabel('Magnitude')).toHaveValue(formatNumber(magnitude0));
        await expect(page.getByLabel('Naked Eye')).toBeChecked();
        await expect(page.getByLabel('Origin Of Name')).toHaveValue('Origin');
        await expect(page.getByPlaceholder('MM/DD/YYYY hh:mm:ss')).toHaveValue('11/05/2024 12:12:12');
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

        await page.getByRole("row", { name : galaxyName}).getByRole('gridcell').first().click();
        await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);

    });

    test('Test name of Galaxy is unique', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const galaxy1Name = galaxyName + '-2';
        const constellationName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const constellation1Name = constellationName + '2';

        await apiHelper.gotoWithWait(page);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰵲 Galaxies' }), /.*~list$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByLabel('Name *').fill(galaxyName);
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill(constellationName);
        await page.getByRole('checkbox', { name: 'Naked Eye' }).check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByLabel('Name *').fill(galaxyName);
        await page.getByLabel('Constellation *').click();
        await page.getByLabel('Constellation *').fill(constellation1Name);
        await page.getByRole('checkbox', { name: 'Naked Eye' }).check();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*create$/);

        await expect(page.getByRole('paragraph')).toContainText('Identifier attribute is not unique.');

        await page.getByLabel('Name *').click();

        await page.getByLabel('Name *').fill(galaxy1Name);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await expect(page.getByRole('grid')).toContainText(galaxyName);
        await expect(page.getByRole('grid')).toContainText(galaxy1Name);
    });

    test('Default values are filled correctly on Creatures (rewarded, punished)', async ({ page }) => {
        await apiHelper.gotoWithWait(page);

        await page.getByRole('button', { name: '󰇧 Planet' }).click();
        await page.getByRole('gridcell', { name: 'Adam' }).click();

        await expect(page.getByLabel('Rewarded')).toHaveValue('0');
        await expect(page.getByLabel('Punished')).toHaveValue('0');
        await expect(page.getByLabel('Name')).toHaveValue('Adam');
        await expect(page.getByLabel('ID *')).toHaveValue('1');
    });
});
