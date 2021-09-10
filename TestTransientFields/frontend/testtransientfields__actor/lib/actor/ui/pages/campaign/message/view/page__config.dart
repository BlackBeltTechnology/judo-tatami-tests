part of actor.ui.pages.campaign.message.view;

class CampaignMessageViewConfig {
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

  CampaignMessageViewPageBackAction backAction;
}
