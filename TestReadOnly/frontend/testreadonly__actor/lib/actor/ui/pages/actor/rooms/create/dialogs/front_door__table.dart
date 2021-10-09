//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #dialogFactoryExpressionForLinks(#application.links)
// Path expression: #dialogTablePath(#self.pageDefinition,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/dialog_linktabledatainfo.dart.hbs
// Application: TestReadOnly::Actor

part of actor.ui.pages.actor.rooms.create;

class ActorRoomsCreateFrontDoorDialogTable implements JudoTableDataInfo {
  const ActorRoomsCreateFrontDoorDialogTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'material')),
      ),
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'sign')),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'selectMaterial')),
      ),
    ];
  }

  @override
  String getColumnFieldByIndex(int columnIndex, bool asc) {
    if (columnIndex == 1) {
      return 'sign';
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
    return (targetDoorInfo) => DataRow(
          cells: [
            DataCell(
              targetDoorInfo?.material != null
                  ? Text(
                      AppLocalizations.of(context).lookUpValue(context, targetDoorInfo.material.toString().split('.').last),
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetDoorInfo?.sign != null
                  ? Text(
                      targetDoorInfo?.sign != null ? targetDoorInfo.sign.toString() : '',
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
                      data: JudoComponentCustomizer.get().getBooleanColorTheme(Theme.of(context), targetDoorInfo?.selectMaterial),
                      child: Icon(
                        targetDoorInfo?.selectMaterial != null ? (targetDoorInfo?.selectMaterial ? Icons.check_circle : Icons.cancel) : Icons.block,
                      ))),
            ),
          ],
        );
  }
}
