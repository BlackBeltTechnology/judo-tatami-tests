part of actor.ui.pages.campaign.calculate_message.operation_output;

class CampaignCalculateMessageOperationOutputConfig {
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

  CampaignCalculateMessageOperationOutputPageBackAction backAction;
}
