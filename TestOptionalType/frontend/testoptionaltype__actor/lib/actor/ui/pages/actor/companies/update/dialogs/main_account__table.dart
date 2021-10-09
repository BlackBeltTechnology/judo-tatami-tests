//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #dialogFactoryExpressionForLinks(#application.links)
// Path expression: #dialogTablePath(#self.pageDefinition,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/dialog_linktabledatainfo.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.actor.companies.update;

class ActorCompaniesUpdateMainAccountDialogTable implements JudoTableDataInfo {
  const ActorCompaniesUpdateMainAccountDialogTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'credit')),
      ),
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'number')),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'withdrawal')),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'deposit')),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'balance')),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'bankName')),
        onSort: onSort,
      ),
    ];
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
          ],
        );
  }
}
