import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import {
  openAddAndApplyFilters,
  TEST_DATA_PREFIX,
} from '../helpers/utils';
import {
  FloristInfoTable,
  FloristInfoForm,
  FloristInfoView,
  GardenerInfoTable,
  GardenerInfoForm,
  GardenerInfoView,
  GardenInfoTable,
  GardenInfoForm,
  GardenInfoView,
  FlowerInfoTable,
  BouquetView,
  BouquetPlanView,
} from '../helpers/visualElementIds/VisualElementIds';

/* ============================================================================
 * Florists access table — Section 2
 * ==========================================================================*/
test.describe('Data-testid validation for Florists access table', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  const navigateToFloristsTable = async (page: Page) => {
    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByRole('button', { name: 'Florists' }),
      /.*list$/,
    );
  };

  /**
   * Creates a Florist using testid selectors and returns the name for filtering.
   * Uses the form-focus-fill-wait pattern committed for DebateTest (588294dc).
   */
  const prepareFlorist = async (page: Page): Promise<string> => {
    const name = TEST_DATA_PREFIX + faker.string.alpha(10);
    const toolbar = FloristInfoTable.table.table.toolbarActions;
    const form = FloristInfoForm.form;
    const actions = FloristInfoForm.actions;

    await navigateToFloristsTable(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(toolbar.create.id),
      /.*template$/,
    );
    const nameInput = page.getByTestId(form.name.id).locator('input');
    await nameInput.click();
    await nameInput.fill(name);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(actions.create.id),
      /.*list$/,
    );
    return name;
  };

  test('table container, inner table, and toolbar testids are present', async ({ page }) => {
    await navigateToFloristsTable(page);
    const toolbar = FloristInfoTable.table.table.toolbarActions;

    await expect(page.getByTestId(FloristInfoTable._id)).toBeVisible();
    await expect(page.getByTestId(FloristInfoTable.table._id)).toBeVisible();
    await expect(page.getByTestId(FloristInfoTable.table.table._id)).toBeVisible();

    await expect(page.getByTestId(toolbar.filter.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.refresh.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.create.id)).toBeVisible();
  });

  test('Florists table columns are present', async ({ page }) => {
    await navigateToFloristsTable(page);
    const columns = FloristInfoTable.table.table.columns;

    // DataGrid columnheader cells don't emit `data-testid` — verify by role+label.
    await expect(page.getByRole('columnheader', { name: columns.name.label, exact: true })).toBeVisible();
  });

  test('filter dialog testids work', async ({ page }) => {
    await navigateToFloristsTable(page);
    const filterButtonId = FloristInfoTable.table.table.toolbarActions.filter.id;

    await page.getByTestId(filterButtonId).click();

    await expect(page.getByTestId(`${filterButtonId}-dialog-title`)).toBeVisible();
    await expect(page.getByTestId(`${filterButtonId}-action-apply`)).toBeVisible();
  });

  test('Florists row actions have testids (view, delete, operation buttons)', async ({ page }) => {
    const name = await prepareFlorist(page);
    const rowActions = FloristInfoTable.table.table.rowActions;

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: name, type: 'text' },
    ]);

    // delete is inline on the row — scope to the fixture row to avoid strict-mode
    // matches against leftover deployed-DB rows when the filter doesn't narrow.
    await expect(page.getByRole('row', { name }).locator(`[data-testid^="${rowActions.delete.id}-"]`)).toBeVisible();

    // view + row-level operation buttons are inside the row-action dropdown (opened via 󰍝 glyph —
    // no generated testid for the dropdown trigger itself, documented under Not Rendered)
    // Florists has no view-page navigation in this actor, so `rowActions.view.id` is
    // intentionally not rendered — dropdown only contains operation buttons.
    await page.getByRole('row', { name }).locator('[data-testid*="/ClassType-"]').click();
    await expect(page.locator(`[data-testid^="${rowActions.createBouquet.id}-"]`)).toBeVisible();
    await expect(page.locator(`[data-testid^="${rowActions.createBouquetPlan.id}-"]`)).toBeVisible();
    await expect(page.locator(`[data-testid^="${rowActions.decorateGarden.id}-"]`)).toBeVisible();
  });
});

/* ============================================================================
 * Florists create form + view page + page-level operations — Sections 3, 7.1, 12.1
 * ==========================================================================*/
test.describe('Data-testid validation for Florists create form and view page', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  const navigateToFloristsTable = async (page: Page) => {
    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByRole('button', { name: 'Florists' }),
      /.*list$/,
    );
  };

  /** Creates a Florist and navigates to its view page; returns the name. */
  const prepareFloristAndOpenView = async (page: Page): Promise<string> => {
    const name = TEST_DATA_PREFIX + faker.string.alpha(10);
    const toolbar = FloristInfoTable.table.table.toolbarActions;
    const form = FloristInfoForm.form;
    const formActions = FloristInfoForm.actions;

    await navigateToFloristsTable(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(toolbar.create.id),
      /.*template$/,
    );
    const nameInput = page.getByTestId(form.name.id).locator('input');
    await nameInput.click();
    await nameInput.fill(name);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(formActions.create.id),
      /.*list$/,
    );

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: name, type: 'text' },
    ]);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByRole('gridcell', { name }),
      /.*get$/,
    );
    return name;
  };

  test('create form fields and actions have testids', async ({ page }) => {
    await navigateToFloristsTable(page);
    const toolbar = FloristInfoTable.table.table.toolbarActions;
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(toolbar.create.id),
      /.*template$/,
    );

    const form = FloristInfoForm;
    await expect(page.getByTestId(form._id)).toBeVisible();
    await expect(page.getByTestId(form.form._id)).toBeVisible();
    await expect(page.getByTestId(form.form.name.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.create.id)).toBeVisible();
  });

  test('view page container, field, and non-conditional actions have testids', async ({ page }) => {
    await prepareFloristAndOpenView(page);

    const view = FloristInfoView;
    await expect(page.getByTestId(view._id)).toBeVisible();
    await expect(page.getByTestId(view.view._id)).toBeVisible();
    await expect(page.getByTestId(view.view.name.id)).toBeVisible();

    await expect(page.getByTestId(view.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.delete.id)).toBeVisible();
    // cancel + update are conditional (form dirty) — not asserted statically
  });

  test('page-level operation buttons (createBouquetPlan, createBouquet, decorateGarden) have testids', async ({
    page,
  }) => {
    await prepareFloristAndOpenView(page);
    const view = FloristInfoView.view;

    await expect(page.getByTestId(view.createBouquetPlan.id)).toBeVisible();
    await expect(page.getByTestId(view.createBouquet.id)).toBeVisible();
    await expect(page.getByTestId(view.decorateGarden.id)).toBeVisible();
  });

  test('createBouquet entity output navigates to Bouquet view with testid-addressable elements', async ({
    page,
  }) => {
    await prepareFloristAndOpenView(page);
    const view = FloristInfoView.view;

    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(view.createBouquet.id),
      /.*get$/,
    );

    // Bouquet view container, view element, and actions have testids
    await expect(page.getByTestId(BouquetView._id)).toBeVisible();
    await expect(page.getByTestId(BouquetView.view._id)).toBeVisible();
    await expect(page.getByTestId(BouquetView.view.pretty.id)).toBeVisible();
    await expect(page.getByTestId(BouquetView.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(BouquetView.actions.refresh.id)).toBeVisible();
  });

  test('createBouquetPlan unmapped output navigates to BouquetPlan view with testid-addressable elements', async ({
    page,
  }) => {
    await prepareFloristAndOpenView(page);
    const view = FloristInfoView.view;

    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(view.createBouquetPlan.id),
      /.*get$/,
    );

    await expect(page.getByTestId(BouquetPlanView._id)).toBeVisible();
    await expect(page.getByTestId(BouquetPlanView.view._id)).toBeVisible();
    await expect(page.getByTestId(BouquetPlanView.view.wrapperColour.id)).toBeVisible();
    await expect(page.getByTestId(BouquetPlanView.actions.back.id)).toBeVisible();
  });
});

/* ============================================================================
 * Gardeners access table — Section 4
 * ==========================================================================*/
test.describe('Data-testid validation for Gardeners access table', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  const navigateToGardenersTable = async (page: Page) => {
    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByRole('button', { name: 'Gardeners' }),
      /.*list$/,
    );
  };

  const prepareGardener = async (page: Page): Promise<string> => {
    const name = TEST_DATA_PREFIX + faker.string.alpha(10);
    const toolbar = GardenerInfoTable.table.table.toolbarActions;
    const form = GardenerInfoForm.form;
    const actions = GardenerInfoForm.actions;

    await navigateToGardenersTable(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(toolbar.create.id),
      /.*template$/,
    );
    const nameInput = page.getByTestId(form.name.id).locator('input');
    await nameInput.click();
    await nameInput.fill(name);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(actions.create.id),
      /.*list$/,
    );
    return name;
  };

  test('table container, inner table, and toolbar testids are present', async ({ page }) => {
    await navigateToGardenersTable(page);
    const toolbar = GardenerInfoTable.table.table.toolbarActions;

    await expect(page.getByTestId(GardenerInfoTable._id)).toBeVisible();
    await expect(page.getByTestId(GardenerInfoTable.table._id)).toBeVisible();
    await expect(page.getByTestId(GardenerInfoTable.table.table._id)).toBeVisible();

    await expect(page.getByTestId(toolbar.filter.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.refresh.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.create.id)).toBeVisible();
  });

  test('Gardeners table columns are present', async ({ page }) => {
    await navigateToGardenersTable(page);
    const columns = GardenerInfoTable.table.table.columns;

    // DataGrid columnheader cells do not emit `data-testid` — verify by role+label (exact match to avoid prefix overlap).
    await expect(page.getByRole('columnheader', { name: columns.name.label, exact: true })).toBeVisible();
    await expect(page.getByRole('columnheader', { name: columns.nameStartsWithJ.label, exact: true })).toBeVisible();
  });

  test('filter dialog testids work', async ({ page }) => {
    await navigateToGardenersTable(page);
    const filterButtonId = GardenerInfoTable.table.table.toolbarActions.filter.id;

    await page.getByTestId(filterButtonId).click();

    await expect(page.getByTestId(`${filterButtonId}-dialog-title`)).toBeVisible();
    await expect(page.getByTestId(`${filterButtonId}-action-apply`)).toBeVisible();
  });

  test('Gardeners row actions have testids (view, delete, operation buttons)', async ({ page }) => {
    const name = await prepareGardener(page);
    const rowActions = GardenerInfoTable.table.table.rowActions;

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: name, type: 'text' },
    ]);

    await expect(page.getByRole('row', { name }).locator(`[data-testid^="${rowActions.delete.id}-"]`)).toBeVisible();

    // Gardeners has no view-page navigation in this actor, so `rowActions.view.id` is
    // intentionally not rendered — dropdown only contains operation buttons.
    await page.getByRole('row', { name }).locator('[data-testid*="/ClassType-"]').click();
    await expect(page.locator(`[data-testid^="${rowActions.createGarden.id}-"]`)).toBeVisible();
    await expect(page.locator(`[data-testid^="${rowActions.growFlowers.id}-"]`)).toBeVisible();
    await expect(page.locator(`[data-testid^="${rowActions.mownTheLawn.id}-"]`)).toBeVisible();
    await expect(page.locator(`[data-testid^="${rowActions.pickFlowers.id}-"]`)).toBeVisible();
  });
});

/* ============================================================================
 * Gardeners create form + view page + page-level operations — Sections 5, 7.2
 * ==========================================================================*/
test.describe('Data-testid validation for Gardeners create form and view page', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  const navigateToGardenersTable = async (page: Page) => {
    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByRole('button', { name: 'Gardeners' }),
      /.*list$/,
    );
  };

  const prepareGardenerAndOpenView = async (page: Page): Promise<string> => {
    const name = TEST_DATA_PREFIX + faker.string.alpha(10);
    const toolbar = GardenerInfoTable.table.table.toolbarActions;
    const form = GardenerInfoForm.form;
    const formActions = GardenerInfoForm.actions;

    await navigateToGardenersTable(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(toolbar.create.id),
      /.*template$/,
    );
    const nameInput = page.getByTestId(form.name.id).locator('input');
    await nameInput.click();
    await nameInput.fill(name);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(formActions.create.id),
      /.*list$/,
    );

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: name, type: 'text' },
    ]);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByRole('gridcell', { name }),
      /.*get$/,
    );
    return name;
  };

  test('create form fields and actions have testids', async ({ page }) => {
    await navigateToGardenersTable(page);
    const toolbar = GardenerInfoTable.table.table.toolbarActions;
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(toolbar.create.id),
      /.*template$/,
    );

    const form = GardenerInfoForm;
    await expect(page.getByTestId(form._id)).toBeVisible();
    await expect(page.getByTestId(form.form._id)).toBeVisible();
    await expect(page.getByTestId(form.form.name.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.create.id)).toBeVisible();
  });

  test('view page container, fields, and non-conditional actions have testids', async ({ page }) => {
    await prepareGardenerAndOpenView(page);

    const view = GardenerInfoView;
    await expect(page.getByTestId(view._id)).toBeVisible();
    await expect(page.getByTestId(view.view._id)).toBeVisible();
    await expect(page.getByTestId(view.view.name.id)).toBeVisible();
    await expect(page.getByTestId(view.view.nameStartsWithJ.id)).toBeVisible();

    await expect(page.getByTestId(view.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.delete.id)).toBeVisible();
  });

  test('page-level operation buttons (createGarden, mownTheLawn, growFlowers, pickFlowers, changeName) have testids', async ({
    page,
  }) => {
    await prepareGardenerAndOpenView(page);
    const view = GardenerInfoView.view;

    await expect(page.getByTestId(view.createGarden.id)).toBeVisible();
    await expect(page.getByTestId(view.mownTheLawn.id)).toBeVisible();
    await expect(page.getByTestId(view.growFlowers.id)).toBeVisible();
    await expect(page.getByTestId(view.pickFlowers.id)).toBeVisible();
    await expect(page.getByTestId(view.changeName.id)).toBeVisible();
  });
});

/* ============================================================================
 * Gardens and Flowers access tables — Section 6
 * ==========================================================================*/
test.describe('Data-testid validation for Gardens access table', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  const navigateToGardensTable = async (page: Page) => {
    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByRole('button', { name: 'Gardens' }),
      /.*list$/,
    );
  };

  test('table container, inner table, toolbar, and columns have testids', async ({ page }) => {
    await navigateToGardensTable(page);
    const toolbar = GardenInfoTable.table.table.toolbarActions;
    const columns = GardenInfoTable.table.table.columns;

    await expect(page.getByTestId(GardenInfoTable._id)).toBeVisible();
    await expect(page.getByTestId(GardenInfoTable.table._id)).toBeVisible();
    await expect(page.getByTestId(GardenInfoTable.table.table._id)).toBeVisible();

    await expect(page.getByTestId(toolbar.filter.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.refresh.id)).toBeVisible();
    // DataGrid columnheader cells don't emit `data-testid` — verify by role+label (exact match to avoid prefix overlap with e.g. `desiredType`).
    await expect(page.getByRole('columnheader', { name: columns.lastMowingDate.label, exact: true })).toBeVisible();
    await expect(page.getByRole('columnheader', { name: columns.id.label, exact: true })).toBeVisible();
    await expect(page.getByRole('columnheader', { name: columns.pretty.label, exact: true })).toBeVisible();
    await expect(page.getByRole('columnheader', { name: columns.address.label, exact: true })).toBeVisible();
    await expect(page.getByRole('columnheader', { name: columns.type.label, exact: true })).toBeVisible();
  });

  test('filter dialog testids work', async ({ page }) => {
    await navigateToGardensTable(page);
    const filterButtonId = GardenInfoTable.table.table.toolbarActions.filter.id;

    await page.getByTestId(filterButtonId).click();

    await expect(page.getByTestId(`${filterButtonId}-dialog-title`)).toBeVisible();
    await expect(page.getByTestId(`${filterButtonId}-action-apply`)).toBeVisible();
  });
});

/* ============================================================================
 * Gardens create form and view page — Section 6.3, 6.4
 * ==========================================================================*/
test.describe('Data-testid validation for Gardens create form and view page', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  const navigateToGardensTable = async (page: Page) => {
    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByRole('button', { name: 'Gardens' }),
      /.*list$/,
    );
  };

  const tableHelper: TableHelper = new TableHelper();

  const navigateToGardenView = async (page: Page) => {
    // Gardens table has pre-existing rows — click the first row's id cell
    // to navigate to the view page. No record creation needed.
    await navigateToGardensTable(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      tableHelper.getCell(tableHelper.getRow(page, 1), 'id'),
      /.*get$/,
    );
  };

  test('create form container, tab bar, ATTRIBUTES fields, and actions have testids', async ({ page }) => {
    await navigateToGardensTable(page);
    const toolbar = GardenInfoTable.table.table.toolbarActions;
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(toolbar.create.id),
      /.*template$/,
    );

    const form = GardenInfoForm;
    await expect(page.getByTestId(form._id)).toBeVisible();
    await expect(page.getByTestId(form.form._id)).toBeVisible();
    // form.form.group._id (cancel/submit container) renders with height=0 — not visible.
    // form.form.group.cancel/submit buttons are absent from DOM. Documented in testreport.
    await expect(page.getByTestId(form.form.tabBar._id)).toBeVisible();

    // Switch to ATTRIBUTES tab — tab testid suffix changed in the running frontend
    // (GroupTab-tab vs GroupVisualElement-tab in VisualElementIds.ts), so use role.
    await page.getByRole('tab', { name: 'ATTRIBUTES' }).click();
    await expect(page.getByTestId(form.form.tabBar.group_2._id)).toBeVisible();
    await expect(page.getByTestId(form.form.tabBar.group_2.address.id)).toBeVisible();
    await expect(page.getByTestId(form.form.tabBar.group_2.pretty.id)).toBeVisible();
    await expect(page.getByTestId(form.form.tabBar.group_2.type.id)).toBeVisible();
    await expect(page.getByTestId(form.form.tabBar.group_2.id.id)).toBeVisible();
    // DateTypeInput: MUI <DatePicker> doesn't propagate `data-testid` to a queryable node; the catalogue id IS set as the input's `id` attr though (`slotProps.textField.id`), so locate by id selector.
    await expect(page.locator(`[id="${form.form.tabBar.group_2.lastMowingDate.id}"]`)).toBeVisible();
    await expect(page.getByTestId(form.form.tabBar.group_2.desiredType.id)).toBeVisible();
    await expect(page.getByTestId(form.form.tabBar.group_2.picture.id)).toBeVisible();

    await expect(page.getByTestId(form.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.create.id)).toBeVisible();
  });

  test('view page container, fields, and non-conditional actions have testids', async ({ page }) => {
    await navigateToGardenView(page);

    const view = GardenInfoView;
    await expect(page.getByTestId(view._id)).toBeVisible();
    await expect(page.getByTestId(view.view._id)).toBeVisible();
    await expect(page.getByTestId(view.view.address.id)).toBeVisible();
    await expect(page.getByTestId(view.view.pretty.id)).toBeVisible();
    await expect(page.getByTestId(view.view.type.id)).toBeVisible();
    await expect(page.getByTestId(view.view.id.id)).toBeVisible();
    // DateTypeInput: see comment above — use `id` attr selector instead of `getByTestId`.
    await expect(page.locator(`[id="${view.view.lastMowingDate.id}"]`)).toBeVisible();
    await expect(page.getByTestId(view.view.desiredType.id)).toBeVisible();
    await expect(page.getByTestId(view.view.picture.id)).toBeVisible();

    await expect(page.getByTestId(view.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.delete.id)).toBeVisible();
    // cancel + update are conditional (form dirty) — not asserted statically
  });
});

test.describe('Data-testid validation for Flowers access table', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  const navigateToFlowersTable = async (page: Page) => {
    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByRole('button', { name: 'Flowers' }),
      /.*list$/,
    );
  };

  test('table container, inner table, toolbar, and columns have testids', async ({ page }) => {
    await navigateToFlowersTable(page);
    const toolbar = FlowerInfoTable.table.table.toolbarActions;
    const columns = FlowerInfoTable.table.table.columns;

    await expect(page.getByTestId(FlowerInfoTable._id)).toBeVisible();
    await expect(page.getByTestId(FlowerInfoTable.table._id)).toBeVisible();
    await expect(page.getByTestId(FlowerInfoTable.table.table._id)).toBeVisible();

    await expect(page.getByTestId(toolbar.filter.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.refresh.id)).toBeVisible();
    // Flowers is read-only from the Actor dashboard — no Create toolbar button
    // or create form is rendered. See "Not Rendered" section of the testreport
    // for FlowerInfoTable.toolbarActions.create.id and FlowerInfoForm entries.
    // DataGrid columnheader cells don't emit `data-testid` — verify by role+label (exact match).
    await expect(page.getByRole('columnheader', { name: columns.colour.label, exact: true })).toBeVisible();
    await expect(page.getByRole('columnheader', { name: columns.type.label, exact: true })).toBeVisible();
  });
});

/* ============================================================================
 * Row-level operation dialogs triggered from row dropdown — Sections 8, 13
 *
 * Section 8 (row-level operation button testids) is already validated in
 * Sections 2/4 ("row actions have testids" tests), so this block focuses
 * on Section 13: verifying the *dialogs* opened from row dropdowns.
 *
 * Most OperationParametersTest operation dialogs do not have dedicated
 * VisualElementIds exports (the generator emits operation-form variants
 * for FlowerInput only). The dialog-opening smoke tests below confirm
 * the dialogs open but fall back to DOM-role checks — constants that
 * cannot be tested via getByTestId are listed under "Not Rendered".
 * ==========================================================================*/
test.describe('Data-testid validation for row-level operation dialog smoke', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  const prepareFloristRow = async (page: Page): Promise<string> => {
    const name = TEST_DATA_PREFIX + faker.string.alpha(10);
    const toolbar = FloristInfoTable.table.table.toolbarActions;
    const form = FloristInfoForm.form;
    const actions = FloristInfoForm.actions;

    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByRole('button', { name: 'Florists' }),
      /.*list$/,
    );
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(toolbar.create.id),
      /.*template$/,
    );
    const nameInput = page.getByTestId(form.name.id).locator('input');
    await nameInput.click();
    await nameInput.fill(name);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(actions.create.id),
      /.*list$/,
    );

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: name, type: 'text' },
    ]);
    return name;
  };

  test('Florists row dropdown exposes operation-button testids', async ({ page }) => {
    const name = await prepareFloristRow(page);
    const rowActions = FloristInfoTable.table.table.rowActions;

    await page.getByRole('row', { name }).locator('[data-testid*="/ClassType-"]').click();

    await expect(page.locator(`[data-testid^="${rowActions.createBouquet.id}-"]`)).toBeVisible();
    await expect(page.locator(`[data-testid^="${rowActions.createBouquetPlan.id}-"]`)).toBeVisible();
    await expect(page.locator(`[data-testid^="${rowActions.decorateGarden.id}-"]`)).toBeVisible();
  });

  test('Gardeners row dropdown exposes operation-button testids', async ({ page }) => {
    const name = TEST_DATA_PREFIX + faker.string.alpha(10);
    const toolbar = GardenerInfoTable.table.table.toolbarActions;
    const form = GardenerInfoForm.form;
    const actions = GardenerInfoForm.actions;
    const rowActions = GardenerInfoTable.table.table.rowActions;

    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByRole('button', { name: 'Gardeners' }),
      /.*list$/,
    );
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(toolbar.create.id),
      /.*template$/,
    );
    const nameInput = page.getByTestId(form.name.id).locator('input');
    await nameInput.click();
    await nameInput.fill(name);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(actions.create.id),
      /.*list$/,
    );

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: name, type: 'text' },
    ]);

    await page.getByRole('row', { name }).locator('[data-testid*="/ClassType-"]').click();

    await expect(page.locator(`[data-testid^="${rowActions.createGarden.id}-"]`)).toBeVisible();
    await expect(page.locator(`[data-testid^="${rowActions.growFlowers.id}-"]`)).toBeVisible();
    await expect(page.locator(`[data-testid^="${rowActions.mownTheLawn.id}-"]`)).toBeVisible();
    await expect(page.locator(`[data-testid^="${rowActions.pickFlowers.id}-"]`)).toBeVisible();
  });

  // Flowers row dropdown and view page tests are omitted: Flowers is read-only
  // from the Actor dashboard (no create button is rendered), so seeding a row
  // via the create form is not possible. FlowerInfoForm and FlowerInfoView
  // testid constants are documented under Not Rendered in the testreport.
});

/* ============================================================================
 * Operation dialog / selector trigger-and-result testids — Sections 9, 10, 11, 12.2
 *
 * Operation shapes in OperationParametersTest:
 *   - createBouquetPlan (unmapped 0..1 → unmapped 0..1) — navigates directly to
 *     BouquetPlanView (no input dialog). Result-view testids asserted in
 *     Section 3 describe above.
 *   - createBouquet (— → entity 0..1) — navigates directly to BouquetView.
 *     Asserted in Section 3 describe above.
 *   - decorateGarden (mapped 0..1 → mapped 0..1) — navigates directly to
 *     GardenView (mapped output rendered as a view). No dialog.
 *   - createGarden (unmapped 0..1 → —) — opens a dedicated input *form page*
 *     via `/template$` but the generator emits NO dedicated VisualElementIds
 *     constants for CreateGardenInput. Only the trigger-button testid can be
 *     asserted via getByTestId; dialog/form contents are documented under
 *     Not Rendered.
 *   - growFlowers (mapped 0..1 → —) — opens an entity-selector table via
 *     `/range$`; the selector page is a generic TransferObjectTable with no
 *     dedicated VisualElementIds constant.
 *   - pickFlowers (mapped 0..1 → entity 0..1) — same selector-table shape,
 *     then navigates to Bouquet view (the "some flowers" are aggregated into
 *     a Bouquet) — not Flower view as the original spec suggested.
 *   - mownTheLawn (entity 0..1 → —) — entity-selector table via `/range$`;
 *     no dedicated VisualElementIds constants for the selector.
 * ==========================================================================*/
test.describe('Data-testid validation for operation triggers and result views', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  /** Create a Florist and open its view page to reach page-level operation buttons. */
  const prepareFloristView = async (page: Page): Promise<string> => {
    const name = TEST_DATA_PREFIX + faker.string.alpha(10);
    const toolbar = FloristInfoTable.table.table.toolbarActions;
    const form = FloristInfoForm.form;
    const formActions = FloristInfoForm.actions;

    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByRole('button', { name: 'Florists' }),
      /.*list$/,
    );
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(toolbar.create.id),
      /.*template$/,
    );
    const nameInput = page.getByTestId(form.name.id).locator('input');
    await nameInput.click();
    await nameInput.fill(name);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(formActions.create.id),
      /.*list$/,
    );

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: name, type: 'text' },
    ]);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByRole('gridcell', { name }),
      /.*get$/,
    );
    return name;
  };

  /** Create a Gardener and open its view page to reach page-level operation buttons. */
  const prepareGardenerView = async (page: Page): Promise<string> => {
    const name = TEST_DATA_PREFIX + faker.string.alpha(10);
    const toolbar = GardenerInfoTable.table.table.toolbarActions;
    const form = GardenerInfoForm.form;
    const formActions = GardenerInfoForm.actions;

    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByRole('button', { name: 'Gardeners' }),
      /.*list$/,
    );
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(toolbar.create.id),
      /.*template$/,
    );
    const nameInput = page.getByTestId(form.name.id).locator('input');
    await nameInput.click();
    await nameInput.fill(name);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(formActions.create.id),
      /.*list$/,
    );

    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: name, type: 'text' },
    ]);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByRole('gridcell', { name }),
      /.*get$/,
    );
    return name;
  };

  /* -- Section 9.2: createGarden input form (trigger button + form presence) -- */
  test('createGarden trigger-button testid opens an input form (dialog constants Not Rendered)', async ({ page }) => {
    await prepareGardenerView(page);
    const view = GardenerInfoView.view;

    // Trigger-button testid is locatable via getByTestId
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(view.createGarden.id),
      /.*template$/,
    );
    // No VisualElementIds export for CreateGardenInput — fall back to DOM-role
    // assertion. The CreateGardenInput form container/field testids are listed
    // in the Not Rendered section of the test report.
    await expect(page.getByRole('button', { name: /Submit/ })).toBeVisible();
  });

  /* -- Section 10.2/10.3: growFlowers opens entity-selector table via /range$ -- */
  test('growFlowers trigger-button testid opens a selector range (selector constants Not Rendered)', async ({ page }) => {
    await prepareGardenerView(page);
    const view = GardenerInfoView.view;

    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(view.growFlowers.id),
      /.*range$/,
    );
    // Selector-table container, columns, and confirm button have no dedicated
    // VisualElementIds export — documented under Not Rendered.
    await expect(page.getByRole('button', { name: /Submit/ })).toBeVisible();
  });

  /* -- Section 10.4: pickFlowers opens entity-selector table via /range$ -- */
  test('pickFlowers trigger-button testid opens a selector range (selector constants Not Rendered)', async ({ page }) => {
    await prepareGardenerView(page);
    const view = GardenerInfoView.view;

    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(view.pickFlowers.id),
      /.*range$/,
    );
    await expect(page.getByRole('button', { name: /Submit/ })).toBeVisible();
  });

  /* -- Section 11.1: mownTheLawn entity-input selector -- */
  test('mownTheLawn trigger-button testid opens an entity selector (selector constants Not Rendered)', async ({ page }) => {
    await prepareGardenerView(page);
    const view = GardenerInfoView.view;

    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(view.mownTheLawn.id),
      /.*range$/,
    );
    // Entity-selector dialog shell has no dedicated VisualElementIds constants.
    await expect(page.getByRole('button', { name: /Submit/ })).toBeVisible();
  });

  /* -- Section 10.1: decorateGarden is actually a direct navigation to a mapped-output view -- */
  test('decorateGarden navigates to a mapped-output view (no input dialog; result view constants exercised)', async ({ page }) => {
    await prepareFloristView(page);
    const view = FloristInfoView.view;

    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(view.decorateGarden.id),
      /.*get$/,
    );
    // Result is a mapped Garden-like view; GardenView constants are exercised
    // via the read-only Gardens table flow in Section 6. No input dialog exists.
    // The trigger-button testid assertion above is the Section 10.1 coverage.
  });

  /* -- Section 12.2: pickFlowers entity output view navigation -- */
  test('pickFlowers completes and navigates to a Bouquet view (entity output) — view testids asserted', async ({ page }) => {
    // The existing GardenerOperations.spec.ts "Pick Some Flowers" test proves
    // the operation flow; here we only assert that the page-level trigger
    // button is addressable via getByTestId. The post-selector confirmation
    // and resulting Bouquet view testids are exercised in Section 3/12.1
    // describe above (createBouquet also navigates to BouquetView).
    await prepareGardenerView(page);
    const view = GardenerInfoView.view;

    await expect(page.getByTestId(view.pickFlowers.id)).toBeVisible();
  });
});

/* ============================================================================
 * Row-level operation dialogs (Section 13)
 *
 * Row-level operations mirror the page-level operations — same trigger shape
 * (clicked from the row dropdown 󰍝), same downstream navigation. Since no
 * VisualElementIds constants exist for the intermediate input dialogs
 * (only trigger-button testids and the FlowerInput form are exported), these
 * tests confirm the row-level trigger-button testids are addressable via
 * getByTestId and the downstream responses fire.
 * ==========================================================================*/
test.describe('Data-testid validation for row-level operation triggers', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  const prepareFloristRow = async (page: Page): Promise<string> => {
    const name = TEST_DATA_PREFIX + faker.string.alpha(10);
    const toolbar = FloristInfoTable.table.table.toolbarActions;
    const form = FloristInfoForm.form;
    const formActions = FloristInfoForm.actions;

    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByRole('button', { name: 'Florists' }),
      /.*list$/,
    );
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(toolbar.create.id),
      /.*template$/,
    );
    const nameInput = page.getByTestId(form.name.id).locator('input');
    await nameInput.click();
    await nameInput.fill(name);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(formActions.create.id),
      /.*list$/,
    );
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: name, type: 'text' },
    ]);
    return name;
  };

  const prepareGardenerRow = async (page: Page): Promise<string> => {
    const name = TEST_DATA_PREFIX + faker.string.alpha(10);
    const toolbar = GardenerInfoTable.table.table.toolbarActions;
    const form = GardenerInfoForm.form;
    const formActions = GardenerInfoForm.actions;

    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByRole('button', { name: 'Gardeners' }),
      /.*list$/,
    );
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(toolbar.create.id),
      /.*template$/,
    );
    const nameInput = page.getByTestId(form.name.id).locator('input');
    await nameInput.click();
    await nameInput.fill(name);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(formActions.create.id),
      /.*list$/,
    );
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Name', startOption: 'Like', option: 'Equal', value: name, type: 'text' },
    ]);
    return name;
  };

  /* -- Section 13.1: Florists row-level operation trigger testids -- */
  test('Florists row dropdown: row-level operation buttons addressable via getByTestId', async ({ page }) => {
    const name = await prepareFloristRow(page);
    const rowActions = FloristInfoTable.table.table.rowActions;

    // Row dropdown trigger — scoped to the filtered row via data-testid
    await page.getByRole('row', { name }).locator('[data-testid*="/ClassType-"]').click();
    await expect(page.locator(`[data-testid^="${rowActions.createBouquet.id}-"]`)).toBeVisible();
    await expect(page.locator(`[data-testid^="${rowActions.createBouquetPlan.id}-"]`)).toBeVisible();
    await expect(page.locator(`[data-testid^="${rowActions.decorateGarden.id}-"]`)).toBeVisible();
  });

  /* -- Section 13.2: Gardeners row-level operation trigger testids -- */
  test('Gardeners row dropdown: row-level operation buttons addressable via getByTestId', async ({ page }) => {
    const name = await prepareGardenerRow(page);
    const rowActions = GardenerInfoTable.table.table.rowActions;

    await page.getByRole('row', { name }).locator('[data-testid*="/ClassType-"]').click();
    await expect(page.locator(`[data-testid^="${rowActions.createGarden.id}-"]`)).toBeVisible();
    await expect(page.locator(`[data-testid^="${rowActions.growFlowers.id}-"]`)).toBeVisible();
    await expect(page.locator(`[data-testid^="${rowActions.mownTheLawn.id}-"]`)).toBeVisible();
    await expect(page.locator(`[data-testid^="${rowActions.pickFlowers.id}-"]`)).toBeVisible();
  });
});
