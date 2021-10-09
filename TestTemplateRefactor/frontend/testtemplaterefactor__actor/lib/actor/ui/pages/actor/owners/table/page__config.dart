part of actor.ui.pages.actor.owners.table;

class ActorOwnersTableConfig {
  TableConfig ownersTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  ActorOwnersTablePageBackAction backAction;
  ActorOwnersTablePageExtendActions extendActions;
}
