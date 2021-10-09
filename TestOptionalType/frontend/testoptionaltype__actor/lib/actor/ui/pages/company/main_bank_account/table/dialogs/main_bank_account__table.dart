//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #dialogFactoryExpressionForTables(#application.tables)
// Path expression: #dialogTablePath(#self.pageDefinition,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/dialog_tabledatainfo.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.company.main_bank_account.table;

class CompanyMainBankAccountTableDialogTable implements JudoTableDataInfo {
  const CompanyMainBankAccountTableDialogTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'number')),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'deposit')),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'withdrawal')),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'credit')),
      ),
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'bankName')),
        onSort: onSort,
      ),
    ];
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
          ],
        );
  }
}
