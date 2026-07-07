import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker, pl } from '@faker-js/faker';
import { ViewCreatureTable, ViewCreatureTemplateForm, ViewGalaxyView, ViewMessageTable, ViewMessageView, ViewPlanetForm, ViewPlanetView, ViewSignTable, ViewStarForm, ViewStarView } from '../helpers/visualElementIds/VisualElementIds';
import { assertRows, createOnAccesList, fillPrimitiveCheckBox, fillPrimitiveField, fillSingleRelationElement, formatNumber, navigateToAccess, openAddAndApplyFilters, openClearAndApplyFilters, submitOnAccesListCreate, TEST_DATA_PREFIX } from '../helpers/utils';

test.describe('Test the row operations on Planet', () => {
    const tableHelper : TableHelper = new TableHelper();
    const apiHelper : ApiHelper = new ApiHelper();

    const prepareTest = async (page: Page, galaxyName: string, starName: string, planetName: string, creatureName : string, creatureID : number): Promise<void> => {
          await apiHelper.gotoWithWait(page);
          await navigateToAccess(page, '󰵲 Galaxies');
          await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
          await fillPrimitiveField(page, "Name *", galaxyName);
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveCheckBox(page, "Real", true);
          await page.waitForTimeout(250); // W7 post-revert: Bug 3 (DebouncedTextField) per-fill debounce flush
          await fillPrimitiveField(page, "Constellation *", 'Aries');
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
               { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: galaxyName, type: 'text' },
          ]);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByText(galaxyName), /.*~get$/);

          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.view.group.group.stars.toolbarActions.create.id), /.*template$/);
          const _starNameInput = page.getByTestId(ViewStarForm.form.name.id).locator('input');
          await _starNameInput.click();
          await _starNameInput.fill(starName);
          await page.waitForTimeout(800); // F16
          await page.waitForTimeout(200);
          // F14 nested-form Ok: keep label (JNG-6391 family)
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*validate$/);
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.actions.update.id), /.*~get$/);


          await expect(tableHelper.getRows(page)).toHaveCount(1);
          await assertRows(tableHelper, page, [
               [{ cellName: 'name', textOperation: 'Contain', value: starName }],
          ]);

          await page.getByText(starName).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewStarView.view.planets.toolbarActions.create.id), /.*template$/);
          await page.getByTestId(ViewPlanetForm.form.name.id).locator('input').fill(planetName);
          await page.waitForTimeout(800); // F16
          // F14 nested-form Ok: keep label (JNG-6391 family)
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰄬 Ok' }), /.*~validate$/);
          await page.waitForTimeout(200);
          await expect(tableHelper.getRows(page.getByRole('dialog'))).toHaveCount(1);
          await assertRows(tableHelper, page, [
               [{ cellName: 'name', textOperation: 'Contain', value: planetName }],
          ]);

          // F14 nested-form Ok: keep label (JNG-6391 family)
          await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󰆓 Ok' }), /.*~validate$/);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.actions.update.id), /.*get$/);

          await page.getByRole('gridcell', { name: starName }).click();
          await page.getByRole('gridcell', { name: planetName }).click();

          await page.getByTestId(ViewPlanetView.actions.createLife.id).click();

          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewPlanetView.view.group_2.right.creatures.toolbarActions.createCreature.id), /.*template$/);
          const _creatureNameInput = page.getByTestId(ViewCreatureTemplateForm.form.name.id).locator('input');
          await _creatureNameInput.click();
          await _creatureNameInput.fill(creatureName);
          await page.waitForTimeout(800); // F16
          const _creatureIdInput = page.getByTestId(ViewCreatureTemplateForm.form.id.id).locator('input');
          await _creatureIdInput.click();
          await _creatureIdInput.fill(creatureID.toString());
          await page.waitForTimeout(800); // F16
          await page.waitForTimeout(300);  // wait for DebouncedNumericInput debounce/onBlur flush before next click (JNG-6391)
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewCreatureTemplateForm.form.signs.toolbarActions.add.id), /.*range$/);
          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Sign', startOption: 'Like', option: 'Like', value: 'burning bush', type: 'text' },
          ]);
          await page.getByRole('row', { name: 'burning bush 󰅙' }).locator('input[type="checkbox"]').check() /* F3 */;
          await page.getByTestId(ViewSignTable.actions.add.id).click();
          await page.waitForTimeout(200);
          await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewCreatureTemplateForm.actions.viewPlanetViewGroup_2RightCreaturesCreateCreatureOperationFormCallButton.id), /.*get$/);

     };

     test('Row operation with mapped output in View Page (hateGod, loveGod 1..1)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName, creature0Name, creatureID);

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: creature0Name, type: 'text' },
          ], false);
          await page.waitForTimeout(300);

          await page.getByRole('button', { name: '󰍝' }).click();
          // F11: menu item testid is now `${scalar}-${rowUUID}` — prefix match, portal-scoped so .first().
          await page.locator(`[data-testid^="${ViewPlanetView.view.group_2.right.creatures.rowActions.hateGod.id}-"]`).first().click();

          await expect(page.getByText('I hate you, God!')).toBeVisible();
          await page.getByTestId(ViewMessageView.actions.back.id).click();

          await page.getByRole('button', { name: '󰍝' }).click();
          // F11 (see above).
          await page.locator(`[data-testid^="${ViewPlanetView.view.group_2.right.creatures.rowActions.loveGod.id}-"]`).first().click();

          await expect(page.getByText('I love you, God!')).toBeVisible();
          await page.getByTestId(ViewMessageView.actions.back.id).click();

    });

          test('Row operation with mapped input in View Page (talkToGod 1..1)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName, creature0Name, creatureID);

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: creature0Name, type: 'text' },
          ], false);
          await page.waitForTimeout(300);

          await page.getByRole('button', { name: '󰍝' }).click();
          // F11 prefix-match for per-row-suffixed menu item.
          await page.locator(`[data-testid^="${ViewPlanetView.view.group_2.right.creatures.rowActions.talkToGod.id}-"]`).first().click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'message', startOption: 'Like', option: 'Like', value: "message1", type: 'text' },
          ]);

          await page.getByRole('row', { name: 'Message1' }).locator('input[type="checkbox"]').check() /* F3 */;
          await Promise.all([
               page.waitForResponse(resp => resp.url().includes('api/ActionGroupTest/God/God/View/Creature/talkToGod') && resp.status() !== 400),
               page.getByTestId(ViewMessageTable.actions.viewPlanetViewGroup_2RightCreaturesTalkToGodCallOperation.id).click()
           ]);

    });

    test('Row operation with mapped output Table Page (hateGod, loveGod 1..1))', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName, creature0Name, creatureID);

          await page.getByRole('button', { name: '󱗃 Creatures' }).click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: creature0Name, type: 'text' },
          ]);
          await page.waitForTimeout(300);

          await page.getByRole('button', { name: '󰍝' }).click();
          // F11 (see above).
          await page.locator(`[data-testid^="${ViewCreatureTable.table.table.rowActions.hateGod.id}-"]`).first().click();

          await expect(page.getByText('I hate you, God!')).toBeVisible();
          await page.getByTestId(ViewMessageView.actions.back.id).click();

          await page.getByRole('button', { name: '󰍝' }).click();
          await page.locator(`[data-testid^="${ViewCreatureTable.table.table.rowActions.loveGod.id}-"]`).first().click();

          await expect(page.getByText('I love you, God!')).toBeVisible();
          await page.getByTestId(ViewMessageView.actions.back.id).click();

    });

        test('Row operation with mapped input in Table Page (talkToGod 1..1)', async ({ page }) => {
          const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const planetName = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creature0Name = TEST_DATA_PREFIX + faker.string.alpha(10);
          const creatureID = faker.number.int({min: 1000, max: 1000000})

          await prepareTest(page, galaxyName, starName, planetName, creature0Name, creatureID);

          await page.getByRole('button', { name: '󱗃 Creatures' }).click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: creature0Name, type: 'text' },
          ]);
          await page.waitForTimeout(300);

          await page.getByRole('button', { name: '󰍝' }).click();
          // F11 prefix-match for per-row-suffixed menu item.
          await page.locator(`[data-testid^="${ViewCreatureTable.table.table.rowActions.talkToGod.id}-"]`).first().click();

          await openAddAndApplyFilters(page, apiHelper, [
               { attributeName: 'message', startOption: 'Like', option: 'Like', value: "message1", type: 'text' },
          ]);

          await page.getByRole('row', { name: 'Message1' }).locator('input[type="checkbox"]').check() /* F3 */;
          await Promise.all([
               page.waitForResponse(resp => resp.url().includes('api/ActionGroupTest/God/God/View/Creature/talkToGod') && resp.status() !== 400),
               page.getByTestId(ViewMessageTable.actions.viewCreatureTableTalkToGodCallOperation.id).click()
           ]);

    });

});
