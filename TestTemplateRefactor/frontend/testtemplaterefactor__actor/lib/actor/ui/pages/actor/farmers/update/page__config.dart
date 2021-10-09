part of actor.ui.pages.actor.farmers.update;

class ActorFarmersUpdateConfig {
  TableConfig shopsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  ActorFarmersUpdatePostNameChanged postNameChanged;
  ActorFarmersUpdatePageBackAction backAction;
  ActorFarmersUpdatePageExtendActions extendActions;
}
