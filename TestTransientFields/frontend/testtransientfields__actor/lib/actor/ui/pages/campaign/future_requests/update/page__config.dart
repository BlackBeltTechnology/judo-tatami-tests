part of actor.ui.pages.campaign.future_requests.update;

class CampaignFutureRequestsUpdateConfig {
  TableConfig fundingTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'amount',
  );
  TableConfig managerTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );

  CampaignFutureRequestsUpdatePageBackAction backAction;
}
