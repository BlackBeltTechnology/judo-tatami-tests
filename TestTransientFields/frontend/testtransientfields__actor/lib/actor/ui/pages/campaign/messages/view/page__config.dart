part of actor.ui.pages.campaign.messages.view;

class CampaignMessagesViewConfig {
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

  CampaignMessagesViewPageBackAction backAction;
}
