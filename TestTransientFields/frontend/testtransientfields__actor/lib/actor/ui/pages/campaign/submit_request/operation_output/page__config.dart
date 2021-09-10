part of actor.ui.pages.campaign.submit_request.operation_output;

class CampaignSubmitRequestOperationOutputConfig {
  TableConfig fundingTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'amount',
  );
  TableConfig managerTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );

  CampaignSubmitRequestOperationOutputPageBackAction backAction;
}
