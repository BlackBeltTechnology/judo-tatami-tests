part of actor.ui.pages.actor.farmers.create;

class ActorFarmersCreateConfig {
  TableConfig shopsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  ActorFarmersCreatePostNameChanged postNameChanged;
  ActorFarmersCreatePageBackAction backAction;
  ActorFarmersCreatePageExtendActions extendActions;
}
