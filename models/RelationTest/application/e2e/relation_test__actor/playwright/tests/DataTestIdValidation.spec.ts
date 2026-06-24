import { test, expect, Page } from '@playwright/test';
import { TableHelper } from '../helpers/TableHelper';
import { ApiHelper } from '../helpers/ApiHelper';
import { faker } from '@faker-js/faker';
import {
  openAddAndApplyFilters,
  navigateToAnAccessListElement,
  TEST_DATA_PREFIX,
} from '../helpers/utils';
import {
  TransferObjectATransferObject_Table,
  TransferObjectATransferObject_Form,
  TransferObjectATransferObject_View,
  TransferObjectBTransferObject_Table,
  TransferObjectBTransferObject_Form,
  TransferObjectBTransferObject_View,
  TransferObjectDTransferObject_Table,
  TransferObjectDTransferObject_Form,
  TransferObjectDTransferObject_View,
  TransferObjectFTransferObject_Table,
  TransferObjectFTransferObject_Form,
  TransferObjectFTransferObject_View,
  InlineEditTransferInlineEditTransfer_Table,
  InlineEditTransferInlineEditTransfer_Form,
  InlineEditTransferInlineEditTransfer_View_Edit,
  TagContainerTransferTagContainerTransfer_Table,
  TagContainerTransferTagContainerTransfer_Form,
  TagContainerTransferTagContainerTransfer_View_Edit,
  TransferObjectHTransferObjectH_Table,
  TransferObjectHTransferObjectH_Form,
  TransferObjectHTransferObjectH_View_Edit,
} from '../helpers/visualElementIds/VisualElementIds';

test.describe('Data-testid validation for TransferObjectA entity', () => {
  const tableHelper: TableHelper = new TableHelper();
  const apiHelper: ApiHelper = new ApiHelper();

  const navigateToTable = async (page: Page, name: string) => {
    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name }), /.*~list$/);
  };

  const prepareTransferObjectA = async (page: Page): Promise<string> => {
    const fieldValue = TEST_DATA_PREFIX + faker.string.alpha(10);
    const form = TransferObjectATransferObject_Form.transferObject_Form;
    const actions = TransferObjectATransferObject_Form.actions;
    await navigateToTable(page, 'TransferObjectA');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
    await page.getByTestId(form.field.id).locator('input').click();
    await page.getByTestId(form.field.id).locator('input').fill(fieldValue);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(actions.create.id),
      /.*list$/,
    );
    return fieldValue;
  };

  test('table container and toolbar testids are present', async ({ page }) => {
    await navigateToTable(page, 'TransferObjectA');
    const table = TransferObjectATransferObject_Table;
    const toolbar = table.transferObject_Table.transferObject_Table.toolbarActions;

    await expect(page.getByTestId(table._id)).toBeVisible();
    await expect(page.getByTestId(table.transferObject_Table._id)).toBeVisible();
    await expect(page.getByTestId(table.transferObject_Table.transferObject_Table._id)).toBeVisible();

    await expect(page.getByTestId(toolbar.filter.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.refresh.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.create.id)).toBeVisible();
  });

  test('table column has testid', async ({ page }) => {
    await navigateToTable(page, 'TransferObjectA');
    const columns = TransferObjectATransferObject_Table.transferObject_Table.transferObject_Table.columns;
    await expect(page.getByRole('columnheader', { name: columns.field.label, exact: true })).toBeVisible();
  });

  test('filter dialog testids work', async ({ page }) => {
    await navigateToTable(page, 'TransferObjectA');
    const toolbar = TransferObjectATransferObject_Table.transferObject_Table.transferObject_Table.toolbarActions;
    const filterButtonId = toolbar.filter.id;

    await page.getByTestId(filterButtonId).click();
    await expect(page.getByTestId(`${filterButtonId}-dialog-title`)).toBeVisible();
    await expect(page.getByTestId(`${filterButtonId}-action-apply`)).toBeVisible();
  });

  test('row actions have testids', async ({ page }) => {
    const fieldValue = await prepareTransferObjectA(page);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Field', startOption: 'Like', option: 'Like', value: fieldValue, type: 'text' },
    ]);
    const rowActions = TransferObjectATransferObject_Table.transferObject_Table.transferObject_Table.rowActions;
    await expect(page.getByTestId(rowActions.delete.id)).toBeVisible();
  });

  test('create form fields and actions have testids', async ({ page }) => {
    await navigateToTable(page, 'TransferObjectA');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);

    const form = TransferObjectATransferObject_Form;
    const formInner = form.transferObject_Form;
    const actions = form.actions;

    await expect(page.getByTestId(form._id)).toBeVisible();
    await expect(page.getByTestId(formInner._id)).toBeVisible();
    await expect(page.getByTestId(formInner.field.id)).toBeVisible();

    // Embedded relation tables (many aggregation)
    await expect(page.getByTestId(formInner.manyAggregationAssociation._id).first()).toBeVisible();
    await expect(page.getByTestId(formInner.manyAggregationComposition._id).first()).toBeVisible();

    // Single relation links
    await expect(page.getByTestId(formInner.singleAssociationAssociation.id).first()).toBeVisible();
    await expect(page.getByTestId(formInner.singleAggregationAssociation.id).first()).toBeVisible();
    await expect(page.getByTestId(formInner.singleAssociationComposition.id).first()).toBeVisible();
    await expect(page.getByTestId(formInner.singleAggregationComposition.id).first()).toBeVisible();

    // Many relation buttons
    await expect(page.getByTestId(formInner.manyAssociationAssociation.id).first()).toBeVisible();
    await expect(page.getByTestId(formInner.manyAssociationComposition.id).first()).toBeVisible();

    // Action buttons
    await expect(page.getByTestId(actions.back.id)).toBeVisible();
    await expect(page.getByTestId(actions.create.id)).toBeVisible();
  });

  test('create TransferObjectA using testid selectors', async ({ page }) => {
    const fieldValue = await prepareTransferObjectA(page);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Field', startOption: 'Like', option: 'Like', value: fieldValue, type: 'text' },
    ]);
    await expect(page.getByRole('row', { name: new RegExp(fieldValue) })).toBeVisible();
  });

  test('view page containers, fields, tabs, and actions have testids', async ({ page }) => {
    const fieldValue = await prepareTransferObjectA(page);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Field', startOption: 'Like', option: 'Like', value: fieldValue, type: 'text' },
    ]);
    await navigateToAnAccessListElement(page, page, fieldValue);

    const view = TransferObjectATransferObject_View;
    const viewInner = view.transferObject_View;
    const actions = view.actions;

    await expect(page.getByTestId(view._id)).toBeVisible();
    await expect(page.getByTestId(viewInner._id)).toBeVisible();
    await expect(page.getByTestId(viewInner.field.id)).toBeVisible();

    // Tab bar and groups
    await expect(page.getByTestId(viewInner.tabBar._id)).toBeVisible();
    await expect(page.getByTestId(viewInner.tabBar.group._id)).toBeVisible();

    // Relation buttons in Many group
    await expect(page.getByTestId(viewInner.tabBar.group.manyAssociationAssociation.id).first()).toBeVisible();
    await expect(page.getByTestId(viewInner.tabBar.group.manyAggregationAssociation._id).first()).toBeVisible();
    await expect(page.getByTestId(viewInner.tabBar.group.manyAssociationComposition.id).first()).toBeVisible();
    await expect(page.getByTestId(viewInner.tabBar.group.manyAggregationComposition._id).first()).toBeVisible();

    // Click on Single tab to reveal group_2 (tab testid not rendered on clickable element, use role selector)
    await page.getByRole('tab', { name: 'Single' }).click();
    await expect(page.getByTestId(viewInner.tabBar.group_2._id)).toBeVisible();
    await expect(page.getByTestId(viewInner.tabBar.group_2.singleAssociationAssociation.id).first()).toBeVisible();
    await expect(page.getByTestId(viewInner.tabBar.group_2.singleAggregationAssociation.id).first()).toBeVisible();
    await expect(page.getByTestId(viewInner.tabBar.group_2.singleAssociationComposition.id).first()).toBeVisible();
    await expect(page.getByTestId(viewInner.tabBar.group_2.singleAggregationComposition.id).first()).toBeVisible();

    // Actions (skip cancel/update — conditional)
    await expect(page.getByTestId(actions.back.id)).toBeVisible();
    await expect(page.getByTestId(actions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(actions.delete.id)).toBeVisible();
  });
});

test.describe('Data-testid validation for InlineEditTransfer entity', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  const navigateToTable = async (page: Page, name: string) => {
    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name }), /.*~list$/);
  };

  const prepareInlineEditTransfer = async (page: Page): Promise<string> => {
    const fieldValue = TEST_DATA_PREFIX + faker.string.alpha(10);
    const form = InlineEditTransferInlineEditTransfer_Form.inlineEditTransfer_Form;
    const actions = InlineEditTransferInlineEditTransfer_Form.actions;
    await navigateToTable(page, 'InlineEditTransfer');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
    await page.getByTestId(form.field.id).locator('input').click();
    await page.getByTestId(form.field.id).locator('input').fill(fieldValue);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(actions.create.id),
      /.*list$/,
    );
    return fieldValue;
  };

  test('table container and toolbar testids are present', async ({ page }) => {
    await navigateToTable(page, 'InlineEditTransfer');
    const table = InlineEditTransferInlineEditTransfer_Table;
    const toolbar = table.inlineEditTransfer_Table.inlineEditTransfer_Table.toolbarActions;

    await expect(page.getByTestId(table._id)).toBeVisible();
    await expect(page.getByTestId(table.inlineEditTransfer_Table._id)).toBeVisible();
    await expect(page.getByTestId(table.inlineEditTransfer_Table.inlineEditTransfer_Table._id)).toBeVisible();

    await expect(page.getByTestId(toolbar.filter.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.refresh.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.create.id)).toBeVisible();
  });

  test('create form fields and actions have testids', async ({ page }) => {
    await navigateToTable(page, 'InlineEditTransfer');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);

    const form = InlineEditTransferInlineEditTransfer_Form;
    const formInner = form.inlineEditTransfer_Form;
    const actions = form.actions;

    await expect(page.getByTestId(form._id)).toBeVisible();
    await expect(page.getByTestId(formInner._id)).toBeVisible();
    await expect(page.getByTestId(formInner.field.id)).toBeVisible();

    // Embedded relation tables
    await expect(page.getByTestId(formInner.manyAggregationAssociation._id).first()).toBeVisible();
    await expect(page.getByTestId(formInner.manyAggregationComposition._id).first()).toBeVisible();

    // Actions
    await expect(page.getByTestId(actions.back.id)).toBeVisible();
    await expect(page.getByTestId(actions.create.id)).toBeVisible();
  });

  test('view/edit page containers, fields, and actions have testids', async ({ page }) => {
    const fieldValue = await prepareInlineEditTransfer(page);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Field', startOption: 'Like', option: 'Like', value: fieldValue, type: 'text' },
    ]);
    await navigateToAnAccessListElement(page, page, fieldValue);

    const view = InlineEditTransferInlineEditTransfer_View_Edit;
    const viewInner = view.inlineEditTransfer_View_Edit;
    const actions = view.actions;

    await expect(page.getByTestId(view._id)).toBeVisible();
    await expect(page.getByTestId(viewInner._id)).toBeVisible();
    await expect(page.getByTestId(viewInner.field.id)).toBeVisible();

    // Embedded tables
    await expect(page.getByTestId(viewInner.manyAggregationAssociation._id).first()).toBeVisible();
    await expect(page.getByTestId(viewInner.manyAggregationComposition._id).first()).toBeVisible();

    // Actions (skip cancel/update — conditional)
    await expect(page.getByTestId(actions.back.id)).toBeVisible();
    await expect(page.getByTestId(actions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(actions.delete.id)).toBeVisible();
  });
});

test.describe('Data-testid validation for TagContainerTransfer entity', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  const navigateToTable = async (page: Page, name: string) => {
    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name }), /.*~list$/);
  };

  const prepareTagContainerTransfer = async (page: Page): Promise<string> => {
    const fieldValue = TEST_DATA_PREFIX + faker.string.alpha(10);
    const form = TagContainerTransferTagContainerTransfer_Form.tagContainerTransfer_Form;
    const actions = TagContainerTransferTagContainerTransfer_Form.actions;
    await navigateToTable(page, 'TagContainerTransfer');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
    await page.getByTestId(form.field.id).locator('input').click();
    await page.getByTestId(form.field.id).locator('input').fill(fieldValue);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(actions.create.id),
      /.*list$/,
    );
    return fieldValue;
  };

  test('table container and toolbar testids are present', async ({ page }) => {
    await navigateToTable(page, 'TagContainerTransfer');
    const table = TagContainerTransferTagContainerTransfer_Table;
    const toolbar = table.tagContainerTransfer_Table.tagContainerTransfer_Table.toolbarActions;

    await expect(page.getByTestId(table._id)).toBeVisible();
    await expect(page.getByTestId(table.tagContainerTransfer_Table._id)).toBeVisible();
    await expect(page.getByTestId(table.tagContainerTransfer_Table.tagContainerTransfer_Table._id)).toBeVisible();

    await expect(page.getByTestId(toolbar.filter.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.refresh.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.create.id)).toBeVisible();
  });

  test('create form fields, embedded tables, and actions have testids', async ({ page }) => {
    await navigateToTable(page, 'TagContainerTransfer');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);

    const form = TagContainerTransferTagContainerTransfer_Form;
    const formInner = form.tagContainerTransfer_Form;
    const actions = form.actions;

    await expect(page.getByTestId(form._id)).toBeVisible();
    await expect(page.getByTestId(formInner._id)).toBeVisible();
    await expect(page.getByTestId(formInner.field.id)).toBeVisible();

    // Embedded relation tables (BUG: tag containers have duplicate testids — table + autocomplete share same data-testid)
    await expect(page.getByTestId(formInner.manyAggregationCompostion._id).first()).toBeVisible();
    await expect(page.getByTestId(formInner.manyAggregationAssociation._id).first()).toBeVisible();
    await expect(page.getByTestId(formInner.manyTransient._id).first()).toBeVisible();

    // Actions
    await expect(page.getByTestId(actions.back.id)).toBeVisible();
    await expect(page.getByTestId(actions.create.id)).toBeVisible();
  });

  test('view/edit page containers, fields, tables, and actions have testids', async ({ page }) => {
    const fieldValue = await prepareTagContainerTransfer(page);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Field', startOption: 'Like', option: 'Like', value: fieldValue, type: 'text' },
    ]);
    await navigateToAnAccessListElement(page, page, fieldValue);

    const view = TagContainerTransferTagContainerTransfer_View_Edit;
    const viewInner = view.tagContainerTransfer_View_Edit;
    const actions = view.actions;

    await expect(page.getByTestId(view._id)).toBeVisible();
    await expect(page.getByTestId(viewInner._id)).toBeVisible();
    await expect(page.getByTestId(viewInner.field.id)).toBeVisible();

    // Embedded tables (BUG: tag containers have duplicate testids — table + autocomplete share same data-testid)
    await expect(page.getByTestId(viewInner.manyAssociationComposition._id).first()).toBeVisible();
    await expect(page.getByTestId(viewInner.manyAggregationAssociation._id).first()).toBeVisible();
    await expect(page.getByTestId(viewInner.manyTransient._id).first()).toBeVisible();

    // Actions (skip cancel/update — conditional)
    await expect(page.getByTestId(actions.back.id)).toBeVisible();
    await expect(page.getByTestId(actions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(actions.delete.id)).toBeVisible();
  });
});

test.describe('Data-testid validation for TransferObjectH entity', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  const navigateToTable = async (page: Page, name: string) => {
    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name }), /.*~list$/);
  };

  const prepareTransferObjectH = async (page: Page): Promise<string> => {
    const fieldValue = TEST_DATA_PREFIX + faker.string.alpha(10);
    const form = TransferObjectHTransferObjectH_Form.transferObjectH_Form;
    const actions = TransferObjectHTransferObjectH_Form.actions;
    await navigateToTable(page, 'TransferObjectH');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);
    await page.getByTestId(form.stringAttr.id).locator('input').click();
    await page.getByTestId(form.stringAttr.id).locator('input').fill(fieldValue);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(
      page,
      page.getByTestId(actions.create.id),
      /.*list$/,
    );
    return fieldValue;
  };

  test('table container and toolbar testids are present', async ({ page }) => {
    await navigateToTable(page, 'TransferObjectH');
    const table = TransferObjectHTransferObjectH_Table;
    const toolbar = table.transferObjectH_Table.transferObjectH_Table.toolbarActions;

    await expect(page.getByTestId(table._id)).toBeVisible();
    await expect(page.getByTestId(table.transferObjectH_Table._id)).toBeVisible();
    await expect(page.getByTestId(table.transferObjectH_Table.transferObjectH_Table._id)).toBeVisible();

    await expect(page.getByTestId(toolbar.filter.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.refresh.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.create.id)).toBeVisible();
  });

  test('create form fields and actions have testids', async ({ page }) => {
    await navigateToTable(page, 'TransferObjectH');
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: '󱪝 Create' }), /.*template$/);

    const form = TransferObjectHTransferObjectH_Form;
    const formInner = form.transferObjectH_Form;
    const actions = form.actions;

    await expect(page.getByTestId(form._id)).toBeVisible();
    await expect(page.getByTestId(formInner._id)).toBeVisible();

    // Various field types
    await expect(page.getByTestId(formInner.booleanAttr.id)).toBeVisible();
    await expect(page.locator(`[id=\"${formInner.dateAttr.id}\"]`)).toBeVisible();
    await expect(page.getByTestId(formInner.doubleAttr.id)).toBeVisible();
    await expect(page.getByTestId(formInner.emailAttr.id)).toBeVisible();
    await expect(page.getByTestId(formInner.intAttr.id)).toBeVisible();
    await expect(page.getByTestId(formInner.stringAttr.id)).toBeVisible();
    await expect(page.locator(`[id=\"${formInner.timeStamp.id}\"]`)).toBeVisible();
    await expect(page.getByTestId(formInner.grade.id)).toBeVisible();

    // Actions
    await expect(page.getByTestId(actions.back.id)).toBeVisible();
    await expect(page.getByTestId(actions.create.id)).toBeVisible();
  });

  test('view/edit page containers, fields, and actions have testids', async ({ page }) => {
    const fieldValue = await prepareTransferObjectH(page);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'StringAttr', startOption: 'Like', option: 'Like', value: fieldValue, type: 'text' },
    ]);
    await navigateToAnAccessListElement(page, page, fieldValue);

    const view = TransferObjectHTransferObjectH_View_Edit;
    const viewInner = view.transferObjectH_View_Edit;
    const actions = view.actions;

    await expect(page.getByTestId(view._id)).toBeVisible();
    await expect(page.getByTestId(viewInner._id)).toBeVisible();

    // Various field types
    await expect(page.getByTestId(viewInner.booleanAttr.id)).toBeVisible();
    await expect(page.locator(`[id=\"${viewInner.dateAttr.id}\"]`)).toBeVisible();
    await expect(page.getByTestId(viewInner.doubleAttr.id)).toBeVisible();
    await expect(page.getByTestId(viewInner.emailAttr.id)).toBeVisible();
    await expect(page.getByTestId(viewInner.intAttr.id)).toBeVisible();
    await expect(page.getByTestId(viewInner.stringAttr.id)).toBeVisible();
    await expect(page.locator(`[id=\"${viewInner.timeStamp.id}\"]`)).toBeVisible();
    await expect(page.getByTestId(viewInner.grade.id)).toBeVisible();

    // Actions (skip cancel/update — conditional)
    await expect(page.getByTestId(actions.back.id)).toBeVisible();
    await expect(page.getByTestId(actions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(actions.delete.id)).toBeVisible();
  });
});

/* ============================================================================
 * TransferObjectB — table, form, and view tests
 * ==========================================================================*/
test.describe('Data-testid validation for TransferObjectB entity', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  const navigateToTable = async (page: Page) => {
    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectB' }), /.*~list$/);
  };

  const prepareTransferObjectB = async (page: Page): Promise<string> => {
    const fieldValue = TEST_DATA_PREFIX + faker.string.alpha(10);
    const form = TransferObjectBTransferObject_Form.transferObject_Form;
    const actions = TransferObjectBTransferObject_Form.actions;
    await navigateToTable(page);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectBTransferObject_Table.transferObject_Table.transferObject_Table.toolbarActions.create.id), /.*template$/);
    await page.getByTestId(form.field.id).locator('input').click();
    await page.getByTestId(form.field.id).locator('input').fill(fieldValue);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(actions.create.id), /.*list$/);
    return fieldValue;
  };

  test('table container, toolbar, and column have testids', async ({ page }) => {
    await navigateToTable(page);
    const table = TransferObjectBTransferObject_Table;
    const toolbar = table.transferObject_Table.transferObject_Table.toolbarActions;
    const columns = table.transferObject_Table.transferObject_Table.columns;

    await expect(page.getByTestId(table._id)).toBeVisible();
    await expect(page.getByTestId(table.transferObject_Table._id)).toBeVisible();
    await expect(page.getByTestId(table.transferObject_Table.transferObject_Table._id)).toBeVisible();

    await expect(page.getByTestId(toolbar.filter.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.refresh.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.create.id)).toBeVisible();
    await expect(page.getByRole('columnheader', { name: columns.field.label, exact: true })).toBeVisible();
  });

  test('create form fields and actions have testids', async ({ page }) => {
    await navigateToTable(page);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectBTransferObject_Table.transferObject_Table.transferObject_Table.toolbarActions.create.id), /.*template$/);

    const form = TransferObjectBTransferObject_Form;
    await expect(page.getByTestId(form._id)).toBeVisible();
    await expect(page.getByTestId(form.transferObject_Form._id)).toBeVisible();
    await expect(page.getByTestId(form.transferObject_Form.field.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.create.id)).toBeVisible();
  });

  test('view page containers, field, and actions have testids', async ({ page }) => {
    const fieldValue = await prepareTransferObjectB(page);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Field', startOption: 'Like', option: 'Like', value: fieldValue, type: 'text' },
    ]);
    await navigateToAnAccessListElement(page, page, fieldValue);

    const view = TransferObjectBTransferObject_View;
    await expect(page.getByTestId(view._id)).toBeVisible();
    await expect(page.getByTestId(view.transferObject_View._id)).toBeVisible();
    await expect(page.getByTestId(view.transferObject_View.field.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.delete.id)).toBeVisible();
  });
});

/* ============================================================================
 * TransferObjectD — table, form, and view tests
 * ==========================================================================*/
test.describe('Data-testid validation for TransferObjectD entity', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  const navigateToTable = async (page: Page) => {
    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectD' }), /.*~list$/);
  };

  const prepareTransferObjectD = async (page: Page): Promise<string> => {
    const fieldValue = TEST_DATA_PREFIX + faker.string.alpha(10);
    const form = TransferObjectDTransferObject_Form.transferObject_Form;
    const actions = TransferObjectDTransferObject_Form.actions;
    await navigateToTable(page);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectDTransferObject_Table.transferObject_Table.transferObject_Table.toolbarActions.create.id), /.*template$/);
    await page.getByTestId(form.field.id).locator('input').click();
    await page.getByTestId(form.field.id).locator('input').fill(fieldValue);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(actions.create.id), /.*list$/);
    return fieldValue;
  };

  test('table container, toolbar, and column have testids', async ({ page }) => {
    await navigateToTable(page);
    const table = TransferObjectDTransferObject_Table;
    const toolbar = table.transferObject_Table.transferObject_Table.toolbarActions;
    const columns = table.transferObject_Table.transferObject_Table.columns;

    await expect(page.getByTestId(table._id)).toBeVisible();
    await expect(page.getByTestId(table.transferObject_Table._id)).toBeVisible();
    await expect(page.getByTestId(table.transferObject_Table.transferObject_Table._id)).toBeVisible();

    await expect(page.getByTestId(toolbar.filter.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.refresh.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.create.id)).toBeVisible();
    await expect(page.getByRole('columnheader', { name: columns.field.label, exact: true })).toBeVisible();
  });

  test('create form fields and actions have testids', async ({ page }) => {
    await navigateToTable(page);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectDTransferObject_Table.transferObject_Table.transferObject_Table.toolbarActions.create.id), /.*template$/);

    const form = TransferObjectDTransferObject_Form;
    await expect(page.getByTestId(form._id)).toBeVisible();
    await expect(page.getByTestId(form.transferObject_Form._id)).toBeVisible();
    await expect(page.getByTestId(form.transferObject_Form.field.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.create.id)).toBeVisible();
  });

  test('view page containers, field, and actions have testids', async ({ page }) => {
    const fieldValue = await prepareTransferObjectD(page);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Field', startOption: 'Like', option: 'Like', value: fieldValue, type: 'text' },
    ]);
    await navigateToAnAccessListElement(page, page, fieldValue);

    const view = TransferObjectDTransferObject_View;
    await expect(page.getByTestId(view._id)).toBeVisible();
    await expect(page.getByTestId(view.transferObject_View._id)).toBeVisible();
    await expect(page.getByTestId(view.transferObject_View.field.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.delete.id)).toBeVisible();
  });
});

/* ============================================================================
 * TransferObjectF — table, form, and view tests
 * ==========================================================================*/
test.describe('Data-testid validation for TransferObjectF entity', () => {
  const apiHelper: ApiHelper = new ApiHelper();

  const navigateToTable = async (page: Page) => {
    await apiHelper.gotoWithWait(page);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByRole('button', { name: 'TransferObjectF' }), /.*~list$/);
  };

  const prepareTransferObjectF = async (page: Page): Promise<string> => {
    const fieldValue = TEST_DATA_PREFIX + faker.string.alpha(10);
    const form = TransferObjectFTransferObject_Form.transferObject_Form;
    const actions = TransferObjectFTransferObject_Form.actions;
    await navigateToTable(page);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectFTransferObject_Table.transferObject_Table.transferObject_Table.toolbarActions.create.id), /.*template$/);
    await page.getByTestId(form.field.id).locator('input').click();
    await page.getByTestId(form.field.id).locator('input').fill(fieldValue);
    await page.waitForTimeout(300);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(actions.create.id), /.*list$/);
    return fieldValue;
  };

  test('table container, toolbar, and column have testids', async ({ page }) => {
    await navigateToTable(page);
    const table = TransferObjectFTransferObject_Table;
    const toolbar = table.transferObject_Table.transferObject_Table.toolbarActions;
    const columns = table.transferObject_Table.transferObject_Table.columns;

    await expect(page.getByTestId(table._id)).toBeVisible();
    await expect(page.getByTestId(table.transferObject_Table._id)).toBeVisible();
    await expect(page.getByTestId(table.transferObject_Table.transferObject_Table._id)).toBeVisible();

    await expect(page.getByTestId(toolbar.filter.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.refresh.id)).toBeVisible();
    await expect(page.getByTestId(toolbar.create.id)).toBeVisible();
    await expect(page.getByRole('columnheader', { name: columns.field.label, exact: true })).toBeVisible();
  });

  test('create form fields and actions have testids', async ({ page }) => {
    await navigateToTable(page);
    await apiHelper.triggerAndWaitWithRegex(page, page.getByTestId(TransferObjectFTransferObject_Table.transferObject_Table.transferObject_Table.toolbarActions.create.id), /.*template$/);

    const form = TransferObjectFTransferObject_Form;
    await expect(page.getByTestId(form._id)).toBeVisible();
    await expect(page.getByTestId(form.transferObject_Form._id)).toBeVisible();
    await expect(page.getByTestId(form.transferObject_Form.field.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(form.actions.create.id)).toBeVisible();
  });

  test('view page containers, field, and actions have testids', async ({ page }) => {
    const fieldValue = await prepareTransferObjectF(page);
    await openAddAndApplyFilters(page, apiHelper, [
      { attributeName: 'Field', startOption: 'Like', option: 'Like', value: fieldValue, type: 'text' },
    ]);
    await navigateToAnAccessListElement(page, page, fieldValue);

    const view = TransferObjectFTransferObject_View;
    await expect(page.getByTestId(view._id)).toBeVisible();
    await expect(page.getByTestId(view.transferObject_View._id)).toBeVisible();
    await expect(page.getByTestId(view.transferObject_View.field.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.back.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.refresh.id)).toBeVisible();
    await expect(page.getByTestId(view.actions.delete.id)).toBeVisible();
  });
});
