part of actor.ui.pages.campaign.confirmation_requests.view;

class CampaignConfirmationRequestsViewConfig {
  TableConfig fundingTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'amount',
  );
  TableConfig managerTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );

  CampaignConfirmationRequestsViewPageBackAction backAction;
}
