part of actor.ui.pages.actor.e_companies.update;

class ActorECompaniesUpdateConfig {
  TableConfig bankAccountsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'number',
  );
  ActorECompaniesUpdatePostNameChanged postNameChanged;
  ActorECompaniesUpdatePostAddressChanged postAddressChanged;
  ActorECompaniesUpdatePostRegNumberChanged postRegNumberChanged;
  ActorECompaniesUpdatePageBackAction backAction;
  ActorECompaniesUpdatePageExtendActions extendActions;
}
