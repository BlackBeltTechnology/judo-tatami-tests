part of actor.ui.pages.gardener_info.grow_flowers.operation_input;

class GardenerInfoGrowFlowersOperationInputConfig {
  TableConfig daisiesTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'colour',
  );
  TableConfig delicateFlowersTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'colour',
  );
  TableConfig flowersTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'colour',
  );
  TableConfig redFlowersTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'colour',
  );
  TableConfig workingEquipmentTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  TableConfig gnomeTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'hatColour',
  );
  TableConfig lawnTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'address',
  );
  GardenerInfoGrowFlowersOperationInputOperationCall operationCall;
  GardenerInfoGrowFlowersOperationInputOperationCallSuccess operationCallSuccess;
  GardenerInfoGrowFlowersOperationInputPostDesiredTypeChanged postDesiredTypeChanged;
  GardenerInfoGrowFlowersOperationInputPostTypeChanged postTypeChanged;
  GardenerInfoGrowFlowersOperationInputPostIdChanged postIdChanged;
  GardenerInfoGrowFlowersOperationInputPostLastMowingDateChanged postLastMowingDateChanged;
  GardenerInfoGrowFlowersOperationInputPostAddressChanged postAddressChanged;
  GardenerInfoGrowFlowersOperationInputPostPrettyChanged postPrettyChanged;
  GardenerInfoGrowFlowersOperationInputPageBackAction backAction;
  GardenerInfoGrowFlowersOperationInputPageExtendActions extendActions;
}
