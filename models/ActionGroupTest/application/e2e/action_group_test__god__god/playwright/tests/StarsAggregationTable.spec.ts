import {test, expect, Page} from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { assertRows, navigateToAccess, openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX } from '../helpers/utils';
import { ViewGalaxyForm, ViewGalaxyTable, ViewGalaxyView, ViewStarView } from '../helpers/visualElementIds/VisualElementIds';

const STARS = ViewGalaxyView.view.group.group.stars;

// MUI v8: the header "Select all rows" checkbox is deselect-only — clicking it
// when nothing is selected is a no-op (no React onChange fires). The shared
// helpers/utils.selecAllRowsOnTable function in this build also fails because
// it looks for labels matching /^Select row / (trailing space) but the actual
// row-checkbox aria-label is the bare string "Select row".
//
// We don't need every row selected — the tests only need the "Delete selected"
// bulk-action toolbar to appear, which a single ticked row achieves. Iterating
// all rows is also fragile: MUI v8 DataGrid re-renders / virtualizes when the
// toolbar becomes visible after the first click, invalidating subsequent
// nth(i) locators mid-loop.
//
// Tracked as an upstream follow-up against judo-ui-e2e-template; see openspec
// change fix-actiongroup-residual-locator-drift.
const selectAtLeastOneRow = async (page: Page): Promise<void> => {
    await page.getByLabel('Select row', { exact: true }).first().check(); // F3
};

test.describe('Stars Aggregation Composition Table on Galaxies Access View Page (Create, Update, Delete)', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, galaxyName: string): Promise<void> => {
        await apiHelper.gotoWithWait(page);
        await page.getByRole('button', {name: '󰵲 Galaxies'}).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyTable.table.table.toolbarActions.create.id), /.*template$/);
        const _gName = page.getByTestId(ViewGalaxyForm.form.name.id).locator('input');
        await _gName.click();
        await _gName.fill(galaxyName);
        await page.waitForTimeout(800); // F16
        const _gCons = page.getByTestId(ViewGalaxyForm.form.constellation.id).locator('input');
        await _gCons.click();
        await _gCons.fill(galaxyName + '-Cons');
        await page.waitForTimeout(800); // F16
        const _gMag = page.getByTestId(ViewGalaxyForm.form.magnitude.id).locator('input');
        await _gMag.click();
        await _gMag.fill('3.2');
        await page.waitForTimeout(800); // F16
        await apiHelper.triggerAndWait(page, page.getByTestId(ViewGalaxyForm.actions.create.id));
    };

    test('Aggregation Table {C,U,D}', async ({ page }) => {
        const GALAXY_NAME_0 = TEST_DATA_PREFIX + faker.string.alpha(10);

        // Create test galaxy
        await prepareTest(page, GALAXY_NAME_0);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: GALAXY_NAME_0, type: 'text' },
        ], false);
        await page.waitForTimeout(200);

        await page.getByRole('gridcell', { name: GALAXY_NAME_0, exact: true }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(STARS.toolbarActions.create.id), /.*template$/);
        await page.getByRole('textbox', { name: 'Name' }).fill('A');
        await page.waitForTimeout(800); // F16
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
          await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(STARS.toolbarActions.create.id), /.*template$/);
        await page.getByRole('textbox', { name: 'Name' }).fill('B');
        await page.waitForTimeout(800); // F16
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
          await page.waitForTimeout(200);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(STARS.toolbarActions.create.id), /.*template$/);
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('C');
        await page.waitForTimeout(800); // F16
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
          await page.waitForTimeout(200);


        await expect(tableHelper.getRows(page)).toHaveCount(3);

        await tableHelper.getCell(tableHelper.getRow(page, 0), "name").click();
    
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'A' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'B' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'C' }],
        ]);

        await page.getByRole('gridcell', { name: 'A' }).click();

        await page.getByRole('textbox', { name: 'name' }).click();
        await page.getByRole('textbox', { name: 'name' }).fill('A1');
        await page.waitForTimeout(800); // F16
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Ok' }), /.*~validate$/);


        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'A1' }],
        ]);

        // do not wait for backend call, table is eager
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: 'A1', type: 'text' },
        ], false);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'A1' }],
        ]);

        // do not wait for backend call, table is eager
        await openClearAndApplyFilters(page, apiHelper, 1, false);

        await expect(tableHelper.getRows(page)).toHaveCount(3);

        // F11 prefix-match for per-row-suffixed rowDelete; row scope makes it unique.
        await page.getByRole('row', { name: 'Select row A1' }).locator(`[data-testid^="${STARS.rowActions.rowDelete.id}-"]`).click();
        await page.getByRole('button', { name: 'Yes' }).click(); // F2

        await expect(tableHelper.getRows(page)).toHaveCount(2);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'B' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'C' }],
        ]);

        // F3: ActionGroupTest rows preserve 'Select row ' aria-label prefix (live DOM verified). Subagent's
        // F21-inspired prefix-drop produces ambiguous substring matches for short names like 'C' — restore prefix here.
        await page.getByRole('row', { name: 'Select row C' }).locator('input[type="checkbox"]').check(); // F3
        await page.getByTestId(STARS.toolbarActions.bulkDelete.id).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.actions.update.id), /.*get$/);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'B' }],
        ]);

        await page.getByRole('gridcell', { name: 'B' }).click();
        // Now inside ViewStarView (Star B) — Create opens a planet for Star B's planets relation
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewStarView.view.planets.toolbarActions.create.id), /.*template$/);
        await page.getByRole('textbox').click();
        await page.getByRole('textbox').fill('CC');
        await page.waitForTimeout(800); // F16
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);

        await page.waitForTimeout(200);

        await expect(tableHelper.getRows(page.getByRole('dialog'))).toHaveCount(1);


        const planets = page.getByTestId(ViewStarView.view.planets._id).first();

        await expect(planets).toContainText('CC');

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.actions.update.id), /.*get$/);

        await selectAtLeastOneRow(page);
        await page.getByTestId(STARS.toolbarActions.bulkDelete.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.actions.update.id), /.*get$/);
    });

    test('Aggregation Compositon Table missing required elements', async ({ page }) => {
        const GALAXY_NAME_0 = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, GALAXY_NAME_0);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: GALAXY_NAME_0, type: 'text' },
        ], false);
        await page.waitForTimeout(200);

        await page.getByRole('gridcell', { name: GALAXY_NAME_0, exact: true }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(STARS.toolbarActions.create.id), /.*template$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);

        await expect(page.getByText('Missing required attribute.')).toBeVisible();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('A');
        await page.waitForTimeout(800); // F16
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.actions.update.id), /.*get$/);

        await expect(tableHelper.getRows(page)).toHaveCount(1);

        // Create more at once
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(STARS.toolbarActions.create.id), /.*template$/);
        await page.getByRole('textbox', { name: 'Name' }).fill('B');
        await page.waitForTimeout(800); // F16
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(STARS.toolbarActions.create.id), /.*template$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await expect(page.getByText('Missing required attribute.')).toBeVisible();
        await page.getByRole('textbox', { name: 'Name' }).click();
        await page.getByRole('textbox', { name: 'Name' }).fill('C');
        await page.waitForTimeout(800); // F16
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.actions.update.id), /.*get$/);

        await expect(tableHelper.getRows(page)).toHaveCount(3);

    });

    test('Paging Aggregation Table', async ({ page }) => {
        // Create test galaxy
        const GALAXY_NAME_1 = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, GALAXY_NAME_1);
        const nameList = ["a", 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm']

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: GALAXY_NAME_1, type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: GALAXY_NAME_1, exact: true }).click();

        for (let name of nameList) {
            await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(STARS.toolbarActions.create.id), /.*template$/);
            await page.getByRole('textbox', { name: 'Name' }).fill(name);
            await page.waitForTimeout(800); // F16
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.actions.update.id), /.*get$/);
        }

        await page.getByLabel('Go to next page').click();

        await expect(tableHelper.getRows(page)).toHaveCount(3);

        await page.getByLabel('Go to previous page').click();

        await expect(tableHelper.getRows(page)).toHaveCount(10);

        await page.getByLabel('Go to next page').click();

        await page.getByLabel('10').first().click();
        await page.getByRole('option', { name: '25' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(13);

        await page.getByLabel('25').first().click();
        await page.getByRole('option', { name: '50' }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(13);

        await page.getByLabel('50').first().click();
        await page.getByRole('option', { name: '5', exact: true }).click();

        await expect(tableHelper.getRows(page)).toHaveCount(5);

        await selectAtLeastOneRow(page);
        await page.getByTestId(STARS.toolbarActions.bulkDelete.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.actions.update.id), /.*get$/);

    });

    test('Sorting on Aggregation Table', async ({ page }) => {
        // Create test galaxy
        const GALAXY_NAME_2 = TEST_DATA_PREFIX + faker.string.alpha(10);
        const nameList = ["a", 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm'];

        await prepareTest(page, GALAXY_NAME_2);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: GALAXY_NAME_2, type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: GALAXY_NAME_2, exact: true }).click();

        for (const name of nameList) {
            await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(STARS.toolbarActions.create.id), /.*template$/);
            await page.getByRole('textbox', { name: 'Name' }).fill(name);
            await page.waitForTimeout(800); // F16
            await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
            await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.actions.update.id), /.*get$/);
        }

        // Bug 2 workaround: plain-value column headers emit no `data-testid` in the current react-template.
        // Fall back to `getByRole('columnheader', { name })`. See delegation report Bug 2.
        await page.getByRole('columnheader', { name: new RegExp(`^${STARS.columns.name.label}(\\s|$)`) }).click();

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'a' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'b' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'c' }],
        ]);

        // Bug 2 workaround: see above.
        await page.getByRole('columnheader', { name: new RegExp(`^${STARS.columns.name.label}(\\s|$)`) }).click();

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'm' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'l' }],
            [{ cellName: 'name', textOperation: 'Contain', value: 'k' }],
        ]);

        // Bug 2 workaround: see above.
        await page.getByRole('columnheader', { name: new RegExp(`^${STARS.columns.name.label}(\\s|$)`) }).click();

        await selectAtLeastOneRow(page);
        await page.getByTestId(STARS.toolbarActions.bulkDelete.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.actions.update.id), /.*get$/);
    });


});
