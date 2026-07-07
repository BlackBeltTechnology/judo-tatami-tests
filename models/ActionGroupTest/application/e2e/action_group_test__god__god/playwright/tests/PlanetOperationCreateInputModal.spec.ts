import { test, expect, Page } from '@playwright/test';
import { faker } from '@faker-js/faker';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { ViewCreatureTemplateForm, ViewCreatureTable, ViewCreatureView, ViewGalaxyTable, ViewGalaxyView, ViewPlanetForm, ViewPlanetView, ViewStarForm, ViewStarView, PlatformTestIds } from '../helpers/visualElementIds/VisualElementIds';
import { openAddAndApplyFilters, openClearAndApplyFilters, TEST_DATA_PREFIX, assertRows, formatNumber, navigateToAccess, createOnAccesList, fillPrimitiveCheckBox, fillPrimitiveField, fillSingleRelationElement, submitOnAccesListCreate } from '../helpers/utils';

test.describe('Operation Create Input Modal (Transient Input)', async () => {
  const tableHelper : TableHelper = new TableHelper();
  const apiHelper : ApiHelper = new ApiHelper();

  const prepareTest = async (page: Page, galaxyName: string, starName: string, planetName: string): Promise<void> => {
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

    await page.getByTestId(ViewGalaxyView.view.group.group.stars.toolbarActions.create.id).click();
    await page.getByTestId(ViewStarForm.form.name.id).locator('input').click();
    await page.getByTestId(ViewStarForm.form.name.id).locator('input').fill(starName);
    await page.waitForTimeout(800); // F16
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewStarForm.actions.create.id), /.*validate$/);
          await page.waitForTimeout(200);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.actions.update.id), /.*~get$/);


    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await assertRows(tableHelper, page, [
         [{ cellName: 'name', textOperation: 'Contain', value: starName }],
    ]);

    await page.getByText(starName).click();

    await page.getByTestId(ViewStarView.view.planets.toolbarActions.create.id).click();
    await page.getByTestId(ViewPlanetForm.form.name.id).locator('input').fill(planetName);
    await page.waitForTimeout(800); // F16
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewPlanetForm.actions.create.id), /.*~validate$/);
    
    await page.waitForTimeout(200);
    await expect(tableHelper.getRows(page.getByRole('dialog'))).toHaveCount(1);
    await assertRows(tableHelper, page, [
         [{ cellName: 'name', textOperation: 'Contain', value: planetName }],
    ]);

    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewStarView.actions.update.id), /.*~validate$/);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyView.actions.update.id), /.*get$/);

    await page.getByRole('gridcell', { name: starName }).click();

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: planetName }), /.*get$/);
    await page.waitForTimeout(200);

  };

  test('Default values coming from backend are filled in', async ({ page }) => {
    await apiHelper.gotoWithWait(page);

    await page.getByRole('button', { name: '󰇧 Planet' }).click();

    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByTestId(ViewPlanetView.view.group_2.right.creatures.toolbarActions.createCreature.id), /.*template$/);

    await expect(page.getByTestId(ViewCreatureTemplateForm.form.id.id).locator('input')).not.toBeEmpty();
    await expect(page.getByTestId(ViewCreatureTemplateForm.form.name.id).locator('input')).toHaveValue('Creature');
  });

  test('Missing required attributes trigger validation errors', async ({ page }) => {
    await apiHelper.gotoWithWait(page);

    await page.getByRole('button', { name: '󰇧 Planet' }).click();

    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByTestId(ViewPlanetView.view.group_2.right.creatures.toolbarActions.createCreature.id), /.*template$/);
    await page.getByTestId(ViewCreatureTemplateForm.form.id.id).locator('input').click();
    await page.getByTestId(ViewCreatureTemplateForm.form.id.id).locator('input').fill('');
    await page.waitForTimeout(800); // F16
    await page.getByTestId(ViewCreatureTemplateForm.actions.viewPlanetViewGroup_2RightCreaturesCreateCreatureOperationFormCallButton.id).click();

    await expect(page.getByTestId(ViewCreatureTemplateForm._id)).toContainText('Missing required attribute.');
  });

  test('Sings table add, remove, bulk operations (add, remove) (Transient add, remove)', async ({ page }) => {

    const galaxyName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const creatureName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const starName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const planetName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const id = faker.number.int({min: 1000, max: 1000000})

    await prepareTest(page, galaxyName, starName, planetName)

    await page.getByTestId(ViewPlanetView.actions.createLife.id).click();

    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByTestId(ViewPlanetView.view.group_2.right.creatures.toolbarActions.createCreature.id), /.*template$/);
    await page.getByTestId(ViewCreatureTemplateForm.form.id.id).locator('input').click();
    await page.getByTestId(ViewCreatureTemplateForm.form.id.id).locator('input').fill(id.toString());
    await page.waitForTimeout(800); // F16
    await page.getByTestId(ViewCreatureTemplateForm.form.name.id).locator('input').click();
    await page.getByTestId(ViewCreatureTemplateForm.form.name.id).locator('input').fill(creatureName);
    await page.waitForTimeout(800); // F16

    // After fill(creatureName) the Name input has a pending debounce that only flushes
    // on blur (DebouncedTextField onBlur-flush from JNG-6391/6393). Tab to blur + wait
    // before clicking Add. Then click Add and wait for the selector dialog.
    await page.keyboard.press('Tab');
    await page.waitForTimeout(250);
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await expect(page.getByRole('dialog')).toBeVisible();


    // Pass doWait=false to skip applyFilters' strict /.*(list|range)$/ wait — the
    // selector dialog may have prefetched the list data on mount, in which case no
    // new request fires after Apply. Wait for the filtered row to appear instead.
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Sign', startOption: 'Like', option: 'Like', value: 'burning bush', type: 'text' },
    ], false);
    await expect(page.getByRole('row', { name: /Select row burning bush/ }).first()).toBeVisible();
    
    await page.getByRole('row', { name: 'burning bush 󰅙' }).locator('input[type="checkbox"]').check() /* F3 */;
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await page.waitForTimeout(200);

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await expect(page.getByTestId(ViewCreatureTemplateForm.form.signs._id)).toContainText('burning bush');
    await expect(page.getByTestId(ViewCreatureTemplateForm.form.signs._id)).not.toContainText('burning bush 2');

    // F11 prefix-match for per-row-suffixed row action.
    await page.locator(`[data-testid^="${ViewCreatureTemplateForm.form.signs.rowActions.remove.id}-"]`).first().click();

    apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByTestId(ViewCreatureTemplateForm.form.signs.toolbarActions.add.id), /.*range$/);

    await page.getByRole('row', { name: 'burning bush 󰅙' }).locator('input[type="checkbox"]').check() /* F3 */;
    await page.getByRole('row', { name: 'burning bush 2 󰅙' }).locator('input[type="checkbox"]').check() /* F3 */;
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await page.waitForTimeout(200);

    await expect(tableHelper.getRows(page)).toHaveCount(2);
    await expect(page.getByTestId(ViewCreatureTemplateForm.form.signs._id)).toContainText('burning bush');
    await expect(page.getByTestId(ViewCreatureTemplateForm.form.signs._id)).toContainText('burning bush 2');

    await page.getByRole('row', { name: 'burning bush 2 󰅙' }).locator('input[type="checkbox"]').check() /* F3 */;
    await page.getByTestId(ViewCreatureTemplateForm.form.signs.toolbarActions.bulkRemove.id).click();

    await page.waitForTimeout(200);
    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await expect(page.getByTestId(ViewCreatureTemplateForm.form.signs._id)).toContainText('burning bush');
    await expect(page.getByTestId(ViewCreatureTemplateForm.form.signs._id)).not.toContainText('burning bush 2');

    // MUI v8: 'Select all rows' header checkbox is deselect-only; tick the
    // remaining row's own checkbox to enable bulk-remove.
    await page.getByLabel('Select row', { exact: true }).first().check(); // F3
    await page.getByTestId(ViewCreatureTemplateForm.form.signs.toolbarActions.bulkRemove.id).click();

    await expect(tableHelper.getRows(page)).toHaveCount(0);
    await expect(page.getByTestId(ViewCreatureTemplateForm.form.signs._id)).not.toContainText('burning bush');
    await expect(page.getByTestId(ViewCreatureTemplateForm.form.signs._id)).not.toContainText('burning bush 2');

    apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByTestId(ViewCreatureTemplateForm.form.signs.toolbarActions.add.id), /.*range$/);
    await page.getByRole('row', { name: 'burning bush 󰅙' }).locator('input[type="checkbox"]').check() /* F3 */;
    await page.getByRole('button', { name: '󱫄 Add' }).click();
    await page.waitForTimeout(200);

    await expect(tableHelper.getRows(page)).toHaveCount(1);
    await expect(page.getByTestId(ViewCreatureTemplateForm.form.signs._id)).toContainText('burning bush');
    await expect(page.getByTestId(ViewCreatureTemplateForm.form.signs._id)).not.toContainText('burning bush 2');

    apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewCreatureTemplateForm.actions.viewPlanetViewGroup_2RightCreaturesCreateCreatureOperationFormCallButton.id), /.*get$/);

    await page.getByRole('gridcell', { name: creatureName }).click();

    await expect(page.getByTestId(ViewCreatureView.view.name.id).locator('input')).toHaveValue(creatureName);
    await expect(page.getByTestId(ViewCreatureView.view.id.id).locator('input')).toHaveValue(formatNumber(id));
    await expect(page.getByTestId(ViewCreatureView.view.rewarded.id).locator('input')).toHaveValue('0');
    await expect(page.getByTestId(ViewCreatureView.view.punished.id).locator('input')).toHaveValue('0');

  });

  test('After the create operation, the created item appeared', async ({ page }) => {
    const galaxyName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const creatureName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const starName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const planetName= TEST_DATA_PREFIX + faker.string.alpha(10);
    const id = faker.number.int({min: 1000, max: 1000000})

    await prepareTest(page, galaxyName, starName, planetName);

    await page.getByTestId(ViewPlanetView.actions.createLife.id).click();

    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByTestId(ViewPlanetView.view.group_2.right.creatures.toolbarActions.createCreature.id), /.*template$/);
    await page.getByTestId(ViewCreatureTemplateForm.form.id.id).locator('input').click();
    await page.getByTestId(ViewCreatureTemplateForm.form.id.id).locator('input').fill(id.toString());
    await page.waitForTimeout(800); // F16
    await page.getByTestId(ViewCreatureTemplateForm.form.name.id).locator('input').click();
    await page.getByTestId(ViewCreatureTemplateForm.form.name.id).locator('input').fill(creatureName);
    await page.waitForTimeout(800); // F16
    await page.getByTestId(ViewCreatureTemplateForm.form.name.id).locator('input').click();
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewCreatureTemplateForm.actions.viewPlanetViewGroup_2RightCreaturesCreateCreatureOperationFormCallButton.id), /.*~get$/);

    //Clear elements
    await navigateToAccess(page, '󰵲 Galaxies');

    await openClearAndApplyFilters(page, apiHelper, 1);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Matches', value: galaxyName, type: 'text' },
    ]);

    await page.getByRole("row", { name : galaxyName}).getByRole('gridcell').first().click();
    await page.getByTestId(ViewGalaxyTable.table.table.toolbarActions.bulkDelete.id).click();
    await page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id) /* F8 */.click();

    await page.getByRole('button', { name: '󱗃 Creatures' }).click();

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Matches', value: creatureName, type: 'text' },
    ])

    await page.getByRole("row", { name : creatureName}).getByRole('gridcell').first().click();
    await page.getByTestId(ViewCreatureTable.table.table.toolbarActions.bulkDelete.id).click();
    await page.getByTestId(PlatformTestIds.bulkOpDialog.execute.id) /* F8 */.click();
  });
});
