part of actor.ui.pages.actor.dentists.update;

class ActorDentistsUpdateConfig {
  TableConfig shopsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  TableConfig shopsStrangeNameRelationTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  ActorDentistsUpdatePostNameChanged postNameChanged;
  ActorDentistsUpdatePageBackAction backAction;
  ActorDentistsUpdatePageExtendActions extendActions;
}
