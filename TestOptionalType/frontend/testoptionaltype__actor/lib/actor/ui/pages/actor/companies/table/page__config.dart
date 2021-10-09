part of actor.ui.pages.actor.companies.table;

class ActorCompaniesTableConfig {
  TableConfig companiesTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'address',
  );
  ActorCompaniesTablePageBackAction backAction;
  ActorCompaniesTablePageExtendActions extendActions;
}
