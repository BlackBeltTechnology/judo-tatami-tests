//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: 'lib/'+#path(#application.actor.name)+'/ui/utilities/table_utility.dart'
// Overwrite: true
// Template name: flutter/lib/ui/utilities/table_utility.dart.hbs
// Application: ParameterizedQueryTest::Actor

part of judo.ui.pages.utility;

class TableUtility {
  static Comparator getSortComparator(int columnIndex, bool asc, JudoTableDataInfo dataInfo) {
    switch (dataInfo.getColumnFieldByIndex(columnIndex)) {
      case 'attribute':
        return (a, b) => _getSortComparatorResult(a.attribute, b.attribute, asc);
      default:
        print('Could not find column to sort by: $columnIndex');
        return (a, b) => 0;
    }
  }

  static int _getSortComparatorResult(dynamic a, dynamic b, bool asc) {
    if (a == null && b == null) return 0;
    if (a == null) {
      return asc ? 1 : -1;
    }
    if (b == null) {
      return asc ? -1 : 1;
    }
    if (a is bool && b is bool) {
      return asc ? (a ? 1 : -1) : (a ? -1 : 1);
    }
    return asc ? a.compareTo(b) : b.compareTo(a);
  }

  static Widget getRowActionsWidget(TableConfig tableConfig, List<TableRowAction> rowActions, dynamic element, PageState pageState) {
    if (tableConfig == null || tableConfig.shownRowActions == 0 || rowActions.isEmpty) {
      return Text('');
    }

    if (tableConfig.shownRowActions < 0) {
      return Row(
        children: _getRowActionButtons(rowActions, element, pageState, tableConfig),
      );
    }

    if (tableConfig.shownRowActions == 1) {
      return _getRowActionsPopUpButton(rowActions, element, pageState);
    }

    if (tableConfig.shownRowActions > 1) {
      if (tableConfig.shownRowActions > rowActions.length) {
        return Row(
          children: _getRowActionButtons(rowActions, element, pageState, tableConfig),
        );
      } else {
        return Row(
          children: [
            ..._getRowActionButtons(rowActions.sublist(0, tableConfig.shownRowActions - 1), element, pageState, tableConfig),
            _getRowActionsPopUpButton(rowActions.sublist(tableConfig.shownRowActions - 1), element, pageState)
          ],
        );
      }
    }
  }

  static List<Widget> _getRowActionButtons(List<TableRowAction> rowActions, dynamic element, PageState pageState, TableConfig tableConfig) {
    return rowActions.where((rowAction) => rowAction.hidden == null || !rowAction.hidden(element)).map<Widget>((rowAction) {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: JudoButtonWidget(
            label: tableConfig.showRowActionsLabel || rowAction.icon == null ? rowAction.label : null,
            icon: rowAction.icon,
            disabled: rowAction.action == null || rowAction.disabled(element),
            outlined: false,
            onPressed: () async {
              await rowAction.action(element);
            }),
      );
    }).toList();
  }

  static Widget _getRowActionsPopUpButton(List<TableRowAction> rowActions, dynamic element, PageState pageState) {
    Map<int, JudoMenuItemData> items = {};

    for (int i = 0; i < rowActions.length; i++) {
      items[i] = JudoMenuItemData(
        icon: rowActions[i].icon,
        label: rowActions[i].label,
        disabled: rowActions[i].action == null || (rowActions[i].disabled != null && rowActions[i].disabled(element)),
        hidden: rowActions[i].hidden != null && rowActions[i].hidden(element),
        onSelected: () async => await rowActions[i].action(element),
        value: i,
      );
    }

    return JudoPopupButtonWidget<int>(
      icon: Icon(Icons.more_horiz),
      disabled: pageState.disabledByLoading,
      items: items,
      outlined: true,
    );
  }
}
