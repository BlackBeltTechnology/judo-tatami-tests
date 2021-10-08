//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.tables.?[!pageContainer.layoutType.original]
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: FormsTest::test::TestActor

part of test_actor.ui.pages.test.test_form_to.multiple_other_assoc_to.table;

class FormsTestTestTestFormTOMultipleOtherAssocTOTableTableDesktopTable implements JudoTableDataInfo {
  const FormsTestTestTestFormTOMultipleOtherAssocTOTableTableDesktopTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'attributeeeeee'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'integeeeeer'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(label: Text("")),
      DataColumn(label: Text("")),
      DataColumn(label: Text("")),
    ];
  }

  @override
  Comparator getSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      if (asc) {
        return (a, b) => a.attributeeeeee.compareTo(b.attributeeeeee);
      } else {
        return (a, b) => b.attributeeeeee.compareTo(a.attributeeeeee);
      }
    }
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) => a.integeeeeer.compareTo(b.integeeeeer);
      } else {
        return (a, b) => b.integeeeeer.compareTo(a.integeeeeer);
      }
    }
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
            SHOW_TABLE_ROW_ACTIONS
                ? (targetOtherAssocTO?.internal__updatable == true && navigateToEditPageAction != null
                    ? DataCell(
                        Icon(
                          Icons.edit,
                          color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                        ),
                        onTap: disabled ? null : () => navigateToEditPageAction(targetOtherAssocTO),
                      )
                    : DataCell(
                        Text(''),
                      ))
                : DataCell(Text('')),
            targetOtherAssocTO?.internal__deletable == true && deleteAction != null
                ? DataCell(
                    Icon(
                      Icons.delete_forever,
                      color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                    ),
                    onTap: disabled ? null : () => deleteAction(targetOtherAssocTO),
                  )
                : DataCell(
                    Text(''),
                  ),
            DataCell(
              Icon(
                Icons.link_off,
                color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
              ),
              onTap: disabled ? null : () => removeAction(targetOtherAssocTO),
            ),
          ],
        );
  }
}
