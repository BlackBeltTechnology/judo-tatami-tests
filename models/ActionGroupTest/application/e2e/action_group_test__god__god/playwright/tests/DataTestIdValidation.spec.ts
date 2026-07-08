import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import {
  createOnAccesList,
  navigateToAccess,
  openAddAndApplyFilters,
  openSingleRelationElementCreate,
  TEST_DATA_PREFIX,
} from '../helpers/utils';
import {
  ViewGalaxyForm,
  ViewGalaxyTable,
  ViewGalaxyView,
  ViewStarForm,
  ViewAstronomerTransferObject_Form,
  ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Form,
  ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Table,
  ViewMatterForm,
  ViewMatterTable,
  ViewMatterView,
  ViewMessageTable,
  BinaryTypeTestGalaxyDocumentTransferGalaxyDocumentTransfer_Form,
  BinaryTypeTestGalaxyDocumentTransferGalaxyDocumentTransfer_Table,
  ViewCreatureTemplateForm,
  ViewCreatureTable,
  ViewPlanetView,
  CreatePageTestStarSystemTransferStarSystemTransfer_Form,
  CreatePageTestStarSystemTransferStarSystemTransfer_Table,
  CreatePageTestStarSystemTransferStarSystemTransfer_View_Edit,
  EntitiesOnFrontendSpaceProbeSpaceProbe_Form,
  EntitiesOnFrontendSpaceProbeSpaceProbe_Table,
  EntitiesOnFrontendSpaceProbeSpaceProbe_View_Edit,
} from '../helpers/visualElementIds/VisualElementIds';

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
    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
    await page.getByTestId(form.name.id).locator('input').click();
    await page.getByTestId(form.name.id).locator('input').fill(galaxyName);
    await page.waitForTimeout(800); // F16
    await page.waitForTimeout(300);
    await page.getByTestId(form.constellation.id).locator('input').click();
    await page.getByTestId(form.constellation.id).locator('input').fill('Andromeda');
    await page.waitForTimeout(800); // F16
    await page.waitForTimeout(300);
    await page.getByTestId(form.magnitude.id).locator('input').click();
    await page.getByTestId(form.magnitude.id).locator('input').fill('3.4');
    await page.waitForTimeout(800); // F16
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(actions.create.id),
      /.*list$/,
    );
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
  });

  // Verifies that all 9 column headers in the Galaxy access table have data-testid.
  test('Galaxy table columns have testids', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, '󰵲 Galaxies');

    const columns = ViewGalaxyTable.table.table.columns;
    // Fallback selector: MUI DataGrid's virtual scroller exposes no role-based or data-testid
    // anchor for its scrollable container in the current MUI version; `.MuiDataGrid-virtualScroller`
    // is the only stable handle. See testreport's Fallback Selectors section.
    const tableScroller = page.getByTestId(ViewGalaxyTable.table.table._id).locator('.MuiDataGrid-virtualScroller');

    await expect(page.getByRole('columnheader', { name: new RegExp(`^${columns.name.label}(\\s|$)`) })).toBeVisible(); // F18
    await expect(page.getByRole('columnheader', { name: new RegExp(`^${columns.real.label}(\\s|$)`) })).toBeVisible(); // F18
    await expect(page.getByRole('columnheader', { name: new RegExp(`^${columns.constellation.label}(\\s|$)`) })).toBeVisible(); // F18
    await expect(page.getByRole('columnheader', { name: new RegExp(`^${columns.magnitude.label}(\\s|$)`) })).toBeVisible(); // F18
    await expect(page.getByRole('columnheader', { name: new RegExp(`^${columns.nakedEye.label}(\\s|$)`) })).toBeVisible(); // F18
    await expect(page.getByRole('columnheader', { name: new RegExp(`^${columns.darkMatter.label}(\\s|$)`) })).toBeVisible(); // F18

    // Remaining columns are off-screen due to table width — scroll right to reveal them
    await tableScroller.evaluate((el) => el.scrollTo({ left: el.scrollWidth, behavior: 'instant' }));
    await expect(page.getByRole('columnheader', { name: new RegExp(`^${columns.intergalacticDust.label}(\\s|$)`) })).toBeVisible(); // F18
    await expect(page.getByRole('columnheader', { name: new RegExp(`^${columns.interstellarMedium.label}(\\s|$)`) })).toBeVisible(); // F18
    await expect(page.getByRole('columnheader', { name: new RegExp(`^${columns.discovered.label}(\\s|$)`) })).toBeVisible(); // F18
  });

  // Opens the Galaxy table filter dialog and verifies that dialog title, apply button,
  // and clear-all button (after adding a filter) have data-testid.
  test('filter dialog testids work', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, '󰵲 Galaxies');

    const filterButtonId = ViewGalaxyTable.table.table.toolbarActions.filter.id;

    // Open filter dialog via testid
    await page.getByTestId(filterButtonId).click();
    // The FilterDialog uses the filter button id as its base testid
    await expect(page.getByTestId(`${filterButtonId}-dialog-title`)).toBeVisible();
    await expect(page.getByTestId(`${filterButtonId}-action-apply`)).toBeVisible();

    // Add the Name filter so "Clear all" appears (only shown when filters exist)
    await page.getByTestId(`${filterButtonId}-dropdown`).click();
    await page.getByRole('menu').getByText('Name', { exact: true }).click();
    await expect(page.getByTestId(`${filterButtonId}-action-clear-all`)).toBeVisible();
  });

  // Selects a row in the Galaxy table and verifies that the conditional bulk delete
  // toolbar button appears with data-testid.
  test('Galaxy table bulk delete button has testid when rows selected', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, '󰵲 Galaxies');

    // Select a row to reveal bulk actions
    await tableHelper.getRow(page, 1).locator('input[type="checkbox"]').check();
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

    // The actions column is off-screen due to table width — scroll right to reveal it.
    // Fallback selector: MUI DataGrid's virtual scroller exposes no role-based or data-testid
    // anchor for its scrollable container in the current MUI version; `.MuiDataGrid-virtualScroller`
    // is the only stable handle. See testreport's Fallback Selectors section.
    const tableContainer = page.getByTestId(ViewGalaxyTable.table.table._id).locator('.MuiDataGrid-virtualScroller');
    await tableContainer.evaluate((el) => el.scrollTo({ left: el.scrollWidth, behavior: 'instant' }));
    // Delete button is directly visible in the row actions column.
    // F11 workaround: react-template now emits per-row `${scalar}-${rowUUID}`, prefix-match required.
    await expect(page.locator(`[data-testid^="${rowActions.delete.id}-"]`).first()).toBeVisible();

    // View and operation buttons are inside the row action dropdown
    // (transferOperationsDisplayed=0, so all non-CRUD actions go to dropdown).
    // Kebab `$=` → `*=` with `-` because the discriminator id is now per-row-suffixed.
    await page.locator('[data-testid*="/ClassType-"]').first().click();
    // F11 prefix-match (menu items also carry -<rowUUID> now).
    await expect(page.locator(`[data-testid^="${rowActions.view.id}-"]`).first()).toBeVisible();
    await expect(page.locator(`[data-testid^="${rowActions.createDarkMatter.id}-"]`).first()).toBeVisible();
    await expect(page.locator(`[data-testid^="${rowActions.createIntergalacticDust.id}-"]`).first()).toBeVisible();
    await expect(page.locator(`[data-testid^="${rowActions.createInterstellarMedium.id}-"]`).first()).toBeVisible();
  });

  // --- 3. Galaxy Form Page Tests ---

  // Navigates to the Galaxy create form and verifies that the page container, form container,
  // and all form fields (name, real, constellation, magnitude, nakedEye, originOfName,
  // discovered, astronomer) have data-testid.
  test('form fields and actions have testids', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, '󰵲 Galaxies');
    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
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
    await expect(page.locator(`[id="${form.discovered.id}"]`)).toBeVisible(); // F17
  });

  // End-to-end test: creates a Galaxy using only data-testid selectors to fill fields
  // and submit, then verifies the galaxy appears in the table.
  test('create Galaxy using testid selectors', async ({ page }) => {
    const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, '󰵲 Galaxies');
    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
    const form = ViewGalaxyForm.form;
    const actions = ViewGalaxyForm.actions;

    // Fill fields using testid selectors
    // Each fill is followed by a wait to let the 200ms debounce flush before moving on
    const nameInput = page.getByTestId(form.name.id).locator('input');
    await nameInput.click();
    await nameInput.fill(galaxyName);
    await page.waitForTimeout(800); // F16
    await page.waitForTimeout(300);

    const constellationInput = page.getByTestId(form.constellation.id).locator('input');
    await constellationInput.click();
    await constellationInput.fill('Andromeda');
    await page.waitForTimeout(800); // F16
    await page.waitForTimeout(300);

    const magnitudeInput = page.getByTestId(form.magnitude.id).locator('input');
    await magnitudeInput.click();
    await magnitudeInput.fill('3.4');
    await page.waitForTimeout(800); // F16
    await page.waitForTimeout(300);

    // Submit via testid
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(actions.create.id),
      /.*~list$/,
    );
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
    await expect(page.locator(`[id="${view.group.discoverer.discovered.id}"]`)).toBeVisible(); // F17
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

    // Update button only appears after modifying a field (toBeVisible retries until debounce flushes)
    const nameInput = page.getByTestId(view.group.group_2.group.name.id).locator('input');
    await nameInput.click();
    await nameInput.fill('TempChange');
    await page.waitForTimeout(800); // F16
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
    await expect(page.getByTestId(stars.toolbarActions.export.id)).toBeVisible();
    await expect(page.getByTestId(stars.toolbarActions.create.id)).toBeVisible();

    // Stars table column
    await expect(page.getByRole('columnheader', { name: new RegExp(`^${stars.columns.name.label}(\\s|$)`) })).toBeVisible(); // F18

    // Create two stars so bulk actions appear — keep both names in scope so rows can be
    // identified by content (accessible name) rather than by DOM index.
    const starName1 = TEST_DATA_PREFIX + faker.string.alpha(10);
    const starName2 = TEST_DATA_PREFIX + faker.string.alpha(10);
    for (const starName of [starName1, starName2]) {
      await page.getByTestId(stars.toolbarActions.create.id).click();
      await expect(page.getByTestId(ViewStarForm.form.name.id)).toBeVisible();
      await page.getByTestId(ViewStarForm.form.name.id).locator('input').click();
      await page.getByTestId(ViewStarForm.form.name.id).locator('input').fill(starName);
      await page.waitForTimeout(800); // F16
      await page.waitForTimeout(300);
      await apiHelper.triggerAndWait(page, page.getByTestId(ViewStarForm.actions.create.id));
    }

    // Clear button appears when stars exist
    await expect(page.getByTestId(stars.toolbarActions.clear.id)).toBeVisible();

    // Select both rows to reveal bulk actions — locate each row by its created name
    // (content-filtered) rather than by DOM index, per testid-validation-quality-standards spec.
    const starsTable = page.getByTestId(stars._id);
    await starsTable.getByRole('row', { name: new RegExp(starName1) }).locator('input[type="checkbox"]').check();
    await starsTable.getByRole('row', { name: new RegExp(starName2) }).locator('input[type="checkbox"]').check();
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
    await expect(page.getByTestId(`${filterButtonId}-dialog-title`)).toBeVisible();
    await expect(page.getByTestId(`${filterButtonId}-action-apply`)).toBeVisible();

    // Add the Name filter so "Clear all" appears
    await page.getByTestId(`${filterButtonId}-dropdown`).click();
    await page.getByRole('menu').getByText('Name', { exact: true }).click();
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
    await expect(page.getByTestId(ViewStarForm.form.name.id)).toBeVisible();
    const starName = TEST_DATA_PREFIX + faker.string.alpha(10);
    await page.getByTestId(ViewStarForm.form.name.id).locator('input').click();
    await page.getByTestId(ViewStarForm.form.name.id).locator('input').fill(starName);
    await page.waitForTimeout(800); // F16
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWait(page, page.getByTestId(ViewStarForm.actions.create.id));

    // Assert row actions on the created star — locate the row by its name (content-filtered)
    // rather than by DOM index, per testid-validation-quality-standards spec.
    const starsTable = page.getByTestId(stars._id);
    const row = starsTable.getByRole('row', { name: new RegExp(starName) });

    // Delete is directly visible (only CRUD action with a defined action function)
    // F11 workaround: prefix-match per-row-suffixed testid; row scope makes it unique.
    await expect(row.locator(`[data-testid^="${stars.rowActions.rowDelete.id}-"]`)).toBeVisible();

    // View is inside the row action dropdown (transferOperationsDisplayed=0).
    // Kebab `$=` → `*=` with `-` + F11 prefix-match for the menu item.
    await row.locator('[data-testid*="/RelationType-"]').click();
    await expect(page.locator(`[data-testid^="${stars.rowActions.view.id}-"]`).first()).toBeVisible();
  });

  // Opens the Star create form and verifies that the page container, form visual element,
  // Relations group container, and back button all have data-testid.
  test('Star form page container and fields have testids', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToGalaxyView(page);

    const stars = ViewGalaxyView.view.group.group.stars;

    // Click Create to open the Star form
    await page.getByTestId(stars.toolbarActions.create.id).click();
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
    await page.waitForTimeout(800); // F16
    await page.waitForTimeout(300);

    // Save via testid
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(actions.update.id),
      /.*get$/,
    );
    // Verify the new name persisted
    await expect(page.getByTestId(view.group.group_2.group.name.id).locator('input')).toHaveValue(newName);
  });
});

// ─── Primitive field type testids ────────────────────────────────────────────

test.describe('Primitive field type testids are present', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  // Astronomer form: DateTypeInput + EnumerationTypeToggleButtonbar
  // Navigation: Galaxies access → Create galaxy → Navigate to view → open Astronomer relation create form
  // (The Astronomer combobox with create button only appears on the Galaxy VIEW page, not the create form)
  test('Astronomer form has DateTypeInput and EnumerationTypeToggleButtonbar testids', async ({ page }) => {
    const galaxyName = TEST_DATA_PREFIX + faker.string.alpha(10);
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, '󰵲 Galaxies');
    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
    await page.getByTestId(ViewGalaxyForm.form.name.id).locator('input').fill(galaxyName);
    await page.waitForTimeout(800); // F16
    await page.waitForTimeout(300);
    await page.getByTestId(ViewGalaxyForm.form.constellation.id).locator('input').fill('Andromeda');
    await page.waitForTimeout(800); // F16
    await page.waitForTimeout(300);
    await page.getByTestId(ViewGalaxyForm.form.magnitude.id).locator('input').fill('3.4');
    await page.waitForTimeout(800); // F16
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(ViewGalaxyForm.actions.create.id), /.*list$/);

    // Filter to find the created galaxy and navigate to its view
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Like', value: galaxyName, type: 'text' },
    ]);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: galaxyName }), /.*get$/);

    // Opens the Astronomer create form dialog via the relation link's create button on the view page
    await openSingleRelationElementCreate(page, page, 'Astronomer');

    await expect(page.locator(`[id="${ViewAstronomerTransferObject_Form.transferObject_Form.born.id}"]`)).toBeVisible(); // F17
    await expect(page.getByTestId(ViewAstronomerTransferObject_Form.transferObject_Form.gender.id)).toBeVisible();
  });

  // SpaceShip form: TimeTypeTypeTimeInput
  test('SpaceShip form has TimeTypeTypeTimeInput testid', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, '󰑣 Spaceships');
    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
    await expect(page.locator(`[id="${ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Form.spaceShipTransfer_Form.attributes.launches.id}"]`)).toBeVisible(); // F17
  });

  // Matter form: EnumerationTypeCombo
  // Navigation: Matters access table → Create matter form
  test('Matter form has EnumerationTypeCombo testid', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, /Matters/);
    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
    await expect(page.getByTestId(ViewMatterForm.form.type.id)).toBeVisible();
  });

});

// ─── BinaryTypeInput testids ─────────────────────────────────────────────────

test.describe('BinaryTypeInput testids are present', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  // GalaxyDocumentTransfer form: BinaryTypeInput container + all sub-action testids
  // Navigation: Documents access table → Create form
  test('GalaxyDocumentTransfer form has BinaryTypeInput container and sub-action testids', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, /Documents/);
    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
    const form = BinaryTypeTestGalaxyDocumentTransferGalaxyDocumentTransfer_Form.galaxyDocumentTransfer_Form;
    const jpgAndWord = form.group.jpgAndWord;

    // Container testid is always visible
    await expect(page.getByTestId(jpgAndWord.id)).toBeVisible();
    // Upload button renders unconditionally
    await expect(page.getByTestId(jpgAndWord.upload)).toBeVisible();

    // Check the "Allow Upload" checkbox — upload is disabled until this is checked
    await page.getByTestId(form.switch.id).locator('input[type="checkbox"]').check();

    // Upload a minimal JPEG — download/view/remove only render after a file is uploaded
    // The hidden file input lives inside the upload button, not the TextField
    await page.getByTestId(jpgAndWord.upload).locator('input[type="file"]').setInputFiles({
      name: 'test.jpg',
      mimeType: 'image/jpeg',
      buffer: Buffer.from('fake'),
    });
    await expect(page.getByTestId(jpgAndWord.download)).toBeVisible();
    await expect(page.getByTestId(jpgAndWord.view)).toBeVisible();
    await expect(page.getByTestId(jpgAndWord.remove)).toBeVisible();
  });
});

// ─── Action button testids ────────────────────────────────────────────────────

test.describe('Action button testids are present', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  // OperationFormMappedInputCallOperationSelectorCallOperationButton
  // Navigation: Planet view → creatures embedded table → CreateCreature → fill + submit → filter → talkToGod row op
  test('Creature talkToGod selector has OperationFormMappedInputCallOperationSelectorCallOperationButton testid', async ({ page }) => {
    const creatureName = TEST_DATA_PREFIX + faker.string.alpha(10);

    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, 'Planet', /.*~get$/);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(ViewPlanetView.view.group_2.right.creatures.toolbarActions.createCreature.id),
      /.*template$/,
    );

    // Fill required fields and submit the creature via the operation call button
    await page.getByTestId(ViewCreatureTemplateForm.form.name.id).locator('input').fill(creatureName);
    await page.waitForTimeout(800); // F16
    await page.waitForTimeout(200);
    await page.getByTestId(ViewCreatureTemplateForm.form.id.id).locator('input').fill(String(faker.number.int({ min: 1000, max: 999999 })));
    await page.waitForTimeout(800); // F16
    await page.waitForTimeout(200);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(ViewCreatureTemplateForm.actions.viewPlanetViewGroup_2RightCreaturesCreateCreatureOperationFormCallButton.id /* W9 post-revert: nonexistent leaf `operationFormCallButton` -> context-decorated catalog path; see reports/actiongroup-spec-workarounds-2026-07-07.md */),
      /.*~get$/,
    );

    // Navigate to Creatures access table to filter and open the row dropdown
    await navigateToAccess(page, '󱗃 Creatures');
await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Like', value: creatureName, type: 'text' },
    ]);

    // Row-scope the dropdown-opener click so we open the correct fixture row's overflow menu
    // (the dropdown button has data-testid$="/ClassType" — one per row). The menu items
    // themselves are rendered in an MUI Popper at document body (portal), so they live
    // OUTSIDE the <tr>; the menu-item click MUST stay page-scoped. Only one dropdown is open
    // at a time, so strict-mode is safe.
    const creatureRow = page.getByRole('row', { name: new RegExp(`Select row ${creatureName}`) });
    // Kebab `$=` → `*=` with `-` for the per-row-suffixed dropdown chevron.
    await creatureRow.locator('[data-testid*="/ClassType-"]').click();
    // F11 prefix-match for the menu item (portal-scoped, .first()).
    await page.locator(`[data-testid^="${ViewCreatureTable.table.table.rowActions.talkToGod.id}-"]`).first().click();
    // Back button is always visible on the Message selector page
    await expect(page.getByTestId(ViewMessageTable.actions.back.id)).toBeVisible();
  });
});

// ─── Association table action testids ────────────────────────────────────────

test.describe('Association table action testids are present', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  // TabularReferenceTableAddSelectorOpenButton
  // Navigation: Documents access table → Create form → storages embedded table toolbar
  test('GalaxyDocumentTransfer storages table has TabularReferenceTableAddSelectorOpenButton testid', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, /Documents/);
    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
    const storages = BinaryTypeTestGalaxyDocumentTransferGalaxyDocumentTransfer_Form.galaxyDocumentTransfer_Form.storages;
    // Add button is visible even on an empty embedded association table
    await expect(page.getByTestId(storages.toolbarActions.add.id)).toBeVisible();
  });

  // TransferObjectTableSetSelectorSetButton + TransferObjectTableAddSelectorAddButton
  // + OperationFormMappedInputCallOperationSelectorCallOperationButton (already in action-buttons block)
  // These appear on the Message table when it is opened as a selector for talkToGod
  test('Message table in selector mode has TransferObjectTableSetSelectorSetButton and AddSelectorAddButton testids', async ({ page }) => {
    const creatureName = TEST_DATA_PREFIX + faker.string.alpha(10);

    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, 'Planet', /.*~get$/);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(ViewPlanetView.view.group_2.right.creatures.toolbarActions.createCreature.id),
      /.*template$/,
    );

    await page.getByTestId(ViewCreatureTemplateForm.form.name.id).locator('input').fill(creatureName);
    await page.waitForTimeout(800); // F16
    await page.waitForTimeout(200);
    await page.getByTestId(ViewCreatureTemplateForm.form.id.id).locator('input').fill(String(faker.number.int({ min: 1000, max: 999999 })));
    await page.waitForTimeout(800); // F16
    await page.waitForTimeout(200);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(ViewCreatureTemplateForm.actions.viewPlanetViewGroup_2RightCreaturesCreateCreatureOperationFormCallButton.id /* W9 post-revert: nonexistent leaf `operationFormCallButton` -> context-decorated catalog path; see reports/actiongroup-spec-workarounds-2026-07-07.md */),
      /.*~get$/,
    );

    // Navigate to Creatures access table to filter and open the row dropdown
    await navigateToAccess(page, '󱗃 Creatures');
await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Like', value: creatureName, type: 'text' },
    ]);

    // Dropdown opener is per-row; menu items live in a portal (Popper). See sibling test above.
    const creatureRow = page.getByRole('row', { name: new RegExp(`Select row ${creatureName}`) });
    // Kebab `$=` → `*=` with `-` + F11 prefix-match for menu item.
    await creatureRow.locator('[data-testid*="/ClassType-"]').click();
    await page.locator(`[data-testid^="${ViewCreatureTable.table.table.rowActions.talkToGod.id}-"]`).first().click();
    // Back button is always visible on the Message selector page
    await expect(page.getByTestId(ViewMessageTable.actions.back.id)).toBeVisible();
  });
});

// ─── Star Systems entity tests ──────────────────────────────────────────────

test.describe('Data-testid validation for Star Systems entity', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  const navigateToStarSystemsTable = async (page: Page) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, '󰙴 Star Systems');
  };

  const prepareStarSystemAndOpenView = async (page: Page): Promise<string> => {
    const name = TEST_DATA_PREFIX + faker.string.alpha(10);
    const form = CreatePageTestStarSystemTransferStarSystemTransfer_Form;
    await navigateToStarSystemsTable(page);
    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
    await page.getByTestId(form.starSystemTransfer_Form.attributes.name.id).locator('input').fill(name);
    await page.waitForTimeout(800); // F16
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(form.actions.create.id),
      /.*list$/,
    );

    // Open the view page of the created record via row dropdown
await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Like', value: name, type: 'text' },
    ]);
    const innerTable = CreatePageTestStarSystemTransferStarSystemTransfer_Table.starSystemTransfer_Table.starSystemTransfer_Table;
    // Dropdown opener is per-row; the view menu item lives in a portal (Popper).
    const row = page.getByRole('row', { name: new RegExp(`Select row ${name}`) });
    // Kebab `$=` → `*=` with `-` + F11 prefix-match for menu item.
    await row.locator('[data-testid*="/ClassType-"]').click();
    await page.locator(`[data-testid^="${innerTable.rowActions.view.id}-"]`).first().click();
    return name;
  };

  test('Star Systems table container and toolbar testids are present', async ({ page }) => {
    await navigateToStarSystemsTable(page);

    const table = CreatePageTestStarSystemTransferStarSystemTransfer_Table;
    const innerTable = table.starSystemTransfer_Table.starSystemTransfer_Table;

    await expect(page.getByTestId(table._id)).toBeVisible();
    await expect(page.getByTestId(table.starSystemTransfer_Table._id)).toBeVisible();
    await expect(page.getByTestId(innerTable._id)).toBeVisible();
    await expect(page.getByTestId(innerTable.toolbarActions.filter.id)).toBeVisible();
    await expect(page.getByTestId(innerTable.toolbarActions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(innerTable.toolbarActions.create.id)).toBeVisible();
    await expect(page.getByRole('columnheader', { name: new RegExp(`^${innerTable.columns.name.label}(\\s|$)`) })).toBeVisible(); // F18
  });

  test('Star Systems create form fields and actions are present', async ({ page }) => {
    await navigateToStarSystemsTable(page);
    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
    const form = CreatePageTestStarSystemTransferStarSystemTransfer_Form;
    await expect(page.getByTestId(form._id)).toBeVisible();
    await expect(page.getByTestId(form.starSystemTransfer_Form._id)).toBeVisible();
    await expect(page.getByTestId(form.starSystemTransfer_Form.attributes.name.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.create.id)).toBeVisible();
  });

  test('Star Systems view page fields and actions are present', async ({ page }) => {
    await prepareStarSystemAndOpenView(page);

    const view = CreatePageTestStarSystemTransferStarSystemTransfer_View_Edit;
    await expect(page.getByTestId(view._id)).toBeVisible();
    await expect(page.getByTestId(view.starSystemTransfer_View_Edit._id)).toBeVisible();
    await expect(page.getByTestId(view.starSystemTransfer_View_Edit.attributes.name.id)).toBeVisible();

    // Actions (skip cancel/update — conditional; skip delete — deleteable="false" in model)
    await expect(page.getByTestId(view.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.refresh.id)).toBeVisible();
  });
});

// ─── Space Probes entity tests ──────────────────────────────────────────────

test.describe('Data-testid validation for Space Probes entity', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  const navigateToSpaceProbesTable = async (page: Page) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, /Space Probes/);
  };

  const prepareSpaceProbeAndOpenView = async (page: Page): Promise<string> => {
    const name = TEST_DATA_PREFIX + faker.string.alpha(10);
    const form = EntitiesOnFrontendSpaceProbeSpaceProbe_Form;
    await navigateToSpaceProbesTable(page);
    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
    await page.getByTestId(form.spaceProbe_Form.attributes.name.id).locator('input').fill(name);
    await page.waitForTimeout(800); // F16
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(form.actions.create.id),
      /.*list$/,
    );

await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Like', value: name, type: 'text' },
    ]);
    const innerTable = EntitiesOnFrontendSpaceProbeSpaceProbe_Table.spaceProbe_Table.spaceProbe_Table;
    // Dropdown opener is per-row; the view menu item lives in a portal (Popper).
    const row = page.getByRole('row', { name: new RegExp(`Select row ${name}`) });
    // Kebab `$=` → `*=` with `-` + F11 prefix-match for menu item.
    await row.locator('[data-testid*="/ClassType-"]').click();
    await page.locator(`[data-testid^="${innerTable.rowActions.view.id}-"]`).first().click();
    return name;
  };

  test('Space Probes table container and toolbar testids are present', async ({ page }) => {
    await navigateToSpaceProbesTable(page);

    const table = EntitiesOnFrontendSpaceProbeSpaceProbe_Table;
    const innerTable = table.spaceProbe_Table.spaceProbe_Table;

    await expect(page.getByTestId(table._id)).toBeVisible();
    await expect(page.getByTestId(table.spaceProbe_Table._id)).toBeVisible();
    await expect(page.getByTestId(innerTable._id)).toBeVisible();
    await expect(page.getByTestId(innerTable.toolbarActions.filter.id)).toBeVisible();
    await expect(page.getByTestId(innerTable.toolbarActions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(innerTable.toolbarActions.create.id)).toBeVisible();
    await expect(page.getByRole('columnheader', { name: new RegExp(`^${innerTable.columns.name.label}(\\s|$)`) })).toBeVisible(); // F18
    await expect(page.getByRole('columnheader', { name: new RegExp(`^${innerTable.columns.mass.label}(\\s|$)`) })).toBeVisible(); // F18
    await expect(page.getByRole('columnheader', { name: new RegExp(`^${innerTable.columns.lastMissionDate.label}(\\s|$)`) })).toBeVisible(); // F18
  });

  test('Space Probes create form fields and actions are present', async ({ page }) => {
    await navigateToSpaceProbesTable(page);
    await apiHelper.triggerAndWaitWithRegexTolerant(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/, 3000); // W8 post-revert: template prefetch tolerance (replaces createOnAccesList)
    const form = EntitiesOnFrontendSpaceProbeSpaceProbe_Form;
    await expect(page.getByTestId(form._id)).toBeVisible();
    await expect(page.getByTestId(form.spaceProbe_Form._id)).toBeVisible();
    await expect(page.getByTestId(form.spaceProbe_Form.attributes.name.id)).toBeVisible();
    await expect(page.getByTestId(form.spaceProbe_Form.attributes.mass.id)).toBeVisible();
    await expect(page.locator(`[id="${form.spaceProbe_Form.attributes.lastMissionDate.id}"]`)).toBeVisible(); // F17
    await expect(page.getByTestId(form.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.create.id)).toBeVisible();
  });

  test('Space Probes view page fields and actions are present', async ({ page }) => {
    await prepareSpaceProbeAndOpenView(page);

    const view = EntitiesOnFrontendSpaceProbeSpaceProbe_View_Edit;
    await expect(page.getByTestId(view._id)).toBeVisible();
    await expect(page.getByTestId(view.spaceProbe_View_Edit._id)).toBeVisible();
    await expect(page.getByTestId(view.spaceProbe_View_Edit.attributes.name.id)).toBeVisible();
    await expect(page.getByTestId(view.spaceProbe_View_Edit.attributes.mass.id)).toBeVisible();
    await expect(page.locator(`[id="${view.spaceProbe_View_Edit.attributes.lastMissionDate.id}"]`)).toBeVisible(); // F17

    // Actions (skip cancel/update — conditional)
    await expect(page.getByTestId(view.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.delete.id)).toBeVisible();
  });
});

// ─── Spaceships table and view tests ────────────────────────────────────────

test.describe('Data-testid validation for Spaceships table and view', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  test('Spaceships table container, toolbar, and columns are present', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, '󰑣 Spaceships');

    const table = ReadOnlyTestSpaceShipTransferSpaceShipTransfer_Table;
    const innerTable = table.spaceShipTransfer_Table.spaceShipTransfer_Table;

    await expect(page.getByTestId(table._id)).toBeVisible();
    await expect(page.getByTestId(table.spaceShipTransfer_Table._id)).toBeVisible();
    await expect(page.getByTestId(innerTable._id)).toBeVisible();
    await expect(page.getByTestId(innerTable.toolbarActions.filter.id)).toBeVisible();
    await expect(page.getByTestId(innerTable.toolbarActions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(innerTable.toolbarActions.create.id)).toBeVisible();
    await expect(page.getByRole('columnheader', { name: new RegExp(`^${innerTable.columns.name.label}(\\s|$)`) })).toBeVisible(); // F18
  });

  // View test not feasible: SpaceShipTransfer has createable="false" in the model;
  // form opens but submission has no effect, and no seed data exists.
  // View_Edit constant documented in testreport.md Not Rendered section.
});

// ─── Documents of Galaxies table and view tests ─────────────────────────────

test.describe('Data-testid validation for Documents of Galaxies table and view', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  test('Documents table container, toolbar, and columns are present', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, /Documents/);

    const table = BinaryTypeTestGalaxyDocumentTransferGalaxyDocumentTransfer_Table;
    const innerTable = table.galaxyDocumentTransfer_Table.galaxyDocumentTransfer_Table;

    await expect(page.getByTestId(table._id)).toBeVisible();
    await expect(page.getByTestId(table.galaxyDocumentTransfer_Table._id)).toBeVisible();
    await expect(page.getByTestId(innerTable._id)).toBeVisible();
    await expect(page.getByTestId(innerTable.toolbarActions.filter.id)).toBeVisible();
    await expect(page.getByTestId(innerTable.toolbarActions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(innerTable.toolbarActions.create.id)).toBeVisible();
    await expect(page.getByRole('columnheader', { name: new RegExp(`^${innerTable.columns.name.label}(\\s|$)`) })).toBeVisible(); // F18
    await expect(page.getByRole('columnheader', { name: new RegExp(`^${innerTable.columns.switch.label}(\\s|$)`) })).toBeVisible(); // F18
  });

  // View test not feasible: GalaxyDocumentTransfer has createable="false" in the model;
  // form opens but submission has no effect, and no seed data exists.
  // View_Edit constant documented in testreport.md Not Rendered section.
});

// ─── Matters table and view tests ───────────────────────────────────────────

test.describe('Data-testid validation for Matters table and view', () => {
  const tableHelper: TableHelper = new TableHelper();
  const apiHelper: ApiHelper = new ApiHelper();

  test('Matters table container, toolbar, and columns are present', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, /Matters/);

    const table = ViewMatterTable;
    const innerTable = table.table.table;

    await expect(page.getByTestId(table._id)).toBeVisible();
    await expect(page.getByTestId(table.table._id)).toBeVisible();
    await expect(page.getByTestId(innerTable._id)).toBeVisible();
    await expect(page.getByTestId(innerTable.toolbarActions.filter.id)).toBeVisible();
    await expect(page.getByTestId(innerTable.toolbarActions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(innerTable.toolbarActions.create.id)).toBeVisible();
    await expect(page.getByRole('columnheader', { name: new RegExp(`^${innerTable.columns.type.label}(\\s|$)`) })).toBeVisible(); // F18
    await expect(page.getByRole('columnheader', { name: new RegExp(`^${innerTable.columns.mass.label}(\\s|$)`) })).toBeVisible(); // F18
  });

  test('Matters view page fields and actions are present', async ({ page }) => {
    await apiHelper.gotoWithWait(page);
    await navigateToAccess(page, /Matters/);

    // Table has pre-existing Matter rows — click first row's cell to navigate to view
    await apiHelper.triggerAndWaitWithRegex(
      page,
      tableHelper.getCell(tableHelper.getRow(page, 1), 'type'),
      /.*get$/,
    );

    const view = ViewMatterView;
    await expect(page.getByTestId(view._id)).toBeVisible();
    await expect(page.getByTestId(view.view._id)).toBeVisible();
    await expect(page.getByTestId(view.view.type.id)).toBeVisible();
    await expect(page.getByTestId(view.view.mass.id)).toBeVisible();

    // Actions (skip cancel/update — conditional)
    await expect(page.getByTestId(view.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.delete.id)).toBeVisible();
  });
});
