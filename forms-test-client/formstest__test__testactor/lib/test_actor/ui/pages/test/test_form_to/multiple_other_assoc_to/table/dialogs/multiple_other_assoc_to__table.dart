//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #dialogFactoryExpressionForTables(#application.tables)
// Path expression: #dialogTablePath(#self.pageDefinition,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/dialog_tabledatainfo.dart.hbs
// Application: FormsTest::test::TestActor

part of test_actor.ui.pages.test.test_form_to.multiple_other_assoc_to.table;

class TestTestFormTOMultipleOtherAssocTOTableDialogTable implements JudoTableDataInfo {
  const TestTestFormTOMultipleOtherAssocTOTableDialogTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'attributeeeeee')),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(AppLocalizations.of(context).lookUpValue(context, 'integeeeeer')),
        onSort: onSort,
      ),
    ];
  }

  @override
  String getColumnFieldByIndex(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      return 'attributeeeeee';
    }
    if (columnIndex == 1) {
      return 'integeeeeer';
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
    return (targetOtherAssocTO) => DataRow(
          cells: [
            DataCell(
              targetOtherAssocTO?.attributeeeeee != null
                  ? Text(
                      targetOtherAssocTO?.attributeeeeee != null ? targetOtherAssocTO.attributeeeeee.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).colorScheme.background,
                    )),
            ),
            DataCell(
              targetOtherAssocTO?.integeeeeer != null
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        targetOtherAssocTO?.integeeeeer != null ? targetOtherAssocTO.integeeeeer.toString() : '',
                      ))
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).colorScheme.background,
                    )),
            ),
          ],
        );
  }
}
