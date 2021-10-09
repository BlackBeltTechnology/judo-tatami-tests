part of actor.ui.pages.flower_garden.lawn.view;

class FlowerGardenLawnViewConfig {
  TableConfig flowersTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'colour',
  );
  TableConfig gnomeTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'hatColour',
  );
  FlowerGardenLawnViewPageBackAction backAction;
  FlowerGardenLawnViewPageExtendActions extendActions;
}
