//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #dialogFactoryExpressionForTables(#application.tables)
// Path expression: #dialogTablePath(#self.pageDefinition,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/dialog_tabledatainfo.dart.hbs
// Application: TestTransientFields::Actor

part of actor.ui.pages.actor.campaigns.create;

class ActorCampaignsCreateConfirmationRequestsDialogTable implements JudoTableDataInfo {
  const ActorCampaignsCreateConfirmationRequestsDialogTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'Effective Date')),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'Comment')),
        onSort: onSort,
      ),
    ];
  }

  @override
  String getColumnFieldByIndex(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      return 'effectiveDate';
    }
    if (columnIndex == 1) {
      return 'comment';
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
    return (targetConfirmationRequest) => DataRow(
          cells: [
            DataCell(
              targetConfirmationRequest?.effectiveDate != null
                  ? Text(
                      DateFormat('yyyy-MM-dd').format(targetConfirmationRequest.effectiveDate),
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).colorScheme.background,
                    )),
            ),
            DataCell(
              targetConfirmationRequest?.comment != null
                  ? Text(
                      targetConfirmationRequest?.comment != null ? targetConfirmationRequest.comment.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).colorScheme.background,
                    )),
            ),
          ],
        );
  }
}
