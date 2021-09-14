part of actor.ui.pages.campaign.future_requests.view;

class CampaignFutureRequestsViewConfig {
  TableConfig fundingTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'amount',
  );
  TableConfig managerTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );

  CampaignFutureRequestsViewPageBackAction backAction;
}
