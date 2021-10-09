part of actor.ui.pages.florist_info.decorate_garden.operation_output;

class FloristInfoDecorateGardenOperationOutputConfig {
  TableConfig equipmentTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  TableConfig flowersTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'colour',
  );
  TableConfig redFlowersTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'colour',
  );
  TableConfig extraGnomeTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'hatColour',
  );
  TableConfig gnomeTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'hatColour',
  );
  TableConfig lawnTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'address',
  );
  FloristInfoDecorateGardenOperationOutputPageBackAction backAction;
  FloristInfoDecorateGardenOperationOutputPageExtendActions extendActions;
}
