import { test, expect, Page } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { assertRows, checkCheckboxPrimitiveCheckBoxHasValue, checkPrimitiveFieldHasValue, checkSingleRelationElementHasValue, createOnAccesList, fillPrimitiveCheckBox, fillPrimitiveField, fillSingleRelationElement, formatNumber, navigateToAccess, navigateToAnAccessListElement, openAddAndApplyFilters, openClearAndApplyFilters, openCollectionRelationElementCreate, submitCollectioRelationElementCreate, submitOnAccesListCreate, TEST_DATA_PREFIX, updateAccessViewPage } from '../helpers/utils';
import { ViewGalaxyView, ViewMatterCreatorForm } from '../helpers/visualElementIds/VisualElementIds';

// Catalogue path aliases (lexical disambiguation per design D2).
const GALAXY_V = ViewGalaxyView.view.group;
const GALAXY_V_STARS = GALAXY_V.group.stars;
const MATTER_FORM = ViewMatterCreatorForm.form;
const MATTER_F_ACTIONS = ViewMatterCreatorForm.actions;

test.describe('Galaxies Access View Page', () => {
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
        await fillSingleRelationElement(page, page, 'Astronomer', 'Jocelyn Bell Burnell');
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await page.waitForTimeout(400); // W6 post-revert: Bug 3 (DebouncedTextField) debounce flush before submit
        await submitOnAccesListCreate(page);
    };

    test('Primitive types are present, values are fine on Access View page', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);

        await prepareTest(page, galaxyName);
        
        await navigateToAccess(page, '󰵲 Galaxies');

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);

        await navigateToAnAccessListElement(page, page, galaxyName);

        await checkPrimitiveFieldHasValue(page, "Name *", galaxyName);
        await checkCheckboxPrimitiveCheckBoxHasValue(page, "Real", true);
        await checkPrimitiveFieldHasValue(page, "Constellation *", 'Aries');
        await checkPrimitiveFieldHasValue(page, "Origin Of Name", 'Origin...');
        await checkCheckboxPrimitiveCheckBoxHasValue(page, "Naked Eye", true);
        await checkPrimitiveFieldHasValue(page, "Magnitude", '2.34');
        await checkPrimitiveFieldHasValue(page, "Discovered", '11/05/2024 12:12:12');
        await checkSingleRelationElementHasValue(page, 'Astronomer', 'Jocelyn Bell Burnell');

        await navigateToAccess(page, '󰵲 Galaxies');
        await openClearAndApplyFilters(page, apiHelper, 1);
    });

    test('Relation types are present on Access View page', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const mass0 = faker.number.int({min: 1000, max: 1000000})
        await prepareTest(page, galaxyName);

        await navigateToAccess(page, '󰵲 Galaxies');

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await expect(tableHelper.getRows(page)).toHaveCount(1);

        await navigateToAnAccessListElement(page, page, galaxyName);

        await expect(page.getByTestId(GALAXY_V.discoverer.astronomer.id).locator('input')).toHaveValue('Jocelyn Bell Burnell');

        await page.getByRole('button', { name: '󰵲 Create Matter 󰅀' }).click();
        await page.getByText('Create Dark Matter').click();
        await page.getByTestId(MATTER_FORM.mass.id).locator('input').fill(mass0.toString());
        await page.waitForTimeout(800); // F16
        await page.getByTestId(MATTER_FORM.shortNote.id).locator('input').click();
        await page.getByTestId(MATTER_FORM.shortNote.id).locator('input').fill('dark');
        await page.waitForTimeout(800); // F16
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(MATTER_F_ACTIONS.viewGalaxyViewGroupGroup_3ActionGroupCreateDarkMatterOperationFormCallButton.id), /.*get$/);

        await page.getByTestId(GALAXY_V.group_3.matter.id).click();

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'type', textOperation: 'Contain', value: 'dark' }, { cellName: 'mass', textOperation: 'Contain', value: formatNumber(mass0) }],
        ]);

        await page.getByRole('button', { name: '󰁍 Back' }).click();

        await checkPrimitiveFieldHasValue(page, "Name *", galaxyName);
        await checkCheckboxPrimitiveCheckBoxHasValue(page, "Real", true);
        await checkPrimitiveFieldHasValue(page, "Constellation *", 'Aries');
        await checkPrimitiveFieldHasValue(page, "Origin Of Name", 'Origin...');
        await checkCheckboxPrimitiveCheckBoxHasValue(page, "Naked Eye", true);
        await checkPrimitiveFieldHasValue(page, "Magnitude", '2.34');
        await checkPrimitiveFieldHasValue(page, "Discovered", '11/05/2024 12:12:12');
        await checkSingleRelationElementHasValue(page, 'Astronomer', 'Jocelyn Bell Burnell');

        await navigateToAccess(page, '󰵲 Galaxies');
        await openClearAndApplyFilters(page, apiHelper, 1);

        await page.getByRole('button', { name: '󰗣 Matters' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Mass', startOption: 'Equal', option: 'Equal', value: mass0.toString(), type: 'numeric' },
        ]);

        await assertRows(tableHelper, page, [
            [{ cellName: 'mass', textOperation: 'Have', value: formatNumber(mass0) }],
        ]);
    });

    test('Edit primitives in Access View page', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const galaxyName1 = galaxyName + '1';
        await prepareTest(page, galaxyName);

        await navigateToAccess(page, '󰵲 Galaxies');

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await navigateToAnAccessListElement(page, page, galaxyName);

        await fillPrimitiveField(page, "Name *", galaxyName1);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveCheckBox(page, "Real", true);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveCheckBox(page, "Real", false);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveField(page, "Constellation *", 'Aries1');
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveField(page, "Origin Of Nam", 'Origin of');
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveCheckBox(page, "Naked Eye", true);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveCheckBox(page, "Naked Eye", false);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveField(page, "Magnitude", '');
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveField(page, "Discovered", '11/04/2024 11:11:11');
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await updateAccessViewPage(page);

        await checkPrimitiveFieldHasValue(page, "Name *", galaxyName1);
        await checkCheckboxPrimitiveCheckBoxHasValue(page, "Real", false);
        await checkPrimitiveFieldHasValue(page, "Constellation *", 'Aries1');
        await checkPrimitiveFieldHasValue(page, "Origin Of Name", 'Origin of');
        await checkCheckboxPrimitiveCheckBoxHasValue(page, "Naked Eye", false);
        await checkPrimitiveFieldHasValue(page, "Magnitude", '');
        await checkPrimitiveFieldHasValue(page, "Discovered", '11/04/2024 11:11:11');

        await navigateToAccess(page, '󰵲 Galaxies');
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
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        await prepareTest(page, galaxyName);

        await navigateToAccess(page, '󰵲 Galaxies');
        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await navigateToAnAccessListElement(page, page, galaxyName);
    
        await fillPrimitiveField(page, "Name *", '');
    
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveField(page, "Constellation *", '');
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush

        await updateAccessViewPage(page, '󰆓 Update', /.*update/);

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');
        await expect(page.getByText('Missing required attribute.').nth(1)).toHaveText('Missing required attribute.');
    });

    test('Removing required primitive value in edit mode not cause validation error in nested validation', async ({ page }) => {
        await apiHelper.gotoWithWait(page);
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        await navigateToAccess(page, '󰵲 Galaxies');
        let starsTable = page.locator('[data-table-name="stars"]');

        await prepareTest(page, galaxyName);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: galaxyName }).click();

        await fillPrimitiveField(page, "Name *", '');
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveField(page, "Constellation  *", '');
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush

        // After fillPrimitiveField('') the Constellation input still has a pending 200ms
        // debounce that only flushes on blur (DebouncedTextField/Numeric onBlur-flush
        // pattern from JNG-6391/6393). Playwright's fill() does NOT trigger blur, so the
        // form stays dirty-pending and the inner Stars Create button's onClick is gated.
        // Tab + wait > debounce window before clicking. Click target uses stable testid
        // from VisualElementIds catalog. See diagnosis 2026-04-30.
        await page.keyboard.press('Tab');
        await page.waitForTimeout(250);
        await page.getByTestId(ViewGalaxyView.view.group.group.stars.toolbarActions.create.id).click();
        await submitCollectioRelationElementCreate(page, starsTable);

        await expect(page.getByText('Missing required attribute.')).toBeVisible();
        await fillPrimitiveField(page.getByRole('dialog'), "Name", 'A');
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await page.waitForTimeout(200);
        await submitCollectioRelationElementCreate(page, starsTable);
        await page.waitForTimeout(200);
        await updateAccessViewPage(page, '󰆓 Update', /.*update/);

        await expect(page.getByText('Missing required attribute.').nth(0)).toHaveText('Missing required attribute.');
        await expect(page.getByText('Missing required attribute.').nth(1)).toHaveText('Missing required attribute.');
    });

    test.skip('The table action are not available when the view is in edit mode (composition aggregations)', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
        let starsTable = page.locator('[data-table-name="stars"]');

        await prepareTest(page, galaxyName);

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: galaxyName }), /.*get$/);
        
        await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
        await fillPrimitiveField(page.getByRole('dialog'), "Name", starName);
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await page.waitForTimeout(400); // W6 post-revert: Bug 3 (DebouncedTextField) debounce flush before submit
        await submitOnAccesListCreate(page);

        await fillPrimitiveField(page, "Name", galaxyName + '_Diff');
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await fillPrimitiveField(page, "Constellation", 'Aries_Diff');
        await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
        await page.waitForTimeout(200);

        await expect(page.getByRole('row', { name: 'Select row ' + starName }).getByRole('button')).toBeDisabled();
        await expect(page.getByTestId(GALAXY_V_STARS.toolbarActions.create.id)).toBeDisabled();
        await expect(page.getByTestId(GALAXY_V_STARS.toolbarActions.export.id)).toBeDisabled();
        await expect(page.getByTestId(GALAXY_V_STARS.toolbarActions.filter.id)).toBeEnabled();

        await updateAccessViewPage(page);

        await expect(page.getByRole('row', { name: 'Select row ' + starName }).getByRole('button')).toBeEnabled();
        await expect(page.getByTestId(GALAXY_V_STARS.toolbarActions.create.id)).toBeEnabled();
        await expect(page.getByTestId(GALAXY_V_STARS.toolbarActions.export.id)).toBeEnabled();
        await expect(page.getByTestId(GALAXY_V_STARS.toolbarActions.filter.id)).toBeEnabled();
        
    });

});
