//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.tables.?[!pageContainer.layoutType.original]
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: TestReadOnly::Actor

part of actor.ui.pages.actor.colours.table;

class TestReadOnlyActorColoursTableTableDesktopTable implements JudoTableDataInfo {
  const TestReadOnlyActorColoursTableTableDesktopTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'name'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'red'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'green'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'blue'),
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
        return (a, b) => a.name.compareTo(b.name);
      } else {
        return (a, b) => b.name.compareTo(a.name);
      }
    }
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) => a.red.compareTo(b.red);
      } else {
        return (a, b) => b.red.compareTo(a.red);
      }
    }
    if (columnIndex == 2) {
      if (asc) {
        return (a, b) => a.green.compareTo(b.green);
      } else {
        return (a, b) => b.green.compareTo(a.green);
      }
    }
    if (columnIndex == 3) {
      if (asc) {
        return (a, b) => a.blue.compareTo(b.blue);
      } else {
        return (a, b) => b.blue.compareTo(a.blue);
      }
    }
  }

  @override
  String getColumnFieldByIndex(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      return 'name';
    }
    if (columnIndex == 1) {
      return 'red';
    }
    if (columnIndex == 2) {
      return 'green';
    }
    if (columnIndex == 3) {
      return 'blue';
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
    return (targetColourInfo) => DataRow(
          cells: [
            DataCell(
              targetColourInfo?.name != null
                  ? Text(
                      targetColourInfo?.name != null ? targetColourInfo.name.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetColourInfo?.red != null
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        targetColourInfo?.red != null ? targetColourInfo.red.toString() : '',
                      ))
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetColourInfo?.green != null
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        targetColourInfo?.green != null ? targetColourInfo.green.toString() : '',
                      ))
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetColourInfo?.blue != null
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        targetColourInfo?.blue != null ? targetColourInfo.blue.toString() : '',
                      ))
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            SHOW_TABLE_ROW_ACTIONS
                ? (targetColourInfo?.internal__updatable == true && navigateToEditPageAction != null
                    ? DataCell(
                        Icon(
                          Icons.edit,
                          color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                        ),
                        onTap: disabled ? null : () => navigateToEditPageAction(targetColourInfo),
                      )
                    : DataCell(
                        Text(''),
                      ))
                : DataCell(Text('')),
            targetColourInfo?.internal__deletable == true && deleteAction != null
                ? DataCell(
                    Icon(
                      Icons.delete_forever,
                      color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                    ),
                    onTap: disabled ? null : () => deleteAction(targetColourInfo),
                  )
                : DataCell(
                    Text(''),
                  ),
          ],
        );
  }
}
