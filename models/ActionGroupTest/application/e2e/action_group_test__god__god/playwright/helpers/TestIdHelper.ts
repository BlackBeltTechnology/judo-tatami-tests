import type { Locator, Page } from "@playwright/test";
import {
  getButtonGroupTestId,
  getButtonTestId,
  getCellTestId,
  getColumnHeaderTestId,
  getDialogCancelTestId,
  getDialogConfirmTestId,
  getDialogTestId,
  getFilterPanelTestId,
  getFilterColumnInputTestId,
  getFilterOperatorInputTestId,
  getFilterOperatorOptionTestId,
  getFilterRowTestId,
  getFilterValueInputTestId,
  getEnumOptionTestId,
  getFieldButtonTestId,
  getFieldRoleTestId,
  getFieldTestId,
  getNavItemTestId,
  getOptionTestId,
  getRowActionTestId,
  getRowTestId,
  getSelectionCellTestId,
  getTabTestId,
  getTableTestId,
  resolveTransferId,
  type TestIdElement,
  type TransferData,
} from "@judo/test-ids";

type Button = Parameters<typeof getButtonTestId>[0];
type GeneratedButton = { id: string; actionType?: string };
type ButtonInput = Button | GeneratedButton;

function required(value: string, label: string): string {
  if (!value) {
    throw new Error(`${label} must not be empty`);
  }
  return value;
}

function element(id: string): TestIdElement {
  const identity = required(id, "model element ID");
  // VisualElementIds exports xmi:id paths; the runtime renders their sourceId.
  const sourceId = identity.match(/\/\(esm\/([^/]+)\)\//)?.[1];
  return sourceId ? { sourceId } : { "xmi:id": identity };
}

function tableId(id: string): string {
  const table = element(id);
  return required(table.sourceId ?? table["xmi:id"] ?? "", "table ID");
}

function button(button: ButtonInput, generatedActionType?: string): Button {
  if ("id" in button && !("sourceId" in button) && !("xmi:id" in button)) {
    return {
      "xmi:id": required(button.id, "button ID"),
      actionDefinition: {
        "@type": required(
          generatedActionType ?? button.actionType ?? "",
          "button action type",
        ),
      },
    } as Button;
  }

  required(button.sourceId ?? button["xmi:id"] ?? "", "button ID");
  return button;
}

export const testIds = {
  field: (fieldId: string) => getFieldTestId(element(fieldId)),
  input: (fieldId: string) => getFieldRoleTestId(element(fieldId), "input"),
  fieldRole: (fieldId: string, ...roles: string[]) =>
    getFieldRoleTestId(
      element(fieldId),
      ...roles.map((role) => required(role, "field role")),
    ),
  /**
   * A modeled button group. The group is a layout container, so it carries the
   * descriptor's `_id` rather than a button id, and the runtime renders its
   * members inside a dropdown whose trigger is `<group>::dropdown`.
   */
  buttonGroup: (groupId: string) =>
    getButtonGroupTestId({
      "xmi:id": required(groupId, "button group ID"),
    } as Parameters<typeof getButtonGroupTestId>[0]),
  buttonGroupDropdown: (groupId: string) =>
    `${getButtonGroupTestId({ "xmi:id": required(groupId, "button group ID") } as Parameters<typeof getButtonGroupTestId>[0])}::dropdown`,
  button: (modelButton: ButtonInput, generatedActionType?: string) =>
    getButtonTestId(button(modelButton, generatedActionType)),
  fieldButton: (
    fieldId: string,
    modelButton: ButtonInput,
    generatedActionType?: string,
  ) =>
    getFieldButtonTestId(
      element(fieldId),
      button(modelButton, generatedActionType),
    ),
  navigation: (itemId: string, parentPath?: string) =>
    getNavItemTestId(
      { "xmi:id": required(itemId, "navigation ID"), name: itemId },
      parentPath,
    ),
  dialog: (dialogId: string) =>
    getDialogTestId(required(dialogId, "dialog ID")),
  dialogConfirm: (dialogId: string) =>
    getDialogConfirmTestId(required(dialogId, "dialog ID")),
  dialogCancel: (dialogId: string) =>
    getDialogCancelTestId(required(dialogId, "dialog ID")),
  option: (inputId: string, option: TransferData, index: number) => {
    if (!resolveTransferId(option, index)) {
      throw new Error("option requires a transfer identity");
    }
    return getOptionTestId(required(inputId, "input ID"), option, index);
  },
  // An enumeration member value is itself a stable identity, so an enum option
  // is addressed by that value and never by a positional fallback.
  enumOption: (fieldId: string, value: string) =>
    getEnumOptionTestId(getFieldTestId(element(fieldId)), value),
  tab: (controllerId: string, tabId: string, index: number) =>
    getTabTestId(
      required(controllerId, "tab controller ID"),
      element(tabId),
      index,
    ),
  table: (modelTableId: string) => getTableTestId(element(modelTableId)),
  row: (modelTableId: string, transfer: TransferData, index?: number) => {
    if (!resolveTransferId(transfer, index)) {
      throw new Error("table row requires a transfer identity");
    }
    return getRowTestId(tableId(modelTableId), transfer, index);
  },
  rowAction: (
    modelTableId: string,
    transfer: TransferData,
    action: string,
    index?: number,
  ) => {
    if (!resolveTransferId(transfer, index)) {
      throw new Error("table row action requires a transfer identity");
    }
    return getRowActionTestId(
      tableId(modelTableId),
      transfer,
      required(action, "action ID"),
      index,
    );
  },
  cell: (
    modelTableId: string,
    transfer: TransferData,
    column: string,
    index?: number,
  ) => {
    if (!resolveTransferId(transfer, index)) {
      throw new Error("table cell requires a transfer identity");
    }
    return getCellTestId(
      tableId(modelTableId),
      transfer,
      required(column, "column ID"),
      index,
    );
  },
  selection: (modelTableId: string, transfer: TransferData, index?: number) => {
    if (!resolveTransferId(transfer, index)) {
      throw new Error("table selection requires a transfer identity");
    }
    return getSelectionCellTestId(tableId(modelTableId), transfer, index);
  },
  filterPanel: (modelTableId: string) =>
    getFilterPanelTestId(tableId(modelTableId)),
  /** Canonical option for one modeled column in the filter panel's add menu. */
  filterColumn: (modelTableId: string, attributeName?: string) => {
    const menu = getFilterColumnInputTestId(tableId(modelTableId));
    return attributeName ? `${menu}::${attributeName}` : menu;
  },
  /**
   * Canonical identity of one filter row. Several rows may filter the same
   * attribute, so the row index — not the attribute — disambiguates them.
   */
  filterRow: (modelTableId: string, index = 0) =>
    getFilterRowTestId(tableId(modelTableId), index),
  filterOperator: (modelTableId: string, index = 0) =>
    getFilterOperatorInputTestId(tableId(modelTableId), index),
  /**
   * One operator option of a filter row, named by the backend operator
   * (`like`, `notEqual`, `matches`, …) rather than its translated label, which
   * differs per engine and per locale.
   */
  filterOperatorOption: (
    modelTableId: string,
    index: number,
    operation: string,
  ) =>
    getFilterOperatorOptionTestId(
      tableId(modelTableId),
      index,
      required(operation, "filter operation"),
    ),
  filterValue: (modelTableId: string, index = 0) =>
    getFilterValueInputTestId(tableId(modelTableId), index),
  filterRemove: (modelTableId: string, index = 0) =>
    `${getFilterRowTestId(tableId(modelTableId), index)}::remove`,
  /** The panel's add-a-row control. */
  filterAdd: (modelTableId: string) =>
    `${getFilterPanelTestId(tableId(modelTableId))}::add`,
  /**
   * The panel's commit and dismiss controls. The panel is a modal dialog that
   * commits on confirm, so a spec closes it by its own control rather than by
   * a click-away or Escape gesture that would also dismiss a host dialog.
   */
  filterConfirm: (modelTableId: string) =>
    `${getFilterPanelTestId(tableId(modelTableId))}::confirm`,
  filterCancel: (modelTableId: string) =>
    `${getFilterPanelTestId(tableId(modelTableId))}::cancel`,
  /**
   * A column header — the sort handle. Clicking it cycles the sort direction on
   * the runtime grid; without this role a spec would depend on MUI's
   * `.MuiDataGrid-columnHeaderTitle` implementation detail.
   */
  columnHeader: (modelTableId: string, attributeName: string) =>
    getColumnHeaderTestId(
      tableId(modelTableId),
      required(attributeName, "column name"),
    ),
};

export const byTestId = (page: Page, testId: string): Locator =>
  page.getByTestId(required(testId, "test ID"));
