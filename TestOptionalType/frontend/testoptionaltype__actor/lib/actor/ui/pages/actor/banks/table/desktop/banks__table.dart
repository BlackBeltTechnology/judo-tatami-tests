//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.tables.?[!pageContainer.layoutType.original]
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.actor.banks.table;

class TestOptionalTypeActorBanksTableTableDesktopTable implements JudoTableDataInfo {
  const TestOptionalTypeActorBanksTableTableDesktopTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'name'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'address'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(label: Text("")),
      DataColumn(label: Text("")),
    ];
  }

  @override
  Comparator getSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      if (asc) {
        return (a, b) => a.name.compareTo(b.name);
      } else {
        return (a, b) => b.name.compareTo(a.name);
      }
    }
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) => a.address.compareTo(b.address);
      } else {
        return (a, b) => b.address.compareTo(a.address);
      }
    }
  }

  @override
  String getColumnFieldByIndex(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      return 'name';
    }
    if (columnIndex == 1) {
      return 'address';
    }
  }

  @override
  Function getRow(
      {BuildContext context,
      Function navigateToEditPageAction,
      Function navigateToViewPageAction,
      Function navigateToCreatePageAction,
      Function removeAction,
      Function unsetAction,
      Function deleteAction}) {
    ThemeData theme = Theme.of(context);
    return (targetBankInfo) => DataRow(
          cells: [
            DataCell(
              targetBankInfo?.name != null
                  ? Text(
                      targetBankInfo?.name != null ? targetBankInfo.name.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetBankInfo?.address != null
                  ? Text(
                      targetBankInfo?.address != null ? targetBankInfo.address.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            SHOW_TABLE_ROW_ACTIONS
                ? (targetBankInfo?.internal__updatable == true && navigateToEditPageAction != null
                    ? DataCell(
                        Icon(
                          Icons.edit,
                          color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                        ),
                        onTap: disabled ? null : () => navigateToEditPageAction(targetBankInfo),
                      )
                    : DataCell(
                        Text(''),
                      ))
                : DataCell(Text('')),
            targetBankInfo?.internal__deletable == true && deleteAction != null
                ? DataCell(
                    Icon(
                      Icons.delete_forever,
                      color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                    ),
                    onTap: disabled ? null : () => deleteAction(targetBankInfo),
                  )
                : DataCell(
                    Text(''),
                  ),
          ],
        );
  }
}
