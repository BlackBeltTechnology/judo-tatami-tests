//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #dialogFactoryExpressionForLinks(#application.links)
// Path expression: #dialogTablePath(#self.pageDefinition,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/dialog_linktabledatainfo.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.gardener_info.create_garden.operation_input;

class GardenerInfoCreateGardenOperationInputGnomeDialogTable implements JudoTableDataInfo {
  const GardenerInfoCreateGardenOperationInputGnomeDialogTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'hatColour')),
        onSort: onSort,
      ),
    ];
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
