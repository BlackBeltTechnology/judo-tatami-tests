//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.tables.?[!pageContainer.layoutType.original]
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.garden_info.extra_gnome.table;

class TestOperationParametersGardenInfoExtraGnomeTableTableDesktopTable implements JudoTableDataInfo {
  const TestOperationParametersGardenInfoExtraGnomeTableTableDesktopTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'hatColour'),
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
        return (a, b) => a.hatColour.compareTo(b.hatColour);
      } else {
        return (a, b) => b.hatColour.compareTo(a.hatColour);
      }
    }
  }

  @override
  String getColumnFieldByIndex(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      return 'hatColour';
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
    return (targetGnomeInfo) => DataRow(
          cells: [
            DataCell(
              targetGnomeInfo?.hatColour != null
                  ? Text(
                      targetGnomeInfo?.hatColour != null ? targetGnomeInfo.hatColour.toString() : '',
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
