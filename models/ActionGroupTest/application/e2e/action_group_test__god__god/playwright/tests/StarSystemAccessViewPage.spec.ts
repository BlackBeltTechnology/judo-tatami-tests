import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker, HelpersModule, pl } from '@faker-js/faker';
import { assertRows, formatNumber, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from '../helpers/utils';

test.describe('Test the Star Systems Access View Page', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

   test('Test Stars Composition Association Table {C,D}', async ({ page }) => {
        const systemName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const starName1 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const starName2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const starName3 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const starName4 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const starName5 = TEST_DATA_PREFIX + faker.string.alpha(10);

        await apiHelper.gotoWithWait(page);
        await page.getByRole('button', { name: '󰙴 Star Systems' }).click();

        // Upstream React template (JNG-6393 chain) prefetches the Create dialog's ~template
        // payload when the list page mounts, so the click below opens the dialog WITHOUT a
        // new network request - making waitForResponse(/.*template$/) time out. Wait for
        // the dialog to become visible instead. See trace analysis 2026-04-30.
        await page.getByRole('button', { name: '󱪝 Create' }).click();
        await expect(page.getByRole('dialog')).toBeVisible();

        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill(systemName);
        await page.keyboard.press('Tab'); await page.waitForTimeout(250); // flush debounce
        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝', exact: true }), /.*template$/);
        await page.getByLabel('Name *').fill(starName1);
        await page.keyboard.press('Tab'); await page.waitForTimeout(250); // flush debounce
        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󰌷' }), /.*range$/);
        await page.getByRole('gridcell', { name: 'Observation1' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
        await page.getByRole('gridcell', { name: 'Observation1' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*list$/);
        // Wait for the inner Star dialog's Ok button to disappear before the next cycle.
        await expect(page.getByRole('button', { name: '󰄬 Ok' })).toBeHidden({ timeout: 30000 });

        // Cycle 2 inline-create: use '㺬create' (with label) so we target the AggregatedStars
        // sub-table's create button (accessible name: '㺬create'), NOT the BiggestStar
        // single-relation inline-create (icon-only, accessible name: '㺬'). The earlier
        // selector '㺬' exact:true matched BiggestStar's create, so all stars ended up in
        // BiggestStar and AggregatedStars stayed empty.
        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill(starName2);
        await page.keyboard.press('Tab'); await page.waitForTimeout(250); // flush debounce
        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󰌷' }), /.*range$/);
        await page.getByRole('gridcell', { name: 'Observation1' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
        await page.getByRole('gridcell', { name: 'Observation1' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󰄬 Ok' }).click();
        await expect(page.getByRole('button', { name: '󰄬 Ok' })).toBeHidden({ timeout: 30000 });

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await openAddAndApplyFilters(page, apiHelper, [
        { attributeName: 'Name', startOption: 'Like', option: 'Like', value: systemName, type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: systemName }).click();

        await page.getByRole('button', { name: '󰁔 Stars', exact: true }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);

        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill(starName3);
        await page.keyboard.press('Tab'); await page.waitForTimeout(250); // flush debounce
        await page.getByRole('button', { name: '󰌷' }).click();
        await page.getByRole('gridcell', { name: 'Observation2' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
        await page.getByRole('gridcell', { name: 'Observation2' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(page.getByRole('grid')).toContainText(starName3);

        await page.getByRole('gridcell', { name: starName3 }).click();
        await page.getByRole('button', { name: '󰗨 Delete' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);
        await expect(page.getByRole('grid')).not.toContainText(starName3);

        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByLabel('Name *').click();
        await page.getByLabel('Name *').fill(starName4);
        await page.keyboard.press('Tab'); await page.waitForTimeout(250); // flush debounce
        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󰌷' }), /.*range$/);
        await page.getByRole('gridcell', { name: 'Observation1' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
        await page.getByRole('gridcell', { name: 'Observation2' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(page.getByRole('grid')).toContainText(starName4);

        await page.getByRole('button', { name: '󰗨 Delete' }).click();
        await page.getByRole('button', { name: 'Yes' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);
        await expect(page.getByRole('grid')).not.toContainText(starName4);

        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
        await page.getByLabel('Name *').fill(starName5);
        await page.keyboard.press('Tab'); await page.waitForTimeout(250); // flush debounce
        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󰌷' }), /.*range$/);
        await page.getByRole('gridcell', { name: 'Observation1' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Set' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱫄 Add' }), /.*range$/);
        await page.getByRole('gridcell', { name: 'Observation1' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󱫄 Add' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Create' }), /.*list$/);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await expect(page.getByRole('grid')).toContainText(starName5);

        await page.getByLabel('Select row').check();
        await page.getByRole('button', { name: '󰗨 Delete selected' }).click();
        await page.getByRole('button', { name: '󰐊 Execute Operation(s)' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);
        await expect(page.getByRole('grid')).not.toContainText(starName5);

    });

});
