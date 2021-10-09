part of actor.ui.pages.actor.owners.update;

class ActorOwnersUpdateConfig {
  TableConfig shopsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  ActorOwnersUpdatePostNameChanged postNameChanged;
  ActorOwnersUpdatePageBackAction backAction;
  ActorOwnersUpdatePageExtendActions extendActions;
}
