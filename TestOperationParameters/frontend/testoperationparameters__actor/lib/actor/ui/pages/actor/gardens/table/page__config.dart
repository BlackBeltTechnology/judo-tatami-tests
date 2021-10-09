part of actor.ui.pages.actor.gardens.table;

class ActorGardensTableConfig {
  TableConfig gardensTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'address',
  );
  ActorGardensTablePageBackAction backAction;
  ActorGardensTablePageExtendActions extendActions;
}
