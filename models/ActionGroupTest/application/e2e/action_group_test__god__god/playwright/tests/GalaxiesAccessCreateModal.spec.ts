import { test, expect } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { checkCheckboxPrimitiveCheckBoxHasValue, checkPrimitiveFieldHasValue, createOnAccesList, fillPrimitiveCheckBox, fillPrimitiveField, formatNumber, navigateToAccess, navigateToAnAccessListElement, openAddAndApplyFilters, submitOnAccesListCreate, TEST_DATA_PREFIX } from '../helpers/utils';
import { ViewGalaxyForm, ViewGalaxyTable, PlatformTestIds } from '../helpers/visualElementIds/VisualElementIds';

// Catalogue path aliases (lexical disambiguation per design D2).
const GALAXY_F = ViewGalaxyForm.form;
const GALAXY_T = ViewGalaxyTable.table.table;

test.describe('Galaxies Access Create Modal', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    test('Missing mandatory fields trigger validation error on Galaxies Create Form', async ({ page }) => {
        await apiHelper.gotoWithWait(page);

        await navigateToAccess(page, '󰵲 Galaxies');

        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
        await page.waitForTimeout(400); // W6 post-revert: Bug 3 (DebouncedTextField) debounce flush before submit

        await submitOnAccesListCreate(page, page, '󰆓 Create', /.*create$/);

        await expect(page.getByText('Missing required attribute.').nth(0)).toBeDefined();
        await expect(page.getByText('Missing required attribute.').nth(1)).toBeDefined();
        await expect(page.getByTestId(GALAXY_F.name.id).locator('input')).toBeEmpty();
        await expect(page.getByTestId(GALAXY_F.constellation.id).locator('input')).toBeEmpty();
    });

    test('Primitive types can be filled out on Galaxies Create Form and created view page has the previously filled data', async ({ page }) => {
        await apiHelper.gotoWithWait(page);

        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const magnitude0 = faker.number.int({ min: 10, max: 5000 });

        await navigateToAccess(page, '󰵲 Galaxies');
        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
        await fillPrimitiveField(page, 'Name *', galaxyName);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveCheckBox(page, 'Real', true);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveField(page, 'Constellation *', galaxyName + 'Cons');
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveCheckBox(page, 'Naked Eye', true);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveField(page, 'Magnitude', magnitude0.toString(), true, false);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveField(page, 'OriginOfName', 'Origin');
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveField(page, 'Discovered', '11/05/2024 12:12:12');
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush

        // Assertions
        await checkPrimitiveFieldHasValue(page, 'Name *', galaxyName);
        await checkPrimitiveFieldHasValue(page, 'Constellation *', galaxyName + 'Cons');
        await checkCheckboxPrimitiveCheckBoxHasValue(page, 'Real', true);
        await checkPrimitiveFieldHasValue(page, 'Magnitude', formatNumber(magnitude0), true);
        await checkCheckboxPrimitiveCheckBoxHasValue(page, 'Naked Eye', true);
        await checkPrimitiveFieldHasValue(page, 'OriginOfName', 'Origin');
        await checkPrimitiveFieldHasValue(page, 'Discovered', '11/05/2024 12:12:12');

        await page.waitForTimeout(400); // W6 post-revert: Bug 3 (DebouncedTextField) debounce flush before submit

        await submitOnAccesListCreate(page);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);
        await navigateToAnAccessListElement(page, page, galaxyName);

        await checkPrimitiveFieldHasValue(page, 'Name *', galaxyName);
        await checkPrimitiveFieldHasValue(page, 'Constellation *', galaxyName + 'Cons');
        await checkCheckboxPrimitiveCheckBoxHasValue(page, 'Real', true);
        await checkPrimitiveFieldHasValue(page, 'Magnitude', formatNumber(magnitude0));
        await checkCheckboxPrimitiveCheckBoxHasValue(page, 'Naked Eye', true);
        await checkPrimitiveFieldHasValue(page, 'Origin Of Name', 'Origin');
        await checkPrimitiveFieldHasValue(page, 'Discovered', '11/05/2024 12:12:12');
        await navigateToAccess(page, '󰵲 Galaxies');

        await page.getByRole("row", { name : galaxyName}).getByRole('gridcell').first().click();
        await page.getByTestId(GALAXY_T.toolbarActions.bulkDelete.id).click();
        await page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id) /* F8 */.click();

        await expect(tableHelper.getRows(page)).toHaveCount(0);
    });

    test('Test name of Galaxy is unique', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const galaxy1Name = galaxyName + '-2';
        const constellationName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const constellation1Name = constellationName + '2';

        await apiHelper.gotoWithWait(page);

        await navigateToAccess(page, '󰵲 Galaxies');

        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
        await fillPrimitiveField(page, 'Name *', galaxyName);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await page.getByTestId(GALAXY_F.constellation.id).locator('input').click();
        await page.getByTestId(GALAXY_F.constellation.id).locator('input').fill(constellationName);
        await page.waitForTimeout(800); // F16
        await fillPrimitiveField(page, 'Constellation *', constellationName);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await page.getByTestId(GALAXY_F.nakedEye.id).locator('input').check();
        await page.waitForTimeout(400); // W6 post-revert: Bug 3 (DebouncedTextField) debounce flush before submit
        await submitOnAccesListCreate(page);

        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
        await fillPrimitiveField(page, 'Name *', galaxyName);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveField(page, 'Constellation *', constellation1Name);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await page.getByTestId(GALAXY_F.nakedEye.id).locator('input').check();
        await page.waitForTimeout(400); // W6 post-revert: Bug 3 (DebouncedTextField) debounce flush before submit
        await submitOnAccesListCreate(page, page, '󰆓 Create', /.*create$/);

        await expect(page.getByRole('paragraph')).toContainText('Identifier attribute is not unique.');

        await fillPrimitiveField(page, 'Name *', galaxy1Name);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush

        await page.waitForTimeout(400); // W6 post-revert: Bug 3 (DebouncedTextField) debounce flush before submit

        await submitOnAccesListCreate(page);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await expect(page.getByRole('grid')).toContainText(galaxyName);
        await expect(page.getByRole('grid')).toContainText(galaxy1Name);
    });

    test('Default values are filled correctly on Creatures (rewarded, punished)', async ({ page }) => {
        await apiHelper.gotoWithWait(page);

        await navigateToAccess(page, '󰇧 Planet', /.*get$/);
        // Filter the Creatures sub-table to 'Adam' before clicking the gridcell. Without
        // this, leftover X_TEST_* fixture rows pushed Adam off page 1 of the deployed env
        // (visible only after pagination), causing the bare gridcell lookup to time out.
        // doWait: false — Planet is a singleton view, so the Creatures sub-table is
        // filtered client-side and does NOT issue a /list|range/ network response.
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: 'Adam', type: 'text' },
        ], false);
        await page.getByRole('gridcell', { name: 'Adam' }).click();

        await checkPrimitiveFieldHasValue(page, 'Rewarded', '0');
        await checkPrimitiveFieldHasValue(page, 'Punished', '0');
        await checkPrimitiveFieldHasValue(page, 'Name', 'Adam');
        await checkPrimitiveFieldHasValue(page, 'ID *', '1');
    });
});
