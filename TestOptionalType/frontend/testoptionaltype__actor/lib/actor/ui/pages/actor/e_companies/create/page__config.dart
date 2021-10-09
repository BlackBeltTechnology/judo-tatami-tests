part of actor.ui.pages.actor.e_companies.create;

class ActorECompaniesCreateConfig {
  TableConfig bankAccountsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'number',
  );
  ActorECompaniesCreatePostNameChanged postNameChanged;
  ActorECompaniesCreatePostAddressChanged postAddressChanged;
  ActorECompaniesCreatePostRegNumberChanged postRegNumberChanged;
  ActorECompaniesCreatePageBackAction backAction;
  ActorECompaniesCreatePageExtendActions extendActions;
}
