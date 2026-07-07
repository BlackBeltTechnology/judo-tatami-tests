import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import { assertRows, createOnAccesList, fillPrimitiveCheckBox, fillPrimitiveField, fillSingleRelationElement, navigateToAccess, openAddAndApplyFilters, submitOnAccesListCreate, TEST_DATA_PREFIX } from '../helpers/utils';
import { ViewGalaxyView, ViewStarForm, ViewStarView, PlatformTestIds } from '../helpers/visualElementIds/VisualElementIds';

// Catalogue path aliases (lexical disambiguation per design D2).
const GALAXY_V_STARS = ViewGalaxyView.view.group.group.stars;
const GALAXY_V_ACTIONS = ViewGalaxyView.actions;
const STAR_F = ViewStarForm.form;
const STAR_V = ViewStarView.view;
const STAR_V_ACTIONS = ViewStarView.actions;
const STAR_V_PLANETS = STAR_V.planets;

test.describe('Test the BULK operations on Stars', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, galaxyName: string): Promise<void> => {
        await apiHelper.gotoWithWait(page);
        await navigateToAccess(page, '󰵲 Galaxies');
        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
        await fillPrimitiveField(page, "Name *", galaxyName);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveCheckBox(page, "Real", true);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveField(page, "Constellation *", 'Aries');
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveField(page, "OriginOfName", 'Origin...');
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveCheckBox(page, "Naked Eye", true);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveField(page, "Magnitude", '2.34', true);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveField(page, "Discovered", '11/05/2024 12:12:12');
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await page.waitForTimeout(400); // W6 post-revert: Bug 3 (DebouncedTextField) debounce flush before submit
        await submitOnAccesListCreate(page);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByText(galaxyName), /.*~get$/);
     };

     test('Table BULK Operation (startWar, endWar) (Composition Aggregation)', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const starName = TEST_DATA_PREFIX + + faker.string.alpha(10);
        const planetName1 = TEST_DATA_PREFIX + 'A' + faker.string.alpha(10);
        const planetName2 = TEST_DATA_PREFIX + 'B' + faker.string.alpha(10);

        await prepareTest(page, galaxyName);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(GALAXY_V_STARS.toolbarActions.create.id), /.*template$/);
        await page.getByTestId(STAR_F.name.id).locator('input').fill(starName);
        await page.waitForTimeout(800); // F16
        await page.getByRole('button', { name: '󰄬 Ok' }).click();
        await page.getByTestId(GALAXY_V_ACTIONS.update.id).click();
        await page.getByRole('gridcell', { name: starName }).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(STAR_V_PLANETS.toolbarActions.create.id), /.*template$/);
        await page.getByRole('textbox').fill(planetName1);
        await page.waitForTimeout(800); // F16
        await page.getByRole('button', { name: '󰄬 Ok' }).click();
        await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(STAR_V_PLANETS.toolbarActions.create.id), /.*template$/);
        await page.getByRole('textbox').fill(planetName2);
        await page.waitForTimeout(800); // F16
        await page.getByRole('button', { name: '󰄬 Ok' }).click();
        await page.waitForTimeout(200);
        await page.getByRole('button', { name: '󰆓 Ok' }).click();
        await page.getByRole('button', { name: '󰆓 Update' }).click();

        await page.getByRole('gridcell', { name: 'A' }).click();

        await page.getByText('name', { exact: true }).click();

        await page.getByRole('row').nth(1).locator('> div[data-field="habitable"]').locator('> div span')

        await expect(tableHelper.getRows(page)).toHaveCount(3);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: planetName1 }, { cellName: 'habitable', textOperation: 'BooleanValue', value: 'undefined' }, { cellName: 'inhabited', textOperation: 'BooleanValue', value: 'false' }, { cellName: 'peaceful', textOperation: 'BooleanValue', value: 'undefined' }],
            [{ cellName: 'name', textOperation: 'Contain', value: planetName2 }, { cellName: 'habitable', textOperation: 'BooleanValue', value: 'undefined' }, { cellName: 'inhabited', textOperation: 'BooleanValue', value: 'false' }, { cellName: 'peaceful', textOperation: 'BooleanValue', value: 'undefined' }],
        ]);

        await page.getByRole('row', { name: `${planetName2}` }).locator('input[type="checkbox"]').check() /* F3 */;

        await page.getByTestId(STAR_V_PLANETS.toolbarActions.startWar.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id) /* F8 */, /.*~get$/)

        await expect(tableHelper.getRows(page)).toHaveCount(3);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: planetName1 }, { cellName: 'habitable', textOperation: 'BooleanValue', value: 'undefined' }, { cellName: 'inhabited', textOperation: 'BooleanValue', value: 'false' }, { cellName: 'peaceful', textOperation: 'BooleanValue', value: 'undefined' }],
            [{ cellName: 'name', textOperation: 'Contain', value: planetName2 }, { cellName: 'habitable', textOperation: 'BooleanValue', value: 'undefined' }, { cellName: 'inhabited', textOperation: 'BooleanValue', value: 'false' }, { cellName: 'peaceful', textOperation: 'BooleanValue', value: 'false' }],
        ]);

        await page.getByRole('row', { name: `${planetName1}` }).locator('input[type="checkbox"]').check() /* F3 */;
        await page.getByTestId(STAR_V_PLANETS.toolbarActions.startWar.id).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id) /* F8 */, /.*~get$/);

        await expect(tableHelper.getRows(page)).toHaveCount(3);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: planetName1 }, { cellName: 'habitable', textOperation: 'BooleanValue', value: 'undefined' }, { cellName: 'inhabited', textOperation: 'BooleanValue', value: 'false' }, { cellName: 'peaceful', textOperation: 'BooleanValue', value: 'false' }],
            [{ cellName: 'name', textOperation: 'Contain', value: planetName2 }, { cellName: 'habitable', textOperation: 'BooleanValue', value: 'undefined' }, { cellName: 'inhabited', textOperation: 'BooleanValue', value: 'false' }, { cellName: 'peaceful', textOperation: 'BooleanValue', value: 'false' }],
        ]);

        await page.getByRole('row', { name: `${planetName1}` }).locator('input[type="checkbox"]').check() /* F3 */;
        await page.getByRole('row', { name: `${planetName2}` }).locator('input[type="checkbox"]').check() /* F3 */;

    
        await page.getByTestId(STAR_V_PLANETS.toolbarActions.endWar.id).click();
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id) /* F8 */, /.*~get$/);

        await expect(tableHelper.getRows(page)).toHaveCount(3);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: planetName1 }, { cellName: 'habitable', textOperation: 'BooleanValue', value: 'undefined' }, { cellName: 'inhabited', textOperation: 'BooleanValue', value: 'false' }, { cellName: 'peaceful', textOperation: 'BooleanValue', value: 'true' }],
            [{ cellName: 'name', textOperation: 'Contain', value: planetName2 }, { cellName: 'habitable', textOperation: 'BooleanValue', value: 'undefined' }, { cellName: 'inhabited', textOperation: 'BooleanValue', value: 'false' }, { cellName: 'peaceful', textOperation: 'BooleanValue', value: 'true' }],
        ]);

    });

  
});
