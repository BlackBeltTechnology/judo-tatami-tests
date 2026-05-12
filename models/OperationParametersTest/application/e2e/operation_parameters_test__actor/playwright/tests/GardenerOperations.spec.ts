import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import { fillPrimitiveField, openAddAndApplyFilters, TEST_DATA_PREFIX } from '../helpers/utils';

test.describe('Test Gardeners operations', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, gardnerName: string, gardenName: string): Promise<void> => {

        await apiHelper.gotoWithWait(page);
        await page.getByRole('button', { name: 'Gardeners' }).click();

        // Gardner
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create', exact: true }), /.*template$/);
        await page.getByLabel('Name', { exact: true }).nth(0).click();
        await page.getByLabel('Name', { exact: true }).nth(0).fill(gardnerName);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create', exact: true }), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: gardnerName, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: gardnerName }), /.*get$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰎏 CreateGarden' }), /.*template$/);

        await page.getByRole('tab', { name: 'ATTRIBUTES' }).click();
        await page.getByLabel('Address').click();
        await page.getByLabel('Address').fill(gardenName);
        // MUI v8 DatePicker: getByPlaceholder('MM/DD/YYYY') no longer works (the field is a
        // role="group" wrapping per-segment <span role="spinbutton"> editors). Use the helper that
        // already handles this in helpers/utils.ts (same fix as ActionGroupTest).
        await fillPrimitiveField(page, 'LastMowingDate', '05/12/2024');
        await page.getByLabel('Type', { exact: true }).click();
        await page.getByRole('option', { name: 'japanese' }).click();
        await page.getByLabel('Desired Type').click();
        await page.getByRole('option', { name: 'japanese' }).click();
        await page.getByLabel('Pretty').check();
        await page.getByRole('button', { name: '󰎏 Submit' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes'}), /.*get$/);

    }


   test('Create Garden operation (unmapped to input 0..1)', async ({ page }) => {
        const gardnerName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const gardenName = gardnerName + '_Garden';

        await prepareTest(page, gardnerName, gardenName);

        await page.getByRole('button', { name: 'Gardens' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardnerName, type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(tableHelper.getCell(tableHelper.getRow(page, 1), 'address')).toHaveText(gardenName);

    });

    test('Mown the Lawn operation (entity type input 0..1)', async ({ page }) => {
        const gardnerName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const gardenName = gardnerName + '_Garden';
        const lawnName = gardenName + '_Lawn';

        await prepareTest(page, gardnerName, gardenName);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰅂 mownTheLawn'}), /.*range$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'string', startOption: 'Like', option: 'Like', value: gardenName, type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: gardenName }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱓞 Submit'}), /.*get$/);

        await page.getByRole('button', { name: 'Gardens' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardenName, type: 'text' },
            ]);

        await apiHelper.triggerAndWaitWithRegex(page,  page.getByRole('gridcell', { name: gardenName }), /.*get$/);
        await page.getByRole('button', { name: '󰈈' }).first().click();
        await expect(page.getByText('Freshly Mowed')).toBeVisible();
        await expect(page.getByText('Freshly Mowed')).toBeChecked();
        await expect(page.getByLabel('Address')).toHaveValue(lawnName);

    });

    test('Grow Flowers operation (mapped to input 0..1) Conditional dialog (Condition false)', async ({ page }) => {
        const gardnerName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const gardenName = gardnerName + '_Garden';

        await prepareTest(page, gardnerName, gardenName);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'GrowFlowers' }), /.*range$/);
        
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardnerName, type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: gardnerName }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱓞 Submit' }), /.*get$/);

        await page.getByRole('button', { name: 'Gardens' }).click();
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardenName, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: gardenName }), /.*get$/);
        await page.getByLabel('10').nth(4).click();
        await page.getByRole('option', { name: '50' }).click();

        await page.waitForTimeout(300);

        await expect(page.getByRole('grid').nth(4).getByRole('row')).toHaveCount(17);

    });

    test('Grow Flowers operation (mapped to input 0..1) Conditional dialog (Condition true)', async ({ page }) => {
        const gardnerName = 'J_' + TEST_DATA_PREFIX + faker.string.alpha(10);
        const gardenName = gardnerName + '_Garden';

        await prepareTest(page, gardnerName, gardenName);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'GrowFlowers' }), /.*range$/);

        
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardnerName, type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: gardnerName }).click();


        await page.getByRole('button', { name: '󱓞 Submit' }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Yes'}), /.*get$/);

        // The 'Yes' confirmation triggers a downstream backend update that re-loads the Gardens
        // relation table; without giving the new view time to settle, the Filter button's
        // popover still animates while clearFilters() tries to click 'Clear all', producing an
        // 'element is not stable' flake. Wait for network quiescence + a short paint settle
        // before opening the filter, matching the pattern already used at line ~152 below.
        await page.getByRole('button', { name: 'Gardens' }).click();
        await page.waitForLoadState('networkidle');
        await page.waitForTimeout(300);
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardenName, type: 'text' },
        ]);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: gardenName }), /.*get$/);
        await page.getByLabel('10').nth(4).click();
        await page.getByRole('option', { name: '50' }).click();

        await page.waitForTimeout(300);

        await expect(page.getByRole('grid').nth(4).getByRole('row')).toHaveCount(17);

    });

    test('Pick Some Flowers operation (operation with mapped to as input and entity as output)', async ({ page }) => {
        const gardnerName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const gardenName = gardnerName + '_Garden';
        const lawnName = gardenName + '_Lawn';

        await prepareTest(page, gardnerName, gardenName);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'Pick Some Flowers' }), /.*range$/);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'address', startOption: 'Like', option: 'Like', value: gardenName, type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: gardenName }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱓞 Submit'}), /.*get$/);

        await expect(page.getByLabel('Decoration')).toBeEmpty();
        await expect(page.getByLabel('Pretty')).toBeChecked();

        await expect(tableHelper.getRows(page)).toHaveCount(8);

        await page.getByRole('button', { name: '󰎏 Origin' }).click();

        await expect(page.getByRole('grid')).toContainText(gardenName);

    });

});
