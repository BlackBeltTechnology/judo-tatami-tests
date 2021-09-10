part of actor.ui.pages.campaign.submit_request.operation_input;

class CampaignSubmitRequestOperationInputConfig {
  TableConfig allManagersTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  TableConfig assistantsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  TableConfig managerTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  CampaignSubmitRequestOperationInputOperationCall operationCall;
  CampaignSubmitRequestOperationInputOperationCallSuccess operationCallSuccess;

  CampaignSubmitRequestOperationInputPageBackAction backAction;
}
