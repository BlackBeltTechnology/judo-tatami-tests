part of actor.ui.pages.actor.companies.create;

class ActorCompaniesCreateConfig {
  TableConfig bankAccountsTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'number',
  );
  TableConfig mainAccountTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'number',
  );
  ActorCompaniesCreatePostAddressChanged postAddressChanged;
  ActorCompaniesCreatePostNameChanged postNameChanged;
  ActorCompaniesCreatePageBackAction backAction;
  ActorCompaniesCreatePageExtendActions extendActions;
}
