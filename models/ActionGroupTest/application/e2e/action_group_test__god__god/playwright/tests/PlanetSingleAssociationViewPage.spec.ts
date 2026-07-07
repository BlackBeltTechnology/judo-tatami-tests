import { test, Page, expect } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import { ViewCreatureTemplateForm, ViewCreatureView, ViewGalaxyView, ViewPlanetForm, ViewPlanetTable, ViewPlanetView, ViewStarForm, ViewStarView } from '../helpers/visualElementIds/VisualElementIds';
import { assertRows, createOnAccesList, fillPrimitiveCheckBox, fillPrimitiveField, fillSingleRelationElement, formatNumber, navigateToAccess, openAddAndApplyFilters, openClearAndApplyFilters, submitOnAccesListCreate, TEST_DATA_PREFIX } from '../helpers/utils';

test.describe('Test Single Association View Page', () => {
    const tableHelper: TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, galaxyName: string, starName: string, planet1Name: string, planet2Name: string): Promise<void> => {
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

        await navigateToAccess(page, '󰵲 Galaxies');

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
        ]);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByText(galaxyName), /.*~get$/);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.view.group.group.stars.toolbarActions.create.id), /.*template$/);
        const _starNameInput = page.getByTestId(ViewStarForm.form.name.id).locator('input');
        await _starNameInput.click();
        await _starNameInput.fill(starName);
        await page.waitForTimeout(800); // F16
        // F14 nested-form Ok: keep label
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
          await page.waitForTimeout(200);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.actions.update.id), /.*~get$/);

        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: starName }],
        ]);

        await page.getByText(starName).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewStarView.view.planets.toolbarActions.create.id), /.*template$/);
        await page.getByTestId(ViewPlanetForm.form.name.id).locator('input').fill(planet1Name);
        await page.waitForTimeout(800); // F16
        // F14 nested-form Ok: keep label
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
        
        await page.waitForTimeout(300);

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewStarView.view.planets.toolbarActions.create.id), /.*template$/);
        await page.getByTestId(ViewPlanetForm.form.name.id).locator('input').fill(planet2Name);
        await page.waitForTimeout(800); // F16
        // F14 nested-form Ok: keep label
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);

        await page.waitForTimeout(300);
        // await expect(tableHelper.getRows(page)).toHaveCount(2);
        // await assertRows(tableHelper, page, [
        //     [{ cellName: 'name', textOperation: 'Contain', value: planet1Name }],
        // ]);

        // F14 nested-form Ok: keep label
        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Ok' }), /.*~validate$/);
        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.actions.update.id), /.*get$/);

        await page.getByRole('gridcell', { name: starName }).click();
        await page.getByRole('gridcell', { name: planet1Name }).click();

    };

    test('Can navigate from creature view page to planet view page', async ({ page }) => {
        await apiHelper.gotoWithWait(page);
        await page.getByRole('button', { name: '󱗃 Creatures' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: 'Adam', type: 'text' },
        ]);

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Adam' }, { cellName: 'id', textOperation: 'Contain', value: '1' }],
        ]);

        await page.getByRole('gridcell', { name: 'Adam' }).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰈈' }), /.*get$/);  

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: 'Adam', type: 'text' },
        ], false);

        await assertRows(tableHelper, page, [
            [{ cellName: 'name', textOperation: 'Contain', value: 'Adam' }, { cellName: 'id', textOperation: 'Contain', value: '1' }],
        ]);
    });

    test('Single Association Association Table Actions', async ({ page }) => {
        const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const planet1Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const planet2Name = TEST_DATA_PREFIX + faker.string.alpha(10);
        const creatureName = TEST_DATA_PREFIX + faker.string.alpha(10);
        const id = faker.number.int({min: 1000, max: 1000000})

        await prepareTest(page, galaxyName, starName, planet1Name, planet2Name);

        await page.getByTestId(ViewPlanetView.actions.createLife.id).click();

        await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewPlanetView.view.group_2.right.creatures.toolbarActions.createCreature.id), /.*template$/);
        const _creatureIdInput = page.getByTestId(ViewCreatureTemplateForm.form.id.id).locator('input');
        await _creatureIdInput.click();
        await _creatureIdInput.fill(id.toString());
        await page.waitForTimeout(800); // F16
        const _creatureNameInput = page.getByTestId(ViewCreatureTemplateForm.form.name.id).locator('input');
        await _creatureNameInput.click();
        await _creatureNameInput.fill(creatureName);
        await page.waitForTimeout(800); // F16

        apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewCreatureTemplateForm.actions.viewPlanetViewGroup_2RightCreaturesCreateCreatureOperationFormCallButton.id), /.*get$/);

        await page.getByRole('gridcell', { name: creatureName }).click();

        await expect(page.getByTestId(ViewCreatureView.view.planet.id).locator('input')).toHaveValue(planet1Name);
    
        await page.getByRole('button', { name: '󰈈' }).click();

        await expect(page.getByTestId("application-page-header-title")).toContainText(planet1Name);
        await expect(tableHelper.getRows(page)).toHaveCount(1);
        await page.getByRole('gridcell', { name: creatureName }).click();

        await page.getByRole('button', { name: '󰅀' }).click();
        await page.getByRole('menuitem', { name: '󰌷 Open selector dialog' }).click();

        await openAddAndApplyFilters(page, apiHelper, [
            { attributeName: 'Name', startOption: 'Like', option: 'Like', value: planet2Name, type: 'text' },
        ]);

        await page.getByRole('gridcell', { name: planet2Name }).click();
        await page.getByTestId(ViewPlanetTable.actions.set.id).click();

        await expect(page.getByTestId(ViewCreatureView.view.planet.id).locator('input')).toHaveValue(planet2Name);

        await page.getByRole('button', { name: '󰅀' }).click();
        await page.getByRole('menuitem', { name: '󰌸 Unset element' }).click();

        await expect(page.getByTestId(ViewCreatureView.view.planet.id).locator('input')).toBeEmpty();

    });

});
