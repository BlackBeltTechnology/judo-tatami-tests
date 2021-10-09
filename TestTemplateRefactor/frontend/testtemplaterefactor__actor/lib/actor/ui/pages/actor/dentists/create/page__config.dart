part of actor.ui.pages.actor.dentists.create;

class ActorDentistsCreateConfig {
  TableConfig shopsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  TableConfig shopsStrangeNameRelationTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  ActorDentistsCreatePostNameChanged postNameChanged;
  ActorDentistsCreatePageBackAction backAction;
  ActorDentistsCreatePageExtendActions extendActions;
}
