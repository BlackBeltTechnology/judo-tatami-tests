//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.tables.?[!pageContainer.layoutType.original]
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: TestTransientFields::Actor

part of actor.ui.pages.actor.campaigns.view;

class TestTransientFieldsActorCampaignsViewFutureRequestsDesktopTable implements JudoTableDataInfo {
  const TestTransientFieldsActorCampaignsViewFutureRequestsDesktopTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Effective Date'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Comment'),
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
        return (a, b) => a.effectiveDate.compareTo(b.effectiveDate);
      } else {
        return (a, b) => b.effectiveDate.compareTo(a.effectiveDate);
      }
    }
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) => a.comment.compareTo(b.comment);
      } else {
        return (a, b) => b.comment.compareTo(a.comment);
      }
    }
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
            SHOW_TABLE_ROW_ACTIONS
                ? (targetConfirmationRequest?.internal__updatable == true && navigateToEditPageAction != null
                    ? DataCell(
                        Icon(
                          Icons.edit,
                          color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                        ),
                        onTap: disabled ? null : () => navigateToEditPageAction(targetConfirmationRequest),
                      )
                    : DataCell(
                        Text(''),
                      ))
                : DataCell(Text('')),
            targetConfirmationRequest?.internal__deletable == true && deleteAction != null
                ? DataCell(
                    Icon(
                      Icons.delete_forever,
                      color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                    ),
                    onTap: disabled ? null : () => deleteAction(targetConfirmationRequest),
                  )
                : DataCell(
                    Text(''),
                  ),
          ],
        );
  }
}
