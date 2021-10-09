
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #dialogFactoryExpressionForTables(#application.tables)
// Path expression: #dialogTablePath(#self.pageDefinition,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/dialog_tabledatainfo.dart.hbs
// Application: TestTransientRange::Actor

part of actor.ui.pages.window.decorate.operation_input;

class WindowDecorateOperationInputFruitsDialogTable implements JudoTableDataInfo {

    const WindowDecorateOperationInputFruitsDialogTable(this.context, {this.disabled = false});

    final BuildContext context;
    final bool disabled;

    @override
    List<DataColumn> getColumns(Function onAdd, Function onSort) {
        return [
            DataColumn(
                label: Text(AppLocalizations.of(context).lookUpValue(context, 'type')),
                onSort: onSort,
            ),
            DataColumn(
                label: Text(AppLocalizations.of(context).lookUpValue(context, 'quantity')),
                onSort: onSort,
            ),
        ];
    }

    @override
    String getColumnFieldByIndex(int columnIndex, bool asc) {
        if (columnIndex == 0) {
            return 'type';
        }
        if (columnIndex == 1) {
            return 'quantity';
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
        return (targetFruitInfo) => DataRow(
            cells: [
                DataCell(
                    
                                                    targetFruitInfo?.type != null
                                ? Text(
                                    targetFruitInfo?.type != null ? targetFruitInfo.type.toString() : '',
                                )
                                : Center(
                                    child: Icon(
                                        Icons.block,
                                        color: Theme.of(context).dividerColor,
                                    )
                                ),
                    
                ),
                DataCell(
                    
                                                    targetFruitInfo?.quantity != null
                                ? Align(
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                        targetFruitInfo?.quantity != null ? targetFruitInfo.quantity.toString() : '',
                                    )
                                )
                                : Center(
                                    child: Icon(
                                        Icons.block,
                                        color: Theme.of(context).dividerColor,
                                    )
                                ),
                    
                ),
            ],
        );
    }
}
