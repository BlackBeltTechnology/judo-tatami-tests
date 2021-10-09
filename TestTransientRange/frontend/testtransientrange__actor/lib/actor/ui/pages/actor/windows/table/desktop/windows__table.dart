
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.tables.?[!pageContainer.layoutType.original]
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: TestTransientRange::Actor

part of actor.ui.pages.actor.windows.table;

class TestTransientRangeActorWindowsTableTableDesktopTable implements JudoTableDataInfo {

    const TestTransientRangeActorWindowsTableTableDesktopTable(this.context, {this.disabled = false});

    final BuildContext context;
    final bool disabled;

    @override
    List<DataColumn> getColumns(Function onAdd, Function onSort) {
        return [
            DataColumn(
                label: Text(
                  AppLocalizations.of(context).lookUpValue(context, 'city'),
                  style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
                ),
                onSort: onSort,
            ),
            DataColumn(
                label: Text(
                  AppLocalizations.of(context).lookUpValue(context, 'sum'),
                  style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
                ),
                onSort: onSort,
            ),
                DataColumn(
                    label: Text("")
                ),
                DataColumn(
                    label: Text("")
                ),
        ];
    }

    @override
    Comparator getSortComparator(int columnIndex, bool asc) {
            if (columnIndex == 0) {
                if (asc) {
                    return (a, b) => a.city.compareTo(b.city);
                } else {
                    return (a, b) => b.city.compareTo(a.city);
                }
            }
            if (columnIndex == 1) {
                if (asc) {
                    return (a, b) => a.sum.compareTo(b.sum);
                } else {
                    return (a, b) => b.sum.compareTo(a.sum);
                }
            }
    }

    @override
    String getColumnFieldByIndex(int columnIndex, bool asc) {
        if (columnIndex == 0) {
            return 'city';
        }
        if (columnIndex == 1) {
            return 'sum';
        }
    }

    @override
    Function getRow({BuildContext context,
            Function navigateToEditPageAction,
            Function navigateToViewPageAction,
            Function navigateToCreatePageAction,
            Function removeAction,
            Function unsetAction,
            Function deleteAction}) {

        ThemeData theme =  Theme.of(context);
        return (targetWindow) => DataRow(
            cells: [
                DataCell(
                    
                                                    targetWindow?.city != null
                                ? Text(
                                    targetWindow?.city != null ? targetWindow.city.toString() : '',
                                )
                                : Center(
                                    child: Icon(
                                        Icons.block,
                                        color: Theme.of(context).dividerColor,
                                    )
                                ),
                    
                ),
                DataCell(
                    
                                                    targetWindow?.sum != null
                                ? Align(
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                        targetWindow?.sum != null ? targetWindow.sum.toString() : '',
                                    )
                                )
                                : Center(
                                    child: Icon(
                                        Icons.block,
                                        color: Theme.of(context).dividerColor,
                                    )
                                ),
                    
                ),
                SHOW_TABLE_ROW_ACTIONS ? (targetWindow?.internal__updatable == true && navigateToEditPageAction != null
                ? DataCell(
                    Icon(
                        Icons.edit,
                        color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                    ),
                    onTap: disabled ? null : () => navigateToEditPageAction(targetWindow),
                  )
                : DataCell(
                    Text(''),
                  )) : DataCell(Text('')),
                targetWindow?.internal__deletable == true && deleteAction != null
                ? DataCell(
                    Icon(
                        Icons.delete_forever,
                        color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                    ),
                    onTap: disabled ? null : () => deleteAction(targetWindow),
                  )
                : DataCell(
                    Text(''),
                  ),
            ],
        );
    }
}
