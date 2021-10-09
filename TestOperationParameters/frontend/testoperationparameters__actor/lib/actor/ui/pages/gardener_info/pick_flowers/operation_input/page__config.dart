part of actor.ui.pages.gardener_info.pick_flowers.operation_input;

class GardenerInfoPickFlowersOperationInputConfig {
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
  GardenerInfoPickFlowersOperationInputOperationCall operationCall;
  GardenerInfoPickFlowersOperationInputOperationCallSuccess operationCallSuccess;
  GardenerInfoPickFlowersOperationInputPostDesiredTypeChanged postDesiredTypeChanged;
  GardenerInfoPickFlowersOperationInputPostTypeChanged postTypeChanged;
  GardenerInfoPickFlowersOperationInputPostIdChanged postIdChanged;
  GardenerInfoPickFlowersOperationInputPostLastMowingDateChanged postLastMowingDateChanged;
  GardenerInfoPickFlowersOperationInputPostAddressChanged postAddressChanged;
  GardenerInfoPickFlowersOperationInputPostPrettyChanged postPrettyChanged;
  GardenerInfoPickFlowersOperationInputPageBackAction backAction;
  GardenerInfoPickFlowersOperationInputPageExtendActions extendActions;
}
