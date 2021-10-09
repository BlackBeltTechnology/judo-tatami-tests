//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.tables.?[!pageContainer.layoutType.original]
// Path expression: #tablePath(#self.pageDefinition,#self.pageContainer.layoutType.name,#self.dataElement.name)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/tabledatainfo.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.gardener_info.grow_flowers.operation_input;

class TestOperationParametersGardenerInfoGrowFlowersInputWorkingEquipmentDesktopTable implements JudoTableDataInfo {
  const TestOperationParametersGardenerInfoGrowFlowersInputWorkingEquipmentDesktopTable(this.context, {this.disabled = false});

  final BuildContext context;
  final bool disabled;

  @override
  List<DataColumn> getColumns(Function onAdd, Function onSort) {
    return [
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'name'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'idNumber'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
        onSort: onSort,
      ),
      DataColumn(
        label: Text(
          AppLocalizations.of(context).lookUpValue(context, 'damaged'),
          style: JudoComponentCustomizer.get().getTableHeaderTextStyle(Theme.of(context)),
        ),
      ),
    ];
  }

  @override
  Comparator getSortComparator(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      if (asc) {
        return (a, b) => a.name.compareTo(b.name);
      } else {
        return (a, b) => b.name.compareTo(a.name);
      }
    }
    if (columnIndex == 1) {
      if (asc) {
        return (a, b) => a.idNumber.compareTo(b.idNumber);
      } else {
        return (a, b) => b.idNumber.compareTo(a.idNumber);
      }
    }
  }

  @override
  String getColumnFieldByIndex(int columnIndex, bool asc) {
    if (columnIndex == 0) {
      return 'name';
    }
    if (columnIndex == 1) {
      return 'idNumber';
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
    return (targetEquipment) => DataRow(
          cells: [
            DataCell(
              targetEquipment?.name != null
                  ? Text(
                      targetEquipment?.name != null ? targetEquipment.name.toString() : '',
                    )
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              targetEquipment?.idNumber != null
                  ? Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        targetEquipment?.idNumber != null ? targetEquipment.idNumber.toString() : '',
                      ))
                  : Center(
                      child: Icon(
                      Icons.block,
                      color: Theme.of(context).dividerColor,
                    )),
            ),
            DataCell(
              Center(
                  child: Theme(
                      data: JudoComponentCustomizer.get().getBooleanColorTheme(Theme.of(context), targetEquipment?.damaged),
                      child: Icon(
                        targetEquipment?.damaged != null ? (targetEquipment?.damaged ? Icons.check_circle : Icons.cancel) : Icons.block,
                      ))),
            ),
            DataCell(
              Icon(
                Icons.link_off,
                color: disabled ? theme.disabledColor : theme.colorScheme.secondary,
              ),
              onTap: disabled ? null : () => removeAction(targetEquipment),
            ),
          ],
        );
  }
}
