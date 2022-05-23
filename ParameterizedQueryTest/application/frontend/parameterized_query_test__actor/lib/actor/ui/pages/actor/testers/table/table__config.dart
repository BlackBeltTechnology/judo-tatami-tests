//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #factoryExpressionForOriginalPageContainers(#application)
// Path expression: #pageStoreTableConfigPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/table__config_class.dart.hbs
// Application: ParameterizedQueryTest::Actor
// Page: ParameterizedQueryTest::Actor.testers#Table

part of actor.ui.pages.actor.testers.table;

class ActorTestersTableActorTestersTableConfig extends TableConfig {
  ActorTestersTablePageActorTestersTableDataCell attributeDataCell;

  ActorTestersTablePageActorTestersTableDataCellOnTap attributeDataCellOnTap;

  ActorTestersTableActorTestersTableConfig({
    this.attributeDataCell,
    this.attributeDataCellOnTap,
    bool rowClickNavigate = true,
    List<FilterStore> defaultOpenedFilters = const [],
    List<FilterStore> selectableFilters = const [],
    bool sortAsc = true,
    int sortColumnIndex = 0,
    String sortColumnName = '',
    bool filtersHorizontalOrientation = true,
    int numberOfColumnsAfterFilterHorizontalInDialog = 4,
    int shownRowActions = 1,
    bool showRowActionsLabel = true,
  }) : super(
          rowClickNavigate: rowClickNavigate,
          defaultOpenedFilters: defaultOpenedFilters,
          selectableFilters: selectableFilters,
          sortAsc: sortAsc,
          sortColumnIndex: sortColumnIndex,
          sortColumnName: sortColumnName,
          filtersHorizontalOrientation: filtersHorizontalOrientation,
          numberOfColumnsAfterFilterHorizontalInDialog: numberOfColumnsAfterFilterHorizontalInDialog,
          shownRowActions: shownRowActions,
          showRowActionsLabel: showRowActionsLabel,
        );
}
