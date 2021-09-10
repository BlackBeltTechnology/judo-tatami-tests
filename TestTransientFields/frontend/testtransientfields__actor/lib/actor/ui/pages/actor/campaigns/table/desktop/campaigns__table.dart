//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.tables.?[!pageContainer.layoutType.original]
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: TestTransientFields::Actor

part of actor.ui.pages.actor.campaigns.table;

class TestTransientFieldsActorCampaignsTableTableDesktopTable implements JudoTableDataInfo {
  const TestTransientFieldsActorCampaignsTableTableDesktopTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Start Date'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Finish Date'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Title'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Description'),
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
        return (a, b) => a.startDate.compareTo(b.startDate);
      } else {
        return (a, b) => b.startDate.compareTo(a.startDate);
      }
    }
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) => a.finishDate.compareTo(b.finishDate);
      } else {
        return (a, b) => b.finishDate.compareTo(a.finishDate);
      }
    }
    if (columnIndex == 2) {
      if (asc) {
        return (a, b) => a.title.compareTo(b.title);
      } else {
        return (a, b) => b.title.compareTo(a.title);
      }
    }
    if (columnIndex == 3) {
      if (asc) {
        return (a, b) => a.description.compareTo(b.description);
      } else {
        return (a, b) => b.description.compareTo(a.description);
      }
    }
  }

  @override
  String getColumnFieldByIndex(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      return 'startDate';
    }
    if (columnIndex == 1) {
      return 'finishDate';
    }
    if (columnIndex == 2) {
      return 'title';
    }
    if (columnIndex == 3) {
      return 'description';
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
    return (targetCampaign) => DataRow(
          cells: [
            DataCell(
              targetCampaign?.startDate != null
                  ? Text(
                      DateFormat('yyyy-MM-dd').format(targetCampaign.startDate),
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).colorScheme.background,
                    )),
            ),
            DataCell(
              targetCampaign?.finishDate != null
                  ? Text(
                      DateFormat('yyyy-MM-dd').format(targetCampaign.finishDate),
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).colorScheme.background,
                    )),
            ),
            DataCell(
              targetCampaign?.title != null
                  ? Text(
                      targetCampaign?.title != null ? targetCampaign.title.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).colorScheme.background,
                    )),
            ),
            DataCell(
              targetCampaign?.description != null
                  ? Text(
                      targetCampaign?.description != null ? targetCampaign.description.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).colorScheme.background,
                    )),
            ),
            SHOW_TABLE_ROW_ACTIONS
                ? (targetCampaign?.internal__updatable == true && navigateToEditPageAction != null
                    ? DataCell(
                        Icon(
                          Icons.edit,
                          color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                        ),
                        onTap: disabled ? null : () => navigateToEditPageAction(targetCampaign),
                      )
                    : DataCell(
                        Text(''),
                      ))
                : DataCell(Text('')),
            targetCampaign?.internal__deletable == true && deleteAction != null
                ? DataCell(
                    Icon(
                      Icons.delete_forever,
                      color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                    ),
                    onTap: disabled ? null : () => deleteAction(targetCampaign),
                  )
                : DataCell(
                    Text(''),
                  ),
          ],
        );
  }
}
