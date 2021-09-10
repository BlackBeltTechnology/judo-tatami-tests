part of actor.ui.pages.campaign.calculate_message.operation_input;

class CampaignCalculateMessageOperationInputConfig {
  TableConfig fundingTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'amount',
  );
  TableConfig managerTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  CampaignCalculateMessageOperationInputOperationCall operationCall;
  CampaignCalculateMessageOperationInputOperationCallSuccess operationCallSuccess;

  CampaignCalculateMessageOperationInputPageBackAction backAction;
}
