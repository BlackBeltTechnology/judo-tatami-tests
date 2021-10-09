part of actor.ui.pages.actor.farmers.view;

class ActorFarmersViewConfig {
  TableConfig shopsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  ActorFarmersViewPageBackAction backAction;
  ActorFarmersViewPageExtendActions extendActions;
}
