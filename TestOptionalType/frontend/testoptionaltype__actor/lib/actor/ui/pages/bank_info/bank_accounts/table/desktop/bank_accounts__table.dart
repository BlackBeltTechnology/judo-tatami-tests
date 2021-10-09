//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.tables.?[!pageContainer.layoutType.original]
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.bank_info.bank_accounts.table;

class TestOptionalTypeBankInfoBankAccountsTableTableDesktopTable implements JudoTableDataInfo {
  const TestOptionalTypeBankInfoBankAccountsTableTableDesktopTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'credit'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'number'),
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
          AppLocalizations.of(context).lookUpValue(context, 'deposit'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'balance'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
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
      DataColumn(label: Text("")),
    ];
  }

  @override
  Comparator getSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) => a.number.compareTo(b.number);
      } else {
        return (a, b) => b.number.compareTo(a.number);
      }
    }
    if (columnIndex == 2) {
      if (asc) {
        return (a, b) => a.withdrawal.compareTo(b.withdrawal);
      } else {
        return (a, b) => b.withdrawal.compareTo(a.withdrawal);
      }
    }
    if (columnIndex == 3) {
      if (asc) {
        return (a, b) => a.deposit.compareTo(b.deposit);
      } else {
        return (a, b) => b.deposit.compareTo(a.deposit);
      }
    }
    if (columnIndex == 4) {
      if (asc) {
        return (a, b) => a.balance.compareTo(b.balance);
      } else {
        return (a, b) => b.balance.compareTo(a.balance);
      }
    }
    if (columnIndex == 5) {
      if (asc) {
        return (a, b) => a.bankName.compareTo(b.bankName);
      } else {
        return (a, b) => b.bankName.compareTo(a.bankName);
      }
    }
  }

  @override
  String getColumnFieldByIndex(int columnIndex, bool asc) {
    if (columnIndex == 1) {
      return 'number';
    }
    if (columnIndex == 2) {
      return 'withdrawal';
    }
    if (columnIndex == 3) {
      return 'deposit';
    }
    if (columnIndex == 4) {
      return 'balance';
    }
    if (columnIndex == 5) {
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
    return (targetBankAccountInfo) => DataRow(
          cells: [
            DataCell(
              Center(
                  child: Theme(
                      data: JudoComponentCustomizer.get().getBooleanColorTheme(Theme.of(context), targetBankAccountInfo?.credit),
                      child: Icon(
                        targetBankAccountInfo?.credit != null ? (targetBankAccountInfo?.credit ? Icons.check_circle : Icons.cancel) : Icons.block,
                      ))),
            ),
            DataCell(
              targetBankAccountInfo?.number != null
                  ? Text(
                      targetBankAccountInfo?.number != null ? targetBankAccountInfo.number.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetBankAccountInfo?.withdrawal != null
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        targetBankAccountInfo?.withdrawal != null ? targetBankAccountInfo.withdrawal.toString() : '',
                      ))
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetBankAccountInfo?.deposit != null
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        targetBankAccountInfo?.deposit != null ? targetBankAccountInfo.deposit.toString() : '',
                      ))
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetBankAccountInfo?.balance != null
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        targetBankAccountInfo?.balance != null ? targetBankAccountInfo.balance.toString() : '',
                      ))
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetBankAccountInfo?.bankName != null
                  ? Text(
                      targetBankAccountInfo?.bankName != null ? targetBankAccountInfo.bankName.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            SHOW_TABLE_ROW_ACTIONS
                ? (targetBankAccountInfo?.internal__updatable == true && navigateToEditPageAction != null
                    ? DataCell(
                        Icon(
                          Icons.edit,
                          color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                        ),
                        onTap: disabled ? null : () => navigateToEditPageAction(targetBankAccountInfo),
                      )
                    : DataCell(
                        Text(''),
                      ))
                : DataCell(Text('')),
            targetBankAccountInfo?.internal__deletable == true && deleteAction != null
                ? DataCell(
                    Icon(
                      Icons.delete_forever,
                      color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                    ),
                    onTap: disabled ? null : () => deleteAction(targetBankAccountInfo),
                  )
                : DataCell(
                    Text(''),
                  ),
            DataCell(
              Icon(
                Icons.link_off,
                color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
              ),
              onTap: disabled ? null : () => removeAction(targetBankAccountInfo),
            ),
          ],
        );
  }
}
