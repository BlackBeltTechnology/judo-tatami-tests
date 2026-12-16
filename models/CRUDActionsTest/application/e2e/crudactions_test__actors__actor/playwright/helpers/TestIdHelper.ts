import type { Locator, Page } from '@playwright/test';
import {
  getButtonGroupDropdownTestId,
  getButtonGroupTestId,
  getButtonTestId,
  getCellTestId,
  getCellTestIdFromId,
  getColumnHeaderTestId,
  getDialogCancelTestId,
  getDialogCloseTestId,
  getDialogConfirmTestId,
  getDialogContentTestId,
  getDialogTestId,
  getFilterPanelTestId,
  getFilterPanelRoleTestId,
  getFilterColumnInputTestId,
  getFilterColumnOptionTestId,
  getFilterOperatorInputTestId,
  getFilterOperatorOptionTestId,
  getFilterRowRemoveTestId,
  getFilterRowTestId,
  getFilterValueInputTestId,
  getFilterValueOptionTestId,
  getEnumOptionTestId,
  getFieldButtonTestId,
  getFieldRoleTestId,
  getFieldTestId,
  getNavItemTestId,
  getOptionTestId,
  getRowActionTestId,
  getRowActionTestIdFromId,
  getRowTestId,
  getRowTestIdFromId,
  getSelectionCellTestId,
  getTabTestId,
  getTableGridTestId,
  getTableLoadingTestId,
  getTablePaginationNextTestId,
  getTablePaginationPageSizeOptionTestId,
  getTablePaginationPageSizeTestId,
  getTablePaginationPreviousTestId,
  getTableTestId,
  resolveTransferId,
  type TestIdElement,
  type TransferData
} from '@judo/test-ids';

type Button = Parameters<typeof getButtonTestId>[0];
type GeneratedButton = { id: string; actionType?: string };
type FilterPanelRole = Parameters<typeof getFilterPanelRoleTestId>[1];

/**
 * A row found on the page: its table and the identity the row renders. A spec
 * that locates a row by a visible value keeps this pair and builds the row's
 * own test IDs from it with `rowOf`, `cellOf`, `rowActionOf` and `selectionOf`.
 */
export type RowId = { tableId: string; id: string };
type ButtonInput = Button | GeneratedButton;

function required(value: string, label: string): string {
  if (!value) {
    throw new Error(`${label} must not be empty`);
  }
  return value;
}

function element(id: string): TestIdElement {
  const identity = required(id, 'model element ID');
  // VisualElementIds exports xmi:id paths; the runtime renders their sourceId.
  const sourceId = identity.match(/\/\(esm\/([^/]+)\)\//)?.[1];
  return sourceId ? { sourceId } : { 'xmi:id': identity };
}

function tableId(id: string): string {
  const table = element(id);
  return required(table.sourceId ?? table['xmi:id'] ?? '', 'table ID');
}

function isGeneratedButton(input: ButtonInput): input is GeneratedButton {
  return 'id' in input && !('sourceId' in input) && !('xmi:id' in input);
}

function button(input: ButtonInput, generatedActionType?: string): Button {
  if (isGeneratedButton(input)) {
    return {
      'xmi:id': required(input.id, 'button ID'),
      actionDefinition: { '@type': required(generatedActionType ?? input.actionType ?? '', 'button action type') }
    };
  }

  required(input.sourceId ?? input['xmi:id'] ?? '', 'button ID');
  return input;
}

export const testIds = {
  field: (fieldId: string) => getFieldTestId(element(fieldId)),
  input: (fieldId: string) => getFieldRoleTestId(element(fieldId), 'input'),
  fieldRole: (fieldId: string, ...roles: string[]) =>
    getFieldRoleTestId(element(fieldId), ...roles.map(role => required(role, 'field role'))),
  /**
   * A modeled button group: a layout container, so it carries the descriptor's `_id`, not a button id.
   * The runtime renders its members in a dropdown opened by `<group>::dropdown`.
   */
  buttonGroup: (groupId: string) => getButtonGroupTestId({ 'xmi:id': required(groupId, 'button group ID') }),
  buttonGroupDropdown: (groupId: string) =>
    getButtonGroupDropdownTestId({ 'xmi:id': required(groupId, 'button group ID') }),
  button: (modelButton: ButtonInput, generatedActionType?: string) =>
    getButtonTestId(button(modelButton, generatedActionType)),
  fieldButton: (fieldId: string, modelButton: ButtonInput, generatedActionType?: string) =>
    getFieldButtonTestId(element(fieldId), button(modelButton, generatedActionType)),
  navigation: (itemId: string, parentPath?: string) =>
    getNavItemTestId({ 'xmi:id': required(itemId, 'navigation ID'), name: itemId }, parentPath),
  dialog: (dialogId: string) => getDialogTestId(required(dialogId, 'dialog ID')),
  dialogConfirm: (dialogId: string) => getDialogConfirmTestId(required(dialogId, 'dialog ID')),
  dialogCancel: (dialogId: string) => getDialogCancelTestId(required(dialogId, 'dialog ID')),
  dialogContent: (dialogId: string) => getDialogContentTestId(required(dialogId, 'dialog ID')),
  dialogClose: (dialogId: string) => getDialogCloseTestId(required(dialogId, 'dialog ID')),
  option: (inputId: string, option: TransferData, index: number) => {
    if (!resolveTransferId(option, index)) {
      throw new Error('option requires a transfer identity');
    }
    return getOptionTestId(required(inputId, 'input ID'), option, index);
  },
  // An enumeration member value is itself a stable identity, so an enum option
  // is addressed by that value and never by a positional fallback.
  enumOption: (fieldId: string, value: string) =>
    getEnumOptionTestId(getFieldTestId(element(fieldId)), value),
  tab: (controllerId: string, tabId: string, index: number) =>
    getTabTestId(required(controllerId, 'tab controller ID'), element(tabId), index),
  table: (modelTableId: string) => getTableTestId(element(modelTableId)),
  tableGrid: (modelTableId: string) => getTableGridTestId(tableId(modelTableId)),
  tableLoading: (modelTableId: string) => getTableLoadingTestId(tableId(modelTableId)),
  paginationNext: (modelTableId: string) => getTablePaginationNextTestId(tableId(modelTableId)),
  paginationPrevious: (modelTableId: string) => getTablePaginationPreviousTestId(tableId(modelTableId)),
  paginationPageSize: (modelTableId: string) => getTablePaginationPageSizeTestId(tableId(modelTableId)),
  paginationPageSizeOption: (modelTableId: string, size: number) =>
    getTablePaginationPageSizeOptionTestId(tableId(modelTableId), size),
  /** The `RowId` of a row identity rendered in a modeled table. */
  rowId: (modelTableId: string, id: string): RowId => ({
    tableId: tableId(modelTableId),
    id: required(id, 'row identity')
  }),
  rowOf: (row: RowId) => getRowTestIdFromId(row.tableId, row.id),
  cellOf: (row: RowId, column: string) =>
    getCellTestIdFromId(row.tableId, row.id, required(column, 'column ID')),
  rowActionOf: (row: RowId, action: string) =>
    getRowActionTestIdFromId(row.tableId, row.id, required(action, 'action ID')),
  selectionOf: (row: RowId) => getSelectionCellTestId(row.tableId, { __identifier: row.id }),
  row: (modelTableId: string, transfer: TransferData, index?: number) => {
    if (!resolveTransferId(transfer, index)) {
      throw new Error('table row requires a transfer identity');
    }
    return getRowTestId(tableId(modelTableId), transfer, index);
  },
  rowAction: (modelTableId: string, transfer: TransferData, action: string, index?: number) => {
    if (!resolveTransferId(transfer, index)) {
      throw new Error('table row action requires a transfer identity');
    }
    return getRowActionTestId(
      tableId(modelTableId),
      transfer,
      required(action, 'action ID'),
      index
    );
  },
  cell: (modelTableId: string, transfer: TransferData, column: string, index?: number) => {
    if (!resolveTransferId(transfer, index)) {
      throw new Error('table cell requires a transfer identity');
    }
    return getCellTestId(
      tableId(modelTableId),
      transfer,
      required(column, 'column ID'),
      index
    );
  },
  selection: (modelTableId: string, transfer: TransferData, index?: number) => {
    if (!resolveTransferId(transfer, index)) {
      throw new Error('table selection requires a transfer identity');
    }
    return getSelectionCellTestId(tableId(modelTableId), transfer, index);
  },
  filterPanel: (modelTableId: string) => getFilterPanelTestId(tableId(modelTableId)),
  /** Canonical option for one modeled column in the filter panel's add menu. */
  filterColumn: (modelTableId: string, attributeName?: string) =>
    attributeName
      ? getFilterColumnOptionTestId(tableId(modelTableId), attributeName)
      : getFilterColumnInputTestId(tableId(modelTableId)),
  /**
   * Canonical identity of one filter row. Several rows may filter the same
   * attribute, so the row index — not the attribute — disambiguates them.
   */
  filterRow: (modelTableId: string, index = 0) => getFilterRowTestId(tableId(modelTableId), index),
  filterOperator: (modelTableId: string, index = 0) =>
    getFilterOperatorInputTestId(tableId(modelTableId), index),
  /**
   * One operator option of a filter row, named by the backend operator
   * (`like`, `notEqual`, `matches`, …) rather than its translated label, which
   * differs per engine and per locale.
   */
  filterOperatorOption: (modelTableId: string, index: number, operation: string) =>
    getFilterOperatorOptionTestId(tableId(modelTableId), index, required(operation, 'filter operation')),
  filterValue: (modelTableId: string, index = 0) =>
    getFilterValueInputTestId(tableId(modelTableId), index),
  filterValueOption: (modelTableId: string, index: number, member: string) =>
    getFilterValueOptionTestId(tableId(modelTableId), index, required(member, 'enum member')),
  filterRemove: (modelTableId: string, index = 0) => getFilterRowRemoveTestId(tableId(modelTableId), index),
  /** One control of the panel: `title`, `add`, `confirm` or `cancel`. */
  filterPanelRole: (modelTableId: string, role: FilterPanelRole) =>
    getFilterPanelRoleTestId(tableId(modelTableId), role),
  /** The panel's add-a-row control. */
  filterAdd: (modelTableId: string) => getFilterPanelRoleTestId(tableId(modelTableId), 'add'),
  /**
   * The panel's commit and dismiss controls. The panel is a modal dialog that
   * commits on confirm, so a spec closes it by its own control rather than by
   * a click-away or Escape gesture that would also dismiss a host dialog.
   */
  filterConfirm: (modelTableId: string) => getFilterPanelRoleTestId(tableId(modelTableId), 'confirm'),
  filterCancel: (modelTableId: string) => getFilterPanelRoleTestId(tableId(modelTableId), 'cancel'),
  /**
   * A column header — the sort handle. Clicking it cycles the sort direction on
   * the runtime grid; without this role a spec would depend on MUI's
   * `.MuiDataGrid-columnHeaderTitle` implementation detail.
   */
  columnHeader: (modelTableId: string, attributeName: string) =>
    getColumnHeaderTestId(tableId(modelTableId), required(attributeName, 'column name'))
};

export const byTestId = (root: Page | Locator, testId: string): Locator =>
  root.getByTestId(required(testId, 'test ID'));

/**
 * Stands in for the varying part of a test ID, e.g. a row identity or an option
 * value, in a builder call: `testIds.enumOption(fieldId, ANY)`. Never rendered.
 */
export const ANY = '\u0001';

function aroundAny(pattern: string): { before: string; after: string } {
  const at = pattern.indexOf(ANY);
  if (at < 0 || pattern.indexOf(ANY, at + 1) >= 0) {
    throw new Error(`expected exactly one ANY in ${JSON.stringify(pattern)}`);
  }
  return { before: pattern.slice(0, at), after: pattern.slice(at + ANY.length) };
}

/**
 * `[data-testid]` selector for every test ID a builder makes when `ANY` is
 * replaced, so a spec matches a family of test IDs without restating their
 * grammar: `page.locator(matchingTestIds(testIds.enumOption(fieldId, ANY)))`.
 */
export function matchingTestIds(pattern: string): string {
  const { before, after } = aroundAny(pattern);
  // An empty attribute-selector value matches nothing, so an empty part is left out.
  return [before && `[data-testid^="${before}"]`, after && `[data-testid$="${after}"]`].join('') || '[data-testid]';
}

/** The part of `testId` that stands where `pattern` has `ANY`. */
export function varyingPart(pattern: string, testId: string | null): string {
  const { before, after } = aroundAny(pattern);
  if (!testId?.startsWith(before) || !testId.endsWith(after) || testId.length < before.length + after.length) {
    throw new Error(`${JSON.stringify(testId)} does not match ${JSON.stringify(pattern)}`);
  }
  return testId.slice(before.length, testId.length - after.length);
}
