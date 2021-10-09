part of actor.ui.pages.gardener_info.create_garden.operation_input;

class GardenerInfoCreateGardenOperationInputConfig {
  TableConfig allFlowersTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'colour',
  );
  TableConfig flowersTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'colour',
  );
  TableConfig anyGnomeTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'hatColour',
  );
  TableConfig gnomeTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'hatColour',
  );
  GardenerInfoCreateGardenOperationInputOperationCall operationCall;
  GardenerInfoCreateGardenOperationInputOperationCallSuccess operationCallSuccess;
  GardenerInfoCreateGardenOperationInputPostAddressChanged postAddressChanged;
  GardenerInfoCreateGardenOperationInputPostLastMowingDateChanged postLastMowingDateChanged;
  GardenerInfoCreateGardenOperationInputPostTypeChanged postTypeChanged;
  GardenerInfoCreateGardenOperationInputPostDesiredTypeChanged postDesiredTypeChanged;
  GardenerInfoCreateGardenOperationInputPostPrettyChanged postPrettyChanged;
  GardenerInfoCreateGardenOperationInputPageBackAction backAction;
  GardenerInfoCreateGardenOperationInputPageExtendActions extendActions;
}
