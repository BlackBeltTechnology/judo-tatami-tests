//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.tables.?[!pageContainer.layoutType.original]
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: FormsTest::test::TestActor

part of test_actor.ui.pages.test.test_actor.tests.create;

class FormsTestTestTestActorTestsCreateMultipleOthersDesktopTable implements JudoTableDataInfo {
  const FormsTestTestTestActorTestsCreateMultipleOthersDesktopTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'attr1'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'attr2'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
    ];
  }

  @override
  Comparator getSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      if (asc) {
        return (a, b) => a.attr1.compareTo(b.attr1);
      } else {
        return (a, b) => b.attr1.compareTo(a.attr1);
      }
    }
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) => a.attr2.compareTo(b.attr2);
      } else {
        return (a, b) => b.attr2.compareTo(a.attr2);
      }
    }
  }

  @override
  String getColumnFieldByIndex(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      return 'attr1';
    }
    if (columnIndex == 1) {
      return 'attr2';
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
    return (targetOtherTO) => DataRow(
          cells: [
            DataCell(
              targetOtherTO?.attr1 != null
                  ? Text(
                      targetOtherTO?.attr1 != null ? targetOtherTO.attr1.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).colorScheme.background,
                    )),
            ),
            DataCell(
              targetOtherTO?.attr2 != null
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        targetOtherTO?.attr2 != null ? targetOtherTO.attr2.toString() : '',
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
