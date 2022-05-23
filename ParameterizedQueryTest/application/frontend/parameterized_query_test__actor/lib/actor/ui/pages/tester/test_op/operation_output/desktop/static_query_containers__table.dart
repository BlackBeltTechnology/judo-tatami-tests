//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #tableFactoryExpression(#application)
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: ParameterizedQueryTest::Actor

part of actor.ui.pages.tester.test_op.operation_output;

class ParameterizedQueryTestTesterTestOpOutputStaticQueryContainersDesktopTable implements JudoTableDataInfo {
  const ParameterizedQueryTestTesterTestOpOutputStaticQueryContainersDesktopTable(this.context, this.pageStore, this.pageConfig, {this.disabled = false});

  final BuildContext context;
  final bool disabled;
  final TesterTestOpOperationOutputPageStore pageStore;
  final TesterTestOpOperationOutputConfig pageConfig;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Attribute'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(label: Text("")),
    ];
  }

  @override
  String getColumnFieldByIndex(int columnIndex) {
    if (columnIndex == 0) {
      return 'attribute';
    }
  }

  @override
  Function getRow({BuildContext context, List<TableRowAction> rowActionList, Function navigateToViewPageAction}) {
    ThemeData theme = Theme.of(context);
    return (targetQueryContainer) => DataRow(
          cells: [
            pageConfig.staticQueryContainersTableConfig.attributeDataCell != null
                ? pageConfig.staticQueryContainersTableConfig.attributeDataCell(targetQueryContainer, context)
                : DataCell(
                    targetQueryContainer?.attribute != null
                        ? Text(
                            targetQueryContainer?.attribute != null ? targetQueryContainer.attribute.toString() : '',
                          )
                        : Center(
                            child: Icon(
                            JudoComponentCustomizer.get().getEmptyCellIcon(),
                            color: Theme.of(context).dividerColor,
                          )),
                    onTap: !disabled
                        ? () => _customOnTapOrNavigateToView(
                            pageConfig.staticQueryContainersTableConfig.attributeDataCellOnTap, navigateToViewPageAction, targetQueryContainer)
                        : null,
                  ),
            DataCell(TableUtility.getRowActionsWidget(pageConfig.staticQueryContainersTableConfig, rowActionList, targetQueryContainer, pageStore.pageState)),
          ],
        );
  }

  void _customOnTapOrNavigateToView(Function customOnTap, Function navigateToView, dynamic targetStore) {
    if (customOnTap != null) {
      customOnTap(context, targetStore, pageStore);
    } else if (navigateToView != null) {
      navigateToView(targetStore);
    }
    return;
  }
}
