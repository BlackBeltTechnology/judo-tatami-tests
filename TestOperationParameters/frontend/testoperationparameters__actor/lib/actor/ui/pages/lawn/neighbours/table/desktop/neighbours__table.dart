//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.tables.?[!pageContainer.layoutType.original]
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.lawn.neighbours.table;

class TestOperationParametersLawnNeighboursTableTableDesktopTable implements JudoTableDataInfo {
  const TestOperationParametersLawnNeighboursTableTableDesktopTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'string'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'integer'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'date'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'purpose'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
      ),
    ];
  }

  @override
  Comparator getSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      if (asc) {
        return (a, b) => a.address.compareTo(b.address);
      } else {
        return (a, b) => b.address.compareTo(a.address);
      }
    }
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) => a.id.compareTo(b.id);
      } else {
        return (a, b) => b.id.compareTo(a.id);
      }
    }
    if (columnIndex == 2) {
      if (asc) {
        return (a, b) => a.lastMowingDate.compareTo(b.lastMowingDate);
      } else {
        return (a, b) => b.lastMowingDate.compareTo(a.lastMowingDate);
      }
    }
  }

  @override
  String getColumnFieldByIndex(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      return 'address';
    }
    if (columnIndex == 1) {
      return 'id';
    }
    if (columnIndex == 2) {
      return 'lastMowingDate';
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
    return (targetLawn) => DataRow(
          cells: [
            DataCell(
              targetLawn?.address != null
                  ? Text(
                      targetLawn?.address != null ? targetLawn.address.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetLawn?.id != null
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        targetLawn?.id != null ? targetLawn.id.toString() : '',
                      ))
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetLawn?.lastMowingDate != null
                  ? Text(
                      DateFormat('yyyy-MM-dd').format(targetLawn.lastMowingDate),
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetLawn?.purpose != null
                  ? Text(
                      AppLocalizations.of(context).lookUpValue(context, targetLawn.purpose.toString().split('.').last),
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
