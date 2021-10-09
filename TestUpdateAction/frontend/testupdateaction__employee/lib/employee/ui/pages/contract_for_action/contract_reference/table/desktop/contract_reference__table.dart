
//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.tables.?[!pageContainer.layoutType.original]
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: TestUpdateAction::Employee

part of employee.ui.pages.contract_for_action.contract_reference.table;

class TestUpdateActionContractForActionContractReferenceTableTableDesktopTable implements JudoTableDataInfo {

    const TestUpdateActionContractForActionContractReferenceTableTableDesktopTable(this.context, {this.disabled = false});

    final BuildContext context;
    final bool disabled;

    @override
    List<DataColumn> getColumns(Function onAdd, Function onSort) {
        return [
            DataColumn(
                label: Text(
                  AppLocalizations.of(context).lookUpValue(context, 'topic'),
                  style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
                ),
                onSort: onSort,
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
                    return (a, b) => a.topic.compareTo(b.topic);
                } else {
                    return (a, b) => b.topic.compareTo(a.topic);
                }
            }
    }

    @override
    String getColumnFieldByIndex(int columnIndex, bool asc) {
        if (columnIndex == 0) {
            return 'topic';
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
        return (targetContractInfo) => DataRow(
            cells: [
                DataCell(
                    
                                                    targetContractInfo?.topic != null
                                ? Text(
                                    targetContractInfo?.topic != null ? targetContractInfo.topic.toString() : '',
                                )
                                : Center(
                                    child: Icon(
                                        Icons.block,
                                        color: Theme.of(context).dividerColor,
                                    )
                                ),
                    
                ),
                SHOW_TABLE_ROW_ACTIONS ? (targetContractInfo?.internal__updatable == true && navigateToEditPageAction != null
                ? DataCell(
                    Icon(
                        Icons.edit,
                        color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                    ),
                    onTap: disabled ? null : () => navigateToEditPageAction(targetContractInfo),
                  )
                : DataCell(
                    Text(''),
                  )) : DataCell(Text('')),
            ],
        );
    }
}
