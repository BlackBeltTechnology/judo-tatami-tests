part of actor.ui.pages.actor.hair_dressers.create;

class ActorHairDressersCreateConfig {
  TableConfig shopsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  ActorHairDressersCreatePostNameChanged postNameChanged;
  ActorHairDressersCreatePageBackAction backAction;
  ActorHairDressersCreatePageExtendActions extendActions;
}
