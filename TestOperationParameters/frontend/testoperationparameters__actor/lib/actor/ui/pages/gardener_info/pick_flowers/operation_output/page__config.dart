part of actor.ui.pages.gardener_info.pick_flowers.operation_output;

class GardenerInfoPickFlowersOperationOutputConfig {
  TableConfig flowersTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'colour',
  );
  TableConfig decorationTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  GardenerInfoPickFlowersOperationOutputPageBackAction backAction;
  GardenerInfoPickFlowersOperationOutputPageExtendActions extendActions;
}
