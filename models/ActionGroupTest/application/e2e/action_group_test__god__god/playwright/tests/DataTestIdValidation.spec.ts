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
import { ViewStarForm } from '../helpers/visualElementIds/VisualElementIds';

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

  // Verifies that the Galaxy access table page container, visual element wrapper,
  // table element, and toolbar buttons (filter, refresh, create, export) all have data-testid.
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
    await expect(page.getByTestId(toolbar.export.id)).toBeVisible();
  });

  // Verifies that all 9 column headers in the Galaxy access table have data-testid.
  test('Galaxy table columns have testids', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, '󰵲 Galaxies');

    const columns = ViewGalaxyTable.table.table.columns;
    const tableScroller = page.getByTestId(ViewGalaxyTable.table.table._id).locator('.MuiDataGrid-virtualScroller');

    await expect(page.getByTestId(columns.name.id)).toBeVisible();
    await expect(page.getByTestId(columns.real.id)).toBeVisible();
    await expect(page.getByTestId(columns.constellation.id)).toBeVisible();
    await expect(page.getByTestId(columns.magnitude.id)).toBeVisible();
    await expect(page.getByTestId(columns.nakedEye.id)).toBeVisible();
    await expect(page.getByTestId(columns.darkMatter.id)).toBeVisible();

    // Remaining columns are off-screen due to table width — scroll right to reveal them
    await tableScroller.evaluate((el) => el.scrollTo({ left: el.scrollWidth, behavior: 'instant' }));
    await page.waitForTimeout(300);

    await expect(page.getByTestId(columns.intergalacticDust.id)).toBeVisible();
    await expect(page.getByTestId(columns.interstellarMedium.id)).toBeVisible();
    await expect(page.getByTestId(columns.discovered.id)).toBeVisible();
  });

  // Opens the Galaxy table filter dialog and verifies that dialog title, apply button,
  // and clear-all button (after adding a filter) have data-testid.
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

  // Selects a row in the Galaxy table and verifies that the conditional bulk delete
  // toolbar button appears with data-testid.
  test('Galaxy table bulk delete button has testid when rows selected', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, '󰵲 Galaxies');

    // Select a row to reveal bulk actions
    await tableHelper.getRow(page, 1).locator('input[type="checkbox"]').check();
    await page.waitForTimeout(300);

    const toolbar = ViewGalaxyTable.table.table.toolbarActions;
    await expect(page.getByTestId(toolbar.bulkDelete.id)).toBeVisible();
  });

  // Creates a Galaxy, filters to find it, and verifies that row-level action buttons
  // (view, delete, createDarkMatter, createIntergalacticDust, createInterstellarMedium) have data-testid.
  test('Galaxy table row actions have testids', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    const galaxyName = await prepareGalaxy(page);

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
    ]);

    const rowActions = ViewGalaxyTable.table.table.rowActions;

    // The actions column is off-screen due to table width — scroll right to reveal it
    const tableContainer = page.getByTestId(ViewGalaxyTable.table.table._id).locator('.MuiDataGrid-virtualScroller');
    await tableContainer.evaluate((el) => el.scrollTo({ left: el.scrollWidth, behavior: 'instant' }));
    await page.waitForTimeout(300);

    // Delete button is directly visible in the row actions column
    await expect(page.getByTestId(rowActions.delete.id)).toBeVisible();

    // View and operation buttons are inside the row action dropdown
    // (transferOperationsDisplayed=0, so all non-CRUD actions go to dropdown)
    await page.getByTestId('God/(esm/_YTkpoE7rEeycO-gUAWxcVg)/ClassType').click();
    await page.waitForTimeout(300);

    await expect(page.getByTestId(rowActions.view.id)).toBeVisible();
    await expect(page.getByTestId(rowActions.createDarkMatter.id)).toBeVisible();
    await expect(page.getByTestId(rowActions.createIntergalacticDust.id)).toBeVisible();
    await expect(page.getByTestId(rowActions.createInterstellarMedium.id)).toBeVisible();
  });

  // --- 3. Galaxy Form Page Tests ---

  // Navigates to the Galaxy create form and verifies that the page container, form container,
  // and all form fields (name, real, constellation, magnitude, nakedEye, originOfName,
  // discovered, astronomer) have data-testid.
  test('form fields and actions have testids', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, '󰵲 Galaxies');
    await createOnAccesList(page);

    // Form container
    await expect(page.getByTestId(ViewGalaxyForm._id)).toBeVisible();
    await expect(page.getByTestId(ViewGalaxyForm.form._id)).toBeVisible();

    // Back button
    await expect(page.getByTestId(ViewGalaxyForm.actions.back.id)).toBeVisible();

    // Form fields
    const form = ViewGalaxyForm.form;
    await expect(page.getByTestId(form.name.id)).toBeVisible();
    await expect(page.getByTestId(form.real.id)).toBeVisible();
    await expect(page.getByTestId(form.constellation.id)).toBeVisible();
    await expect(page.getByTestId(form.magnitude.id)).toBeVisible();
    await expect(page.getByTestId(form.nakedEye.id)).toBeVisible();
    await expect(page.getByTestId(form.originOfName.id)).toBeVisible();
    await expect(page.getByTestId(form.astronomer.id)).toBeVisible();
    await expect(page.getByTestId(form.discovered.id)).toBeVisible();
  });

  // End-to-end test: creates a Galaxy using only data-testid selectors to fill fields
  // and submit, then verifies the galaxy appears in the table.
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

  // Navigates to a Galaxy view page and verifies that the page container, view container,
  // top-level group, and nested groups (Stars, About, Discoverer, Matter) have data-testid.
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

  // Verifies that all form fields on the Galaxy view page have data-testid: About group
  // (name, real, constellation, magnitude, nakedEye, originOfName) and Discoverer group
  // (discovered, astronomer).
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
    await expect(page.getByTestId(view.group.discoverer.discovered.id)).toBeVisible();
    await expect(page.getByTestId(view.group.discoverer.astronomer.id)).toBeVisible();
  });

  // Verifies that page-level action buttons (back, refresh, delete) have data-testid,
  // and that conditional actions (update, cancel) appear with data-testid after modifying a field.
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
    await expect(page.getByTestId(actions.cancel.id)).toBeVisible();
  });

  // Verifies the embedded Stars table: table container, column header, toolbar buttons
  // (filter, export, create), conditional clear button (after creating stars), and
  // conditional bulk delete button (after selecting rows) all have data-testid.
  test('embedded Stars table has testids', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToGalaxyView(page);

    const stars = ViewGalaxyView.view.group.group.stars;

    await expect(page.getByTestId(stars._id)).toBeVisible();

    // Stars toolbar actions
    await expect(page.getByTestId(stars.toolbarActions.filter.id)).toBeVisible();
    await expect(page.getByTestId(stars.toolbarActions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(stars.toolbarActions.export.id)).toBeVisible();
    await expect(page.getByTestId(stars.toolbarActions.create.id)).toBeVisible();

    // Stars table column
    await expect(page.getByTestId(stars.columns.name.id)).toBeVisible();

    // Create two stars so bulk actions appear
    for (let i = 0; i < 2; i++) {
      await page.getByTestId(stars.toolbarActions.create.id).click();
      await page.waitForTimeout(500);
      const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
      await page.getByTestId(ViewStarForm.form.name.id).locator('input').click();
      await page.getByTestId(ViewStarForm.form.name.id).locator('input').fill(starName);
      await page.waitForTimeout(300);
      await apiHelper.triggerAndWait(page, page.getByTestId(ViewStarForm.actions.create.id));
      await page.waitForTimeout(200);
    }

    // Clear button appears when stars exist
    await expect(page.getByTestId(stars.toolbarActions.clear.id)).toBeVisible();

    // Select both rows to reveal bulk actions
    const starsTable = page.getByTestId(stars._id);
    await starsTable.getByRole('row').nth(1).locator('input[type="checkbox"]').check();
    await starsTable.getByRole('row').nth(2).locator('input[type="checkbox"]').check();
    await page.waitForTimeout(300);

    await expect(page.getByTestId(stars.toolbarActions.bulkDelete.id)).toBeVisible();
  });

  // Opens the Stars embedded table filter dialog and verifies that dialog title,
  // apply button, and clear-all button (after adding a filter) have data-testid.
  test('Stars filter dialog testids work', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToGalaxyView(page);

    const stars = ViewGalaxyView.view.group.group.stars;
    const filterButtonId = stars.toolbarActions.filter.id;

    // Open Stars filter dialog
    await page.getByTestId(filterButtonId).click();
    await page.waitForTimeout(500);

    await expect(page.getByTestId(`${filterButtonId}-dialog-title`)).toBeVisible();
    await expect(page.getByTestId(`${filterButtonId}-action-apply`)).toBeVisible();

    // Add the Name filter so "Clear all" appears
    await page.getByTestId(`${filterButtonId}-dropdown`).click();
    await page.waitForTimeout(200);
    await page.getByRole('menu').getByText('Name', { exact: true }).click();
    await page.waitForTimeout(200);

    await expect(page.getByTestId(`${filterButtonId}-action-clear-all`)).toBeVisible();
  });

  // Creates a Star in the embedded table, then verifies that row-level action buttons
  // (view, remove, rowDelete) have data-testid on the star row.
  test('Stars table row actions have testids', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToGalaxyView(page);

    const stars = ViewGalaxyView.view.group.group.stars;

    // Create a star so row actions appear
    await page.getByTestId(stars.toolbarActions.create.id).click();
    await page.waitForTimeout(500);
    const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
    await page.getByTestId(ViewStarForm.form.name.id).locator('input').click();
    await page.getByTestId(ViewStarForm.form.name.id).locator('input').fill(starName);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWait(page, page.getByTestId(ViewStarForm.actions.create.id));
    await page.waitForTimeout(200);

    // Assert row actions on the first star row
    const starsTable = page.getByTestId(stars._id);
    const row = starsTable.getByRole('row').nth(1);

    // Delete is directly visible (only CRUD action with a defined action function)
    await expect(row.getByTestId(stars.rowActions.rowDelete.id)).toBeVisible();

    // View is inside the row action dropdown (transferOperationsDisplayed=0)
    await row.locator('[data-testid$="/RelationType"]').click();
    await page.waitForTimeout(300);
    await expect(page.getByTestId(stars.rowActions.view.id)).toBeVisible();
  });

  // Opens the Star create form and verifies that the page container, form visual element,
  // Relations group container, and back button all have data-testid.
  test('Star form page container and fields have testids', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToGalaxyView(page);

    const stars = ViewGalaxyView.view.group.group.stars;

    // Click Create to open the Star form
    await page.getByTestId(stars.toolbarActions.create.id).click();
    await page.waitForTimeout(500);

    // Star form page containers
    await expect(page.getByTestId(ViewStarForm._id)).toBeVisible();
    await expect(page.getByTestId(ViewStarForm.form._id)).toBeVisible();
    await expect(page.getByTestId(ViewStarForm.form.group._id)).toBeVisible();

    // Back button
    await expect(page.getByTestId(ViewStarForm.actions.back.id)).toBeVisible();
  });

  // Verifies that Matter group fields (matter, darkMatter, intergalacticDust, interstellarMedium),
  // the action group container, and its operation buttons (createDarkMatter,
  // createIntergalacticDust, createInterstellarMedium) all have data-testid.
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

    // Action group operations are inside the DropdownButton menu — click to open
    await page.getByTestId(matter.actionGroup._id).click();
    await page.waitForTimeout(300);
    await expect(page.getByTestId(matter.actionGroup.createDarkMatter.id)).toBeVisible();
    await expect(page.getByTestId(matter.actionGroup.createIntergalacticDust.id)).toBeVisible();
    await expect(page.getByTestId(matter.actionGroup.createInterstellarMedium.id)).toBeVisible();
  });

  // End-to-end test: edits a Galaxy name using only data-testid selectors, saves via
  // the update button, and verifies the new name persisted.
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
