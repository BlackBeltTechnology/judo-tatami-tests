part of actor.ui.pages.actor.hair_dressers.update;

class ActorHairDressersUpdateConfig {
  TableConfig shopsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  ActorHairDressersUpdatePostNameChanged postNameChanged;
  ActorHairDressersUpdatePageBackAction backAction;
  ActorHairDressersUpdatePageExtendActions extendActions;
}
