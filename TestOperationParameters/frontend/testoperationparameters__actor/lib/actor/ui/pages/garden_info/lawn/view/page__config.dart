part of actor.ui.pages.garden_info.lawn.view;

class GardenInfoLawnViewConfig {
  TableConfig flowersTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'colour',
  );
  TableConfig gnomeTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'hatColour',
  );
  GardenInfoLawnViewPageBackAction backAction;
  GardenInfoLawnViewPageExtendActions extendActions;
}
