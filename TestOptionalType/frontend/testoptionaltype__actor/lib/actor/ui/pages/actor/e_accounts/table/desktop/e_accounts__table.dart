//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.tables.?[!pageContainer.layoutType.original]
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.actor.e_accounts.table;

class TestOptionalTypeActorEAccountsTableTableDesktopTable implements JudoTableDataInfo {
  const TestOptionalTypeActorEAccountsTableTableDesktopTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'number'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'deposit'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'withdrawal'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'credit'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'bankName'),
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
        return (a, b) => a.number.compareTo(b.number);
      } else {
        return (a, b) => b.number.compareTo(a.number);
      }
    }
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) => a.deposit.compareTo(b.deposit);
      } else {
        return (a, b) => b.deposit.compareTo(a.deposit);
      }
    }
    if (columnIndex == 2) {
      if (asc) {
        return (a, b) => a.withdrawal.compareTo(b.withdrawal);
      } else {
        return (a, b) => b.withdrawal.compareTo(a.withdrawal);
      }
    }
    if (columnIndex == 4) {
      if (asc) {
        return (a, b) => a.bankName.compareTo(b.bankName);
      } else {
        return (a, b) => b.bankName.compareTo(a.bankName);
      }
    }
  }

  @override
  String getColumnFieldByIndex(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      return 'number';
    }
    if (columnIndex == 1) {
      return 'deposit';
    }
    if (columnIndex == 2) {
      return 'withdrawal';
    }
    if (columnIndex == 4) {
      return 'bankName';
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
    return (targetBankAccount) => DataRow(
          cells: [
            DataCell(
              targetBankAccount?.number != null
                  ? Text(
                      targetBankAccount?.number != null ? targetBankAccount.number.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetBankAccount?.deposit != null
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        targetBankAccount?.deposit != null ? targetBankAccount.deposit.toString() : '',
                      ))
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetBankAccount?.withdrawal != null
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        targetBankAccount?.withdrawal != null ? targetBankAccount.withdrawal.toString() : '',
                      ))
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              Center(
                  child: Theme(
                      data: JudoComponentCustomizer.get().getBooleanColorTheme(Theme.of(context), targetBankAccount?.credit),
                      child: Icon(
                        targetBankAccount?.credit != null ? (targetBankAccount?.credit ? Icons.check_circle : Icons.cancel) : Icons.block,
                      ))),
            ),
            DataCell(
              targetBankAccount?.bankName != null
                  ? Text(
                      targetBankAccount?.bankName != null ? targetBankAccount.bankName.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            SHOW_TABLE_ROW_ACTIONS
                ? (targetBankAccount?.internal__updatable == true && navigateToEditPageAction != null
                    ? DataCell(
                        Icon(
                          Icons.edit,
                          color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                        ),
                        onTap: disabled ? null : () => navigateToEditPageAction(targetBankAccount),
                      )
                    : DataCell(
                        Text(''),
                      ))
                : DataCell(Text('')),
            targetBankAccount?.internal__deletable == true && deleteAction != null
                ? DataCell(
                    Icon(
                      Icons.delete_forever,
                      color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                    ),
                    onTap: disabled ? null : () => deleteAction(targetBankAccount),
                  )
                : DataCell(
                    Text(''),
                  ),
          ],
        );
  }
}
