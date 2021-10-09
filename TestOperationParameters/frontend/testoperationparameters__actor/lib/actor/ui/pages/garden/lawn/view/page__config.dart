part of actor.ui.pages.garden.lawn.view;

class GardenLawnViewConfig {
  TableConfig flowersTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'colour',
  );
  TableConfig gnomeTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'hatColour',
  );
  GardenLawnViewPageBackAction backAction;
  GardenLawnViewPageExtendActions extendActions;
}
