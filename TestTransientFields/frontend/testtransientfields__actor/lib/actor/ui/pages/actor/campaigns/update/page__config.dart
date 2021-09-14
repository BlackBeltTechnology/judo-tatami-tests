part of actor.ui.pages.actor.campaigns.update;

class ActorCampaignsUpdateConfig {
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

  ActorCampaignsUpdatePageBackAction backAction;
}
