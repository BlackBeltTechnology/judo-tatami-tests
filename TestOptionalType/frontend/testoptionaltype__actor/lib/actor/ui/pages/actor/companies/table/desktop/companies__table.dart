//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.tables.?[!pageContainer.layoutType.original]
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: TestOptionalType::Actor

part of actor.ui.pages.actor.companies.table;

class TestOptionalTypeActorCompaniesTableTableDesktopTable implements JudoTableDataInfo {
  const TestOptionalTypeActorCompaniesTableTableDesktopTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'address'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'name'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'nameAndAddress'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'nameAndRegNumber'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(label: Text("")),
      DataColumn(label: Text("")),
    ];
  }

  @override
  Comparator getSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      if (asc) {
        return (a, b) => a.address.compareTo(b.address);
      } else {
        return (a, b) => b.address.compareTo(a.address);
      }
    }
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) => a.name.compareTo(b.name);
      } else {
        return (a, b) => b.name.compareTo(a.name);
      }
    }
    if (columnIndex == 2) {
      if (asc) {
        return (a, b) => a.nameAndAddress.compareTo(b.nameAndAddress);
      } else {
        return (a, b) => b.nameAndAddress.compareTo(a.nameAndAddress);
      }
    }
    if (columnIndex == 3) {
      if (asc) {
        return (a, b) => a.nameAndRegNumber.compareTo(b.nameAndRegNumber);
      } else {
        return (a, b) => b.nameAndRegNumber.compareTo(a.nameAndRegNumber);
      }
    }
  }

  @override
  String getColumnFieldByIndex(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      return 'address';
    }
    if (columnIndex == 1) {
      return 'name';
    }
    if (columnIndex == 2) {
      return 'nameAndAddress';
    }
    if (columnIndex == 3) {
      return 'nameAndRegNumber';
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
    return (targetCompanyInfo) => DataRow(
          cells: [
            DataCell(
              targetCompanyInfo?.address != null
                  ? Text(
                      targetCompanyInfo?.address != null ? targetCompanyInfo.address.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetCompanyInfo?.name != null
                  ? Text(
                      targetCompanyInfo?.name != null ? targetCompanyInfo.name.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetCompanyInfo?.nameAndAddress != null
                  ? Text(
                      targetCompanyInfo?.nameAndAddress != null ? targetCompanyInfo.nameAndAddress.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetCompanyInfo?.nameAndRegNumber != null
                  ? Text(
                      targetCompanyInfo?.nameAndRegNumber != null ? targetCompanyInfo.nameAndRegNumber.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            SHOW_TABLE_ROW_ACTIONS
                ? (targetCompanyInfo?.internal__updatable == true && navigateToEditPageAction != null
                    ? DataCell(
                        Icon(
                          Icons.edit,
                          color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                        ),
                        onTap: disabled ? null : () => navigateToEditPageAction(targetCompanyInfo),
                      )
                    : DataCell(
                        Text(''),
                      ))
                : DataCell(Text('')),
            targetCompanyInfo?.internal__deletable == true && deleteAction != null
                ? DataCell(
                    Icon(
                      Icons.delete_forever,
                      color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
                    ),
                    onTap: disabled ? null : () => deleteAction(targetCompanyInfo),
                  )
                : DataCell(
                    Text(''),
                  ),
          ],
        );
  }
}
