part of actor.ui.pages.actor.campaigns.view;

class ActorCampaignsViewConfig {
  TableConfig confirmationRequestsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'effectiveDate',
  );
  TableConfig futureRequestsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'effectiveDate',
  );
  TableConfig messagesTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'message',
  );
  TableConfig messageTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'message',
  );

  ActorCampaignsViewPageBackAction backAction;
}
