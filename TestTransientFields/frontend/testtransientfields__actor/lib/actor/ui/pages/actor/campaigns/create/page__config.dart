part of actor.ui.pages.actor.campaigns.create;

class ActorCampaignsCreateConfig {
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

  ActorCampaignsCreatePageBackAction backAction;
}
