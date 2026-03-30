import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import {
  createOnAccesList,
  navigateToAccess,
  openAddAndApplyFilters,
  TEST_DATA_PREFIX,
} from '../helpers/utils';
import { ViewGalaxyForm } from '../helpers/visualElementIds/VisualElementIds';
import { ViewGalaxyTable } from '../helpers/visualElementIds/VisualElementIds';
import { ViewGalaxyView } from '../helpers/visualElementIds/VisualElementIds';

test.describe('Data-testid validation for Galaxy entity', () => {
  const tableHelper: TableHelper = new TableHelper();
  const apiHelper: ApiHelper = new ApiHelper();

  /**
   * Creates a Galaxy with a unique name and navigates back to the table.
   * Returns the galaxy name for subsequent assertions.
   */
  const prepareGalaxy = async (page: Page): Promise<string> => {
    const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
    const form = ViewGalaxyForm.form;
    const actions = ViewGalaxyForm.actions;
    await navigateToAccess(page, '󰵲 Galaxies');
    await createOnAccesList(page);
    await page.getByTestId(form.name.id).locator('input').click();
    await page.getByTestId(form.name.id).locator('input').fill(galaxyName);
    await page.waitForTimeout(300);
    await page.getByTestId(form.constellation.id).locator('input').click();
    await page.getByTestId(form.constellation.id).locator('input').fill('Andromeda');
    await page.waitForTimeout(300);
    await page.getByTestId(form.magnitude.id).locator('input').click();
    await page.getByTestId(form.magnitude.id).locator('input').fill('3.4');
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(actions.create.id),
      /.*list$/,
    );
    await page.waitForTimeout(200);
    return galaxyName;
  };

  // --- 2. Galaxy Table Page Tests ---

  test('table container and toolbar testids are present', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, '󰵲 Galaxies');

    // Page container
    await expect(page.getByTestId(ViewGalaxyTable._id)).toBeVisible();
    await expect(page.getByTestId(ViewGalaxyTable.table._id)).toBeVisible();
    await expect(page.getByTestId(ViewGalaxyTable.table.table._id)).toBeVisible();

    // Toolbar actions
    const toolbar = ViewGalaxyTable.table.table.toolbarActions;
    await expect(page.getByTestId(toolbar.filter.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.refresh.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.create.id)).toBeVisible();
  });

  test('filter dialog testids work', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, '󰵲 Galaxies');

    const filterButtonId = ViewGalaxyTable.table.table.toolbarActions.filter.id;

    // Open filter dialog via testid
    await page.getByTestId(filterButtonId).click();
    await page.waitForTimeout(500);

    // The FilterDialog uses the filter button id as its base testid
    await expect(page.getByTestId(`${filterButtonId}-dialog-title`)).toBeVisible();
    await expect(page.getByTestId(`${filterButtonId}-action-apply`)).toBeVisible();

    // Add the Name filter so "Clear all" appears (only shown when filters exist)
    await page.getByTestId(`${filterButtonId}-dropdown`).click();
    await page.waitForTimeout(200);
    await page.getByRole('menu').getByText('Name', { exact: true }).click();
    await page.waitForTimeout(200);

    await expect(page.getByTestId(`${filterButtonId}-action-clear-all`)).toBeVisible();
  });

  // --- 3. Galaxy Form Page Tests ---

  test('form fields and actions have testids', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, '󰵲 Galaxies');
    await createOnAccesList(page);

    // Form container
    await expect(page.getByTestId(ViewGalaxyForm._id)).toBeVisible();

    // Form fields
    const form = ViewGalaxyForm.form;
    await expect(page.getByTestId(form.name.id)).toBeVisible();
    await expect(page.getByTestId(form.real.id)).toBeVisible();
    await expect(page.getByTestId(form.constellation.id)).toBeVisible();
    await expect(page.getByTestId(form.magnitude.id)).toBeVisible();
    await expect(page.getByTestId(form.nakedEye.id)).toBeVisible();
    await expect(page.getByTestId(form.originOfName.id)).toBeVisible();
    await expect(page.locator(`[id="${form.discovered.id}"]`)).toBeAttached();
    await expect(page.getByTestId(form.astronomer.id)).toBeVisible();

    // Actions
    const actions = ViewGalaxyForm.actions;
    await expect(page.getByTestId(actions.back.id)).toBeVisible();
    await expect(page.getByTestId(actions.create.id)).toBeVisible();
  });

  test('create Galaxy using testid selectors', async ({ page }) => {
    const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, '󰵲 Galaxies');
    await createOnAccesList(page);

    const form = ViewGalaxyForm.form;
    const actions = ViewGalaxyForm.actions;

    // Fill fields using testid selectors
    // Each fill is followed by a wait to let the 200ms debounce flush before moving on
    const nameInput = page.getByTestId(form.name.id).locator('input');
    await nameInput.click();
    await nameInput.fill(galaxyName);
    await page.waitForTimeout(300);

    const constellationInput = page.getByTestId(form.constellation.id).locator('input');
    await constellationInput.click();
    await constellationInput.fill('Andromeda');
    await page.waitForTimeout(300);

    const magnitudeInput = page.getByTestId(form.magnitude.id).locator('input');
    await magnitudeInput.click();
    await magnitudeInput.fill('3.4');
    await page.waitForTimeout(300);

    // Submit via testid
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(actions.create.id),
      /.*~list$/,
    );
    await page.waitForTimeout(200);

    // Verify galaxy appears in table
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
    ]);
    await expect(tableHelper.getCell(tableHelper.getRow(page, 1), 'name')).toContainText(galaxyName);
  });

  // --- 4. Galaxy View Page Tests ---

  /** Helper: creates a galaxy and navigates to its view page */
  const navigateToGalaxyView = async (page: Page): Promise<string> => {
    const galaxyName = await prepareGalaxy(page);

    // Filter to find the galaxy
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
    ]);

    // Click on the row to navigate to view
    await apiHelper.triggerAndWaitWithRegex(
      page,
      tableHelper.getCell(tableHelper.getRow(page, 1), 'name'),
      /.*get$/,
    );

    return galaxyName;
  };

  test('view page containers and groups have testids', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToGalaxyView(page);

    const view = ViewGalaxyView.view;

    await expect(page.getByTestId(ViewGalaxyView._id)).toBeVisible();
    await expect(page.getByTestId(view._id)).toBeVisible();

    // Top-level group
    await expect(page.getByTestId(view.group._id)).toBeVisible();

    // Nested groups
    await expect(page.getByTestId(view.group.group._id)).toBeVisible();       // Stars
    await expect(page.getByTestId(view.group.group_2._id)).toBeVisible();     // About
    await expect(page.getByTestId(view.group.discoverer._id)).toBeVisible();  // Discoverer
    await expect(page.getByTestId(view.group.group_3._id)).toBeVisible();     // Matter
  });

  test('view page form fields have testids', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToGalaxyView(page);

    const view = ViewGalaxyView.view;

    // About group fields
    await expect(page.getByTestId(view.group.group_2.group.name.id)).toBeVisible();
    await expect(page.getByTestId(view.group.group_2.group.real.id)).toBeVisible();
    await expect(page.getByTestId(view.group.group_2.constellation.id)).toBeVisible();
    await expect(page.getByTestId(view.group.group_2.magnitude.id)).toBeVisible();
    await expect(page.getByTestId(view.group.group_2.nakedEye.id)).toBeVisible();
    await expect(page.getByTestId(view.group.group_2.originOfName.id)).toBeVisible();

    // Discoverer group fields
    // discovered: DateTimePicker renders id attribute instead of data-testid
    await expect(page.locator(`[id="${view.group.discoverer.discovered.id}"]`)).toBeAttached();
    await expect(page.getByTestId(view.group.discoverer.astronomer.id)).toBeVisible();
  });

  test('view page actions have testids', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToGalaxyView(page);

    const actions = ViewGalaxyView.actions;
    const view = ViewGalaxyView.view;
    await expect(page.getByTestId(actions.back.id)).toBeVisible();
    await expect(page.getByTestId(actions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(actions.delete.id)).toBeVisible();

    // Update button only appears after modifying a field
    const nameInput = page.getByTestId(view.group.group_2.group.name.id).locator('input');
    await nameInput.click();
    await nameInput.fill('TempChange');
    await page.waitForTimeout(300);
    await expect(page.getByTestId(actions.update.id)).toBeVisible();
  });

  test('embedded Stars table has testids', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToGalaxyView(page);

    const stars = ViewGalaxyView.view.group.group.stars;

    await expect(page.getByTestId(stars._id)).toBeVisible();

    // Stars toolbar actions
    await expect(page.getByTestId(stars.toolbarActions.filter.id)).toBeVisible();
    await expect(page.getByTestId(stars.toolbarActions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(stars.toolbarActions.create.id)).toBeVisible();
    await expect(page.getByTestId(stars.toolbarActions.bulkDelete.id)).toBeVisible();
  });

  test('Matter group and action group have testids', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToGalaxyView(page);

    const matter = ViewGalaxyView.view.group.group_3;

    // Matter group fields
    await expect(page.getByTestId(matter.matter.id)).toBeVisible();
    await expect(page.getByTestId(matter.darkMatter.id)).toBeVisible();
    await expect(page.getByTestId(matter.intergalacticDust.id)).toBeVisible();
    await expect(page.getByTestId(matter.interstellarMedium.id)).toBeVisible();

    await expect(page.getByTestId(matter.actionGroup._id)).toBeVisible();

    // Action group operations
    await expect(page.getByTestId(matter.actionGroup.createDarkMatter.id)).toBeVisible();
    await expect(page.getByTestId(matter.actionGroup.createIntergalacticDust.id)).toBeVisible();
    await expect(page.getByTestId(matter.actionGroup.createInterstellarMedium.id)).toBeVisible();
  });

  test('edit Galaxy using testid selectors', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    const galaxyName = await navigateToGalaxyView(page);

    const view = ViewGalaxyView.view;
    const actions = ViewGalaxyView.actions;

    // Change name using testid selector
    const newName = TEST_DATA_PREFIX + faker.string.alpha(10);
    const nameInput = page.getByTestId(view.group.group_2.group.name.id).locator('input');
    await nameInput.click();
    await nameInput.clear();
    await nameInput.fill(newName);
    await page.waitForTimeout(300);

    // Save via testid
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(actions.update.id),
      /.*get$/,
    );
    await page.waitForTimeout(200);

    // Verify the new name persisted
    await expect(page.getByTestId(view.group.group_2.group.name.id).locator('input')).toHaveValue(newName);
  });
});
