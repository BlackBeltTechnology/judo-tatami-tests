part of actor.ui.pages.actor.owners.view;

class ActorOwnersViewConfig {
  TableConfig shopsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  ActorOwnersViewPageBackAction backAction;
  ActorOwnersViewPageExtendActions extendActions;
}
