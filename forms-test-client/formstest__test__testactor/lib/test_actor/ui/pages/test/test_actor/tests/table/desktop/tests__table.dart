//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.tables.?[!pageContainer.layoutType.original]
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: FormsTest::test::TestActor

part of test_actor.ui.pages.test.test_actor.tests.table;

class FormsTestTestTestActorTestsTableTableDesktopTable implements JudoTableDataInfo {
  const FormsTestTestTestActorTestsTableTableDesktopTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Boolean Attribute'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Date Attribute'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Enabled By Text Attribute'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Integer Attribute'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'String Attribute'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Test Attribute'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Text Attribute'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Timestamp Attribute'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'Integer Enabler'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
      ),
      DataColumn(label: Text("")),
      DataColumn(label: Text("")),
    ];
  }

  @override
  Comparator getSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) => a.dateAttribute.compareTo(b.dateAttribute);
      } else {
        return (a, b) => b.dateAttribute.compareTo(a.dateAttribute);
      }
    }
    if (columnIndex == 3) {
      if (asc) {
        return (a, b) => a.integerAttribute.compareTo(b.integerAttribute);
      } else {
        return (a, b) => b.integerAttribute.compareTo(a.integerAttribute);
      }
    }
    if (columnIndex == 4) {
      if (asc) {
        return (a, b) => a.stringAttribute.compareTo(b.stringAttribute);
      } else {
        return (a, b) => b.stringAttribute.compareTo(a.stringAttribute);
      }
    }
    if (columnIndex == 5) {
      if (asc) {
        return (a, b) => a.testAttribute.compareTo(b.testAttribute);
      } else {
        return (a, b) => b.testAttribute.compareTo(a.testAttribute);
      }
    }
    if (columnIndex == 6) {
      if (asc) {
        return (a, b) => a.textAttribute.compareTo(b.textAttribute);
      } else {
        return (a, b) => b.textAttribute.compareTo(a.textAttribute);
      }
    }
    if (columnIndex == 7) {
      if (asc) {
        return (a, b) => a.timestampAttribute.compareTo(b.timestampAttribute);
      } else {
        return (a, b) => b.timestampAttribute.compareTo(a.timestampAttribute);
      }
    }
  }

  @override
  String getColumnFieldByIndex(int columnIndex, bool asc) {
    if (columnIndex == 1) {
      return 'dateAttribute';
    }
    if (columnIndex == 3) {
      return 'integerAttribute';
    }
    if (columnIndex == 4) {
      return 'stringAttribute';
    }
    if (columnIndex == 5) {
      return 'testAttribute';
    }
    if (columnIndex == 6) {
      return 'textAttribute';
    }
    if (columnIndex == 7) {
      return 'timestampAttribute';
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
    return (targetTestFormTO) => DataRow(
          cells: [
            DataCell(
              Center(
                  child: Icon(
                targetTestFormTO?.booleanAttribute != null ? (targetTestFormTO?.booleanAttribute ? Icons.check_circle : Icons.cancel) : Icons.block,
                color: targetTestFormTO?.booleanAttribute != null
                    ? (targetTestFormTO?.booleanAttribute ? Colors.green.shade500.withOpacity(0.7) : Colors.red.shade500.withOpacity(0.7))
                    : Theme.of(context).colorScheme.background,
              )),
            ),
            DataCell(
              targetTestFormTO?.dateAttribute != null
                  ? Text(
                      DateFormat('yyyy-MM-dd').format(targetTestFormTO.dateAttribute),
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).colorScheme.background,
                    )),
            ),
            DataCell(
              Center(
                  child: Icon(
                targetTestFormTO?.timeStampEnabler != null ? (targetTestFormTO?.timeStampEnabler ? Icons.check_circle : Icons.cancel) : Icons.block,
                color: targetTestFormTO?.timeStampEnabler != null
                    ? (targetTestFormTO?.timeStampEnabler ? Colors.green.shade500.withOpacity(0.7) : Colors.red.shade500.withOpacity(0.7))
                    : Theme.of(context).colorScheme.background,
              )),
            ),
            DataCell(
              targetTestFormTO?.integerAttribute != null
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        targetTestFormTO?.integerAttribute != null ? targetTestFormTO.integerAttribute.toString() : '',
                      ))
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).colorScheme.background,
                    )),
            ),
            DataCell(
              targetTestFormTO?.stringAttribute != null
                  ? Text(
                      targetTestFormTO?.stringAttribute != null ? targetTestFormTO.stringAttribute.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).colorScheme.background,
                    )),
            ),
            DataCell(
              targetTestFormTO?.testAttribute != null
                  ? Text(
                      targetTestFormTO?.testAttribute != null ? targetTestFormTO.testAttribute.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).colorScheme.background,
                    )),
            ),
            DataCell(
              targetTestFormTO?.textAttribute != null
                  ? Text(
                      targetTestFormTO?.textAttribute != null ? targetTestFormTO.textAttribute.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).colorScheme.background,
                    )),
            ),
            DataCell(
              targetTestFormTO?.timestampAttribute != null
                  ? Text(
                      DateFormat('yyyy-MM-dd HH:mm').format(targetTestFormTO.timestampAttribute),
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).colorScheme.background,
                    )),
            ),
            DataCell(
              Center(
                  child: Icon(
                targetTestFormTO?.integerEnabler != null ? (targetTestFormTO?.integerEnabler ? Icons.check_circle : Icons.cancel) : Icons.block,
                color: targetTestFormTO?.integerEnabler != null
                    ? (targetTestFormTO?.integerEnabler ? Colors.green.shade500.withOpacity(0.7) : Colors.red.shade500.withOpacity(0.7))
                    : Theme.of(context).colorScheme.background,
              )),
            ),
            SHOW_TABLE_ROW_ACTIONS
                ? (targetTestFormTO?.internal__updatable == true && navigateToEditPageAction != null
                    ? DataCell(
                        Icon(
                          Icons.edit,
                          color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                        ),
                        onTap: disabled ? null : () => navigateToEditPageAction(targetTestFormTO),
                      )
                    : DataCell(
                        Text(''),
                      ))
                : DataCell(Text('')),
            targetTestFormTO?.internal__deletable == true && deleteAction != null
                ? DataCell(
                    Icon(
                      Icons.delete_forever,
                      color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                    ),
                    onTap: disabled ? null : () => deleteAction(targetTestFormTO),
                  )
                : DataCell(
                    Text(''),
                  ),
          ],
        );
  }
}
