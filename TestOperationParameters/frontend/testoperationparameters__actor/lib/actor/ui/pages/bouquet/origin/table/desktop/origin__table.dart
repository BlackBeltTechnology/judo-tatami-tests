//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.tables.?[!pageContainer.layoutType.original]
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.bouquet.origin.table;

class TestOperationParametersBouquetOriginTableTableDesktopTable implements JudoTableDataInfo {
  const TestOperationParametersBouquetOriginTableTableDesktopTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'lastMowingDate'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'id'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'pretty'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'address'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'type'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
      ),
    ];
  }

  @override
  Comparator getSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      if (asc) {
        return (a, b) => a.lastMowingDate.compareTo(b.lastMowingDate);
      } else {
        return (a, b) => b.lastMowingDate.compareTo(a.lastMowingDate);
      }
    }
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) => a.id.compareTo(b.id);
      } else {
        return (a, b) => b.id.compareTo(a.id);
      }
    }
    if (columnIndex == 3) {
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
      return 'lastMowingDate';
    }
    if (columnIndex == 1) {
      return 'id';
    }
    if (columnIndex == 3) {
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
    return (targetGarden) => DataRow(
          cells: [
            DataCell(
              targetGarden?.lastMowingDate != null
                  ? Text(
                      DateFormat('yyyy-MM-dd').format(targetGarden.lastMowingDate),
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetGarden?.id != null
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        targetGarden?.id != null ? targetGarden.id.toString() : '',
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
                      data: JudoComponentCustomizer.get().getBooleanColorTheme(Theme.of(context), targetGarden?.pretty),
                      child: Icon(
                        targetGarden?.pretty != null ? (targetGarden?.pretty ? Icons.check_circle : Icons.cancel) : Icons.block,
                      ))),
            ),
            DataCell(
              targetGarden?.address != null
                  ? Text(
                      targetGarden?.address != null ? targetGarden.address.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetGarden?.type != null
                  ? Text(
                      AppLocalizations.of(context).lookUpValue(context, targetGarden.type.toString().split('.').last),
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
