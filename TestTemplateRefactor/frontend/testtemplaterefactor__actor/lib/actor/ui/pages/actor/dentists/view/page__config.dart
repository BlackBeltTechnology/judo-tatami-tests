part of actor.ui.pages.actor.dentists.view;

class ActorDentistsViewConfig {
  TableConfig shopsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  TableConfig shopsStrangeNameRelationTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  ActorDentistsViewPageBackAction backAction;
  ActorDentistsViewPageExtendActions extendActions;
}
