part of actor.ui.pages.gardener_info.mown_the_lawn.operation_input;

class GardenerInfoMownTheLawnOperationInputConfig {
  TableConfig flowersTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'colour',
  );
  TableConfig gnomeTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'hatColour',
  );
  GardenerInfoMownTheLawnOperationInputOperationCall operationCall;
  GardenerInfoMownTheLawnOperationInputOperationCallSuccess operationCallSuccess;
  GardenerInfoMownTheLawnOperationInputPostLastMowingDateChanged postLastMowingDateChanged;
  GardenerInfoMownTheLawnOperationInputPostIdChanged postIdChanged;
  GardenerInfoMownTheLawnOperationInputPostAddressChanged postAddressChanged;
  GardenerInfoMownTheLawnOperationInputPostPurposeChanged postPurposeChanged;
  GardenerInfoMownTheLawnOperationInputPageBackAction backAction;
  GardenerInfoMownTheLawnOperationInputPageExtendActions extendActions;
}
