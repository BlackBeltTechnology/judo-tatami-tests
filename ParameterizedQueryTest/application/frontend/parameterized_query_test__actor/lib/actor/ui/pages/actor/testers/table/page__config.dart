part of actor.ui.pages.actor.testers.table;

class ActorTestersTableConfig {
  ActorTestersTableActorTestersTableConfig testersTableConfig = ActorTestersTableActorTestersTableConfig(
    shownRowActions: 1,
    sortColumnIndex: 0,
    sortColumnName: 'attribute',
    sortAsc: true,
  );

  ActorTestersTablePageBackAction backAction;
  ActorTestersTablePageExtendActions extendActions;
  ActorTestersTablePageTitleGenerator titleGenerator;
}
