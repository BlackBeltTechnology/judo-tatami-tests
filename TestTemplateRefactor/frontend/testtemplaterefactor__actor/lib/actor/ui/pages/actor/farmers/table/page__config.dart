part of actor.ui.pages.actor.farmers.table;

class ActorFarmersTableConfig {
  TableConfig farmersTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  ActorFarmersTablePageBackAction backAction;
  ActorFarmersTablePageExtendActions extendActions;
}
