part of actor.ui.pages.actor.companies.view;

class ActorCompaniesViewConfig {
  TableConfig bankAccountsTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'number',
  );
  TableConfig mainAccountTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'number',
  );
  ActorCompaniesViewPageBackAction backAction;
  ActorCompaniesViewPageExtendActions extendActions;
}
