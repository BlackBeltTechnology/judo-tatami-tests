//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #dialogFactoryExpressionForTables(#application.tables)
// Path expression: #dialogTablePath(#self.pageDefinition,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/dialog_tabledatainfo.dart.hbs
// Application: TestReadOnly::Actor

part of actor.ui.pages.actor.rooms.create;

class ActorRoomsCreateFurnituresDialogTable implements JudoTableDataInfo {
  const ActorRoomsCreateFurnituresDialogTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'name')),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'price')),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'material')),
      ),
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'selectMaterial')),
      ),
    ];
  }

  @override
  String getColumnFieldByIndex(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      return 'name';
    }
    if (columnIndex == 1) {
      return 'price';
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
    return (targetFurnitureInfo) => DataRow(
          cells: [
            DataCell(
              targetFurnitureInfo?.name != null
                  ? Text(
                      targetFurnitureInfo?.name != null ? targetFurnitureInfo.name.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetFurnitureInfo?.price != null
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        targetFurnitureInfo?.price != null ? targetFurnitureInfo.price.toString() : '',
                      ))
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetFurnitureInfo?.material != null
                  ? Text(
                      AppLocalizations.of(context).lookUpValue(context, targetFurnitureInfo.material.toString().split('.').last),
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
                      data: JudoComponentCustomizer.get().getBooleanColorTheme(Theme.of(context), targetFurnitureInfo?.selectMaterial),
                      child: Icon(
                        targetFurnitureInfo?.selectMaterial != null ? (targetFurnitureInfo?.selectMaterial ? Icons.check_circle : Icons.cancel) : Icons.block,
                      ))),
            ),
          ],
        );
  }
}
