part of actor.ui.pages.actor.companies.update;

class ActorCompaniesUpdateConfig {
  TableConfig bankAccountsTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'number',
  );
  TableConfig mainAccountTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'number',
  );
  ActorCompaniesUpdatePostAddressChanged postAddressChanged;
  ActorCompaniesUpdatePostNameChanged postNameChanged;
  ActorCompaniesUpdatePageBackAction backAction;
  ActorCompaniesUpdatePageExtendActions extendActions;
}
