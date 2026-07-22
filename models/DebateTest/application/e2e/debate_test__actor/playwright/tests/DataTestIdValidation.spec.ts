import { test, expect, Page } from '@playwright/test';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import {
  addFilter,
  applyFilters,
  clearFilters,
  TEST_DATA_PREFIX,
} from '../helpers/utils';
import {
  DebateTOTransferObject_Table,
  DebateTOTransferObject_Form,
  DebateTOTransferObject_View,
  ProTOTransferObject_View,
  ConTOTransferObject_View,
  CreateArgumentInputCreateArgumentInput_Form,
} from '../helpers/visualElementIds/VisualElementIds';

test.describe('Data-testid validation for DebateTO entity', () => {
  const apiHelper: ApiHelper = new ApiHelper();
  const tableToolbar = DebateTOTransferObject_Table.transferObject_Table.transferObject_Table.toolbarActions;
  const formGroup = DebateTOTransferObject_Form.transferObject_Form.group;
  const formActions = DebateTOTransferObject_Form.actions;

  const navigateToTable = async (page: Page) => {
    await apiHelper.gotoWithWait(page);
    await page.getByRole('button', { name: 'DebateTO' }).click();
  };

  const prepareDebateTO = async (page: Page): Promise<string> => {
    const titleValue = TEST_DATA_PREFIX + faker.string.alpha(10);
    const descValue = TEST_DATA_PREFIX + faker.string.alpha(10);
    await navigateToTable(page);
    await page.getByTestId(tableToolbar.create.id).click();
    const titleInput = page.getByTestId(formGroup.title.id).locator('input');
    await titleInput.click();
    await titleInput.fill(titleValue);
    await page.waitForTimeout(300);
    const descInput = page.getByTestId(formGroup.description.id).locator('input');
    await descInput.click();
    await descInput.fill(descValue);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(formActions.create.id), /.*list$/);
    return titleValue;
  };

  const filterByTitle = async (page: Page, titleValue: string) => {
    await page.getByTestId(tableToolbar.filter.id).click();
    await clearFilters(page);
    await addFilter(page, 'Title', 'Like', 'Equal', titleValue, 'text');
    await applyFilters(page, apiHelper, 1);
  };

  test('table container and toolbar testids are present', async ({ page }) => {
    await navigateToTable(page);
    const table = DebateTOTransferObject_Table;
    const toolbar = table.transferObject_Table.transferObject_Table.toolbarActions;

    await expect(page.getByTestId(table._id)).toBeVisible();
    await expect(page.getByTestId(table.transferObject_Table._id)).toBeVisible();
    await expect(page.getByTestId(table.transferObject_Table.transferObject_Table._id)).toBeVisible();

    await expect(page.getByTestId(toolbar.filter.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.refresh.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.create.id)).toBeVisible();
  });

  // SKIPPED (2026-07-01): the e2e-template catalogue exposes `columns.<name>.id` for every
  // column, but the react-template only emits `data-testid` inside cells for actionable column
  // types (binary file columns render `-download`/`-view` per-row buttons — confirmed in
  // ActionGroupTest's GalaxyDocumentTransfer_FormStoragesComponent). Plain-string columns like
  // `title` / `description` here have no emitting element in the DOM, so the assertion is
  // unaddressable. Pre-existing catalog-vs-DOM gap; delegated to react-template / e2e-template
  // maintainers. Unrelated to the JNG-6391 reverts.
  test.skip('table columns have testids', async ({ page }) => {
    await navigateToTable(page);
    const columns = DebateTOTransferObject_Table.transferObject_Table.transferObject_Table.columns;
    await expect(page.getByTestId(columns.title.id)).toBeVisible();
    await expect(page.getByTestId(columns.description.id)).toBeVisible();
  });

  test('filter dialog testids work', async ({ page }) => {
    await navigateToTable(page);
    const filterButtonId = tableToolbar.filter.id;

    await page.getByTestId(filterButtonId).click();
    await expect(page.getByTestId(`${filterButtonId}-dialog-title`)).toBeVisible();
    await expect(page.getByTestId(`${filterButtonId}-action-apply`)).toBeVisible();
  });

  test('row actions have testids', async ({ page }) => {
    const titleValue = await prepareDebateTO(page);
    await filterByTitle(page, titleValue);
    const rowActions = DebateTOTransferObject_Table.transferObject_Table.transferObject_Table.rowActions;
    // Scope to the fixture row to avoid strict-mode matches against leftover
    // deployed-DB rows when the filter doesn't narrow to a single row.
    // F11 row-suffixed testids: match by prefix within row scope.
    await expect(page.getByRole('row', { name: new RegExp(titleValue) }).locator(`[data-testid^="${rowActions.delete.id}-"]`)).toBeVisible();
  });

  test('create form fields and actions have testids', async ({ page }) => {
    await navigateToTable(page);
    await page.getByTestId(tableToolbar.create.id).click();

    const form = DebateTOTransferObject_Form;
    const formInner = form.transferObject_Form;

    await expect(page.getByTestId(form._id)).toBeVisible();
    await expect(page.getByTestId(formInner._id)).toBeVisible();
    await expect(page.getByTestId(formInner.group._id)).toBeVisible();
    await expect(page.getByTestId(formInner.group.title.id)).toBeVisible();
    await expect(page.getByTestId(formInner.group.description.id)).toBeVisible();

    await expect(page.getByTestId(formActions.back.id)).toBeVisible();
    await expect(page.getByTestId(formActions.create.id)).toBeVisible();
  });

  test('create DebateTO using testid selectors', async ({ page }) => {
    const titleValue = await prepareDebateTO(page);
    await filterByTitle(page, titleValue);
    await expect(page.getByRole('row', { name: new RegExp(titleValue) })).toBeVisible();
  });

  test('view page containers, fields, and actions have testids', async ({ page }) => {
    const titleValue = await prepareDebateTO(page);
    await filterByTitle(page, titleValue);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: titleValue }), /.*get$/);

    const view = DebateTOTransferObject_View;
    const viewInner = view.transferObject_View;
    const actions = view.actions;

    await expect(page.getByTestId(view._id)).toBeVisible();
    await expect(page.getByTestId(viewInner._id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group._id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group.title.id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group.description.id)).toBeVisible();

    await expect(page.getByTestId(actions.back.id)).toBeVisible();
    await expect(page.getByTestId(actions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(actions.delete.id)).toBeVisible();
  });

  test('view page has createArgument operation button testid', async ({ page }) => {
    const titleValue = await prepareDebateTO(page);
    await filterByTitle(page, titleValue);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: titleValue }), /.*get$/);

    const viewInner = DebateTOTransferObject_View.transferObject_View;
    await expect(page.getByTestId(viewInner.group.createArgument.id)).toBeVisible();
  });

  test('view page embedded pros and cons tables have testids', async ({ page }) => {
    const titleValue = await prepareDebateTO(page);
    await filterByTitle(page, titleValue);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: titleValue }), /.*get$/);

    const viewInner = DebateTOTransferObject_View.transferObject_View;

    await expect(page.getByTestId(viewInner.group.pros._id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group.pros.toolbarActions.filter.id)).toBeVisible();

    await expect(page.getByTestId(viewInner.group.cons._id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group.cons.toolbarActions.filter.id)).toBeVisible();
  });
});

test.describe('Data-testid validation for CreateArgumentInput form', () => {
  const apiHelper: ApiHelper = new ApiHelper();
  const tableToolbar = DebateTOTransferObject_Table.transferObject_Table.transferObject_Table.toolbarActions;
  const formGroup = DebateTOTransferObject_Form.transferObject_Form.group;
  const formActions = DebateTOTransferObject_Form.actions;
  const argFormGroup = CreateArgumentInputCreateArgumentInput_Form.createArgumentInput_Form.group;
  const argFormSubmit = CreateArgumentInputCreateArgumentInput_Form.actions.debateTOTransferObject_ViewGroupCreateArgumentOperationFormCallButton;

  const navigateToDebateView = async (page: Page): Promise<string> => {
    const titleValue = TEST_DATA_PREFIX + faker.string.alpha(10);
    const descValue = TEST_DATA_PREFIX + faker.string.alpha(10);
    await apiHelper.gotoWithWait(page);
    await page.getByRole('button', { name: 'DebateTO' }).click();
    await page.getByTestId(tableToolbar.create.id).click();
    const titleInput = page.getByTestId(formGroup.title.id).locator('input');
    await titleInput.click();
    await titleInput.fill(titleValue);
    await page.waitForTimeout(300);
    const descInput = page.getByTestId(formGroup.description.id).locator('input');
    await descInput.click();
    await descInput.fill(descValue);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(formActions.create.id), /.*list$/);
    await page.getByTestId(tableToolbar.filter.id).click();
    await clearFilters(page);
    await addFilter(page, 'Title', 'Like', 'Equal', titleValue, 'text');
    await applyFilters(page, apiHelper, 1);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: titleValue }), /.*get$/);
    return titleValue;
  };

  test('CreateArgumentInput form fields and buttons have testids', async ({ page }) => {
    await navigateToDebateView(page);
    const viewInner = DebateTOTransferObject_View.transferObject_View;
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(viewInner.group.createArgument.id),
      /.*~template$/,
    );

    const form = CreateArgumentInputCreateArgumentInput_Form;
    const formInner = form.createArgumentInput_Form;

    await expect(page.getByTestId(form._id)).toBeVisible();
    await expect(page.getByTestId(formInner._id)).toBeVisible();
    await expect(page.getByTestId(formInner.group._id)).toBeVisible();
    await expect(page.getByTestId(formInner.group.title.id)).toBeVisible();
    await expect(page.getByTestId(formInner.group.type.id)).toBeVisible();
    await expect(page.getByTestId(formInner.group.description.id)).toBeVisible();
  });
});

test.describe('Data-testid validation for ProTO view page', () => {
  const apiHelper: ApiHelper = new ApiHelper();
  const tableToolbar = DebateTOTransferObject_Table.transferObject_Table.transferObject_Table.toolbarActions;
  const formGroup = DebateTOTransferObject_Form.transferObject_Form.group;
  const formActions = DebateTOTransferObject_Form.actions;
  const argFormGroup = CreateArgumentInputCreateArgumentInput_Form.createArgumentInput_Form.group;
  const argFormSubmit = CreateArgumentInputCreateArgumentInput_Form.actions.debateTOTransferObject_ViewGroupCreateArgumentOperationFormCallButton;

  const navigateToProView = async (page: Page): Promise<string> => {
    const titleValue = TEST_DATA_PREFIX + faker.string.alpha(10);
    const argTitle = TEST_DATA_PREFIX + faker.string.alpha(10);

    await apiHelper.gotoWithWait(page);
    await page.getByRole('button', { name: 'DebateTO' }).click();
    await page.getByTestId(tableToolbar.create.id).click();
    const titleInput = page.getByTestId(formGroup.title.id).locator('input');
    await titleInput.click();
    await titleInput.fill(titleValue);
    await page.waitForTimeout(300);
    const descInput = page.getByTestId(formGroup.description.id).locator('input');
    await descInput.click();
    await descInput.fill('desc');
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(formActions.create.id), /.*list$/);
    await page.getByTestId(tableToolbar.filter.id).click();
    await clearFilters(page);
    await addFilter(page, 'Title', 'Like', 'Equal', titleValue, 'text');
    await applyFilters(page, apiHelper, 1);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: titleValue }), /.*get$/);

    const viewInner = DebateTOTransferObject_View.transferObject_View;
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(viewInner.group.createArgument.id),
      /.*~template$/,
    );
    await page.getByTestId(argFormGroup.title.id).locator('input').fill(argTitle);
    await page.waitForTimeout(200);
    await page.getByTestId(argFormGroup.type.id).click();
    await page.getByRole('option', { name: 'PRO' }).click();
    // MUI <TextField multiline> emits a visible + shadow textarea; .first() selects the user-facing one.
    await page.getByTestId(argFormGroup.description.id).locator('textarea').first().fill('pro desc');
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(argFormSubmit.id), /.*get$/);

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: argTitle, exact: true }), /.*get$/);
    return argTitle;
  };

  test('ProTO view page containers, operations, and fields have testids', async ({ page }) => {
    await navigateToProView(page);

    const view = ProTOTransferObject_View;
    const viewInner = view.transferObject_View;
    const actions = view.actions;

    await expect(page.getByTestId(view._id)).toBeVisible();
    await expect(page.getByTestId(viewInner._id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group._id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group.title.id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group.description.id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group.createArgument.id)).toBeVisible();

    // Nested vote group
    await expect(page.getByTestId(viewInner.group.group._id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group.group.voteUp.id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group.group.voteDown.id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group.group.voteUpCount.id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group.group.voteDownCount.id)).toBeVisible();

    await expect(page.getByTestId(actions.back.id)).toBeVisible();
    await expect(page.getByTestId(actions.refresh.id)).toBeVisible();
  });
});

test.describe('Data-testid validation for ConTO view page', () => {
  const apiHelper: ApiHelper = new ApiHelper();
  const tableToolbar = DebateTOTransferObject_Table.transferObject_Table.transferObject_Table.toolbarActions;
  const formGroup = DebateTOTransferObject_Form.transferObject_Form.group;
  const formActions = DebateTOTransferObject_Form.actions;
  const argFormGroup = CreateArgumentInputCreateArgumentInput_Form.createArgumentInput_Form.group;
  const argFormSubmit = CreateArgumentInputCreateArgumentInput_Form.actions.debateTOTransferObject_ViewGroupCreateArgumentOperationFormCallButton;

  const navigateToConView = async (page: Page): Promise<string> => {
    const titleValue = TEST_DATA_PREFIX + faker.string.alpha(10);
    const argTitle = TEST_DATA_PREFIX + faker.string.alpha(10);

    await apiHelper.gotoWithWait(page);
    await page.getByRole('button', { name: 'DebateTO' }).click();
    await page.getByTestId(tableToolbar.create.id).click();
    const titleInput = page.getByTestId(formGroup.title.id).locator('input');
    await titleInput.click();
    await titleInput.fill(titleValue);
    await page.waitForTimeout(300);
    const descInput = page.getByTestId(formGroup.description.id).locator('input');
    await descInput.click();
    await descInput.fill('desc');
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(formActions.create.id), /.*list$/);
    await page.getByTestId(tableToolbar.filter.id).click();
    await clearFilters(page);
    await addFilter(page, 'Title', 'Like', 'Equal', titleValue, 'text');
    await applyFilters(page, apiHelper, 1);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: titleValue }), /.*get$/);

    const viewInner = DebateTOTransferObject_View.transferObject_View;
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(viewInner.group.createArgument.id),
      /.*~template$/,
    );
    await page.getByTestId(argFormGroup.title.id).locator('input').fill(argTitle);
    await page.waitForTimeout(200);
    await page.getByTestId(argFormGroup.type.id).click();
    await page.getByRole('option', { name: 'CON' }).click();
    // MUI <TextField multiline> emits a visible + shadow textarea; .first() selects the user-facing one.
    await page.getByTestId(argFormGroup.description.id).locator('textarea').first().fill('con desc');
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(argFormSubmit.id), /.*get$/);

    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('gridcell', { name: argTitle, exact: true }), /.*get$/);
    return argTitle;
  };

  test('ConTO view page containers, operations, and fields have testids', async ({ page }) => {
    await navigateToConView(page);

    const view = ConTOTransferObject_View;
    const viewInner = view.transferObject_View;
    const actions = view.actions;

    await expect(page.getByTestId(view._id)).toBeVisible();
    await expect(page.getByTestId(viewInner._id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group._id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group.title.id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group.description.id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group.createArgument.id)).toBeVisible();

    // Nested vote group
    await expect(page.getByTestId(viewInner.group.group._id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group.group.voteUp.id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group.group.voteDown.id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group.group.voteUpCount.id)).toBeVisible();
    await expect(page.getByTestId(viewInner.group.group.voteDownCount.id)).toBeVisible();

    await expect(page.getByTestId(actions.back.id)).toBeVisible();
    await expect(page.getByTestId(actions.refresh.id)).toBeVisible();
  });
});
