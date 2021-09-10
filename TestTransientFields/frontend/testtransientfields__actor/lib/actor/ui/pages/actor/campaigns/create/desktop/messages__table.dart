//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.tables.?[!pageContainer.layoutType.original]
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: TestTransientFields::Actor

part of actor.ui.pages.actor.campaigns.create;

class TestTransientFieldsActorCampaignsCreateMessagesDesktopTable implements JudoTableDataInfo {
  const TestTransientFieldsActorCampaignsCreateMessagesDesktopTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Message'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Number Of Users'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Effective Date'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Costs'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
    ];
  }

  @override
  Comparator getSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      if (asc) {
        return (a, b) => a.message.compareTo(b.message);
      } else {
        return (a, b) => b.message.compareTo(a.message);
      }
    }
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) => a.numberOfUsers.compareTo(b.numberOfUsers);
      } else {
        return (a, b) => b.numberOfUsers.compareTo(a.numberOfUsers);
      }
    }
    if (columnIndex == 2) {
      if (asc) {
        return (a, b) => a.effectiveDate.compareTo(b.effectiveDate);
      } else {
        return (a, b) => b.effectiveDate.compareTo(a.effectiveDate);
      }
    }
    if (columnIndex == 3) {
      if (asc) {
        return (a, b) => a.costs.compareTo(b.costs);
      } else {
        return (a, b) => b.costs.compareTo(a.costs);
      }
    }
  }

  @override
  String getColumnFieldByIndex(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      return 'message';
    }
    if (columnIndex == 1) {
      return 'numberOfUsers';
    }
    if (columnIndex == 2) {
      return 'effectiveDate';
    }
    if (columnIndex == 3) {
      return 'costs';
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
    return (targetMessage) => DataRow(
          cells: [
            DataCell(
              targetMessage?.message != null
                  ? Text(
                      targetMessage?.message != null ? targetMessage.message.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).colorScheme.background,
                    )),
            ),
            DataCell(
              targetMessage?.numberOfUsers != null
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        targetMessage?.numberOfUsers != null ? targetMessage.numberOfUsers.toString() : '',
                      ))
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).colorScheme.background,
                    )),
            ),
            DataCell(
              targetMessage?.effectiveDate != null
                  ? Text(
                      DateFormat('yyyy-MM-dd').format(targetMessage.effectiveDate),
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).colorScheme.background,
                    )),
            ),
            DataCell(
              targetMessage?.costs != null
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        targetMessage?.costs != null ? targetMessage.costs.toString() : '',
                      ))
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
