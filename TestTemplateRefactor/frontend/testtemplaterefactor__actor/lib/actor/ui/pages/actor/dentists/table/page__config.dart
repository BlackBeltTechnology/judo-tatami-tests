part of actor.ui.pages.actor.dentists.table;

class ActorDentistsTableConfig {
  TableConfig dentistsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  ActorDentistsTablePageBackAction backAction;
  ActorDentistsTablePageExtendActions extendActions;
}
