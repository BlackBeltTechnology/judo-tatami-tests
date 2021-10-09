//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.tables.?[!pageContainer.layoutType.original]
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: TestReadOnly::Actor

part of actor.ui.pages.actor.rooms.table;

class TestReadOnlyActorRoomsTableTableDesktopTable implements JudoTableDataInfo {
  const TestReadOnlyActorRoomsTableTableDesktopTable(this.context, {this.disabled = false});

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
          AppLocalizations.of(context).lookUpValue(context, 'area'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'built'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'cozy'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'uncomfy'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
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
        return (a, b) => a.area.compareTo(b.area);
      } else {
        return (a, b) => b.area.compareTo(a.area);
      }
    }
    if (columnIndex == 2) {
      if (asc) {
        return (a, b) => a.built.compareTo(b.built);
      } else {
        return (a, b) => b.built.compareTo(a.built);
      }
    }
  }

  @override
  String getColumnFieldByIndex(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      return 'name';
    }
    if (columnIndex == 1) {
      return 'area';
    }
    if (columnIndex == 2) {
      return 'built';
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
    return (targetRoomInfo) => DataRow(
          cells: [
            DataCell(
              targetRoomInfo?.name != null
                  ? Text(
                      targetRoomInfo?.name != null ? targetRoomInfo.name.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetRoomInfo?.area != null
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        targetRoomInfo?.area != null ? targetRoomInfo.area.toString() : '',
                      ))
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetRoomInfo?.built != null
                  ? Text(
                      DateFormat('yyyy-MM-dd HH:mm').format(targetRoomInfo.built),
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              Center(
                  child: Theme(
                      data: JudoComponentCustomizer.get().getBooleanColorTheme(Theme.of(context), targetRoomInfo?.cozy),
                      child: Icon(
                        targetRoomInfo?.cozy != null ? (targetRoomInfo?.cozy ? Icons.check_circle : Icons.cancel) : Icons.block,
                      ))),
            ),
            DataCell(
              Center(
                  child: Theme(
                      data: JudoComponentCustomizer.get().getBooleanColorTheme(Theme.of(context), targetRoomInfo?.uncomfy),
                      child: Icon(
                        targetRoomInfo?.uncomfy != null ? (targetRoomInfo?.uncomfy ? Icons.check_circle : Icons.cancel) : Icons.block,
                      ))),
            ),
            SHOW_TABLE_ROW_ACTIONS
                ? (targetRoomInfo?.internal__updatable == true && navigateToEditPageAction != null
                    ? DataCell(
                        Icon(
                          Icons.edit,
                          color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                        ),
                        onTap: disabled ? null : () => navigateToEditPageAction(targetRoomInfo),
                      )
                    : DataCell(
                        Text(''),
                      ))
                : DataCell(Text('')),
            targetRoomInfo?.internal__deletable == true && deleteAction != null
                ? DataCell(
                    Icon(
                      Icons.delete_forever,
                      color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                    ),
                    onTap: disabled ? null : () => deleteAction(targetRoomInfo),
                  )
                : DataCell(
                    Text(''),
                  ),
          ],
        );
  }
}
