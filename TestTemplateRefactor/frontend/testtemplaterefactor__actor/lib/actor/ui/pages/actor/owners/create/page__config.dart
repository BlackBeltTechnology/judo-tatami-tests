part of actor.ui.pages.actor.owners.create;

class ActorOwnersCreateConfig {
  TableConfig shopsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  ActorOwnersCreatePostNameChanged postNameChanged;
  ActorOwnersCreatePageBackAction backAction;
  ActorOwnersCreatePageExtendActions extendActions;
}
