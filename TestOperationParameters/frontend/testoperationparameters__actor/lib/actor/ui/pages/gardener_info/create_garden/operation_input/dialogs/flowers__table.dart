//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #dialogFactoryExpressionForTables(#application.tables)
// Path expression: #dialogTablePath(#self.pageDefinition,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/dialog_tabledatainfo.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.gardener_info.create_garden.operation_input;

class GardenerInfoCreateGardenOperationInputFlowersDialogTable implements JudoTableDataInfo {
  const GardenerInfoCreateGardenOperationInputFlowersDialogTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'colour')),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'type')),
      ),
    ];
  }

  @override
  String getColumnFieldByIndex(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      return 'colour';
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
    return (targetFlowerInfo) => DataRow(
          cells: [
            DataCell(
              targetFlowerInfo?.colour != null
                  ? Text(
                      targetFlowerInfo?.colour != null ? targetFlowerInfo.colour.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetFlowerInfo?.type != null
                  ? Text(
                      AppLocalizations.of(context).lookUpValue(context, targetFlowerInfo.type.toString().split('.').last),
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
