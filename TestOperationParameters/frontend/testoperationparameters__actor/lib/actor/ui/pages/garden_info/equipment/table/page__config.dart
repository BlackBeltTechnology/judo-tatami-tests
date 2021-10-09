part of actor.ui.pages.garden_info.equipment.table;

class GardenInfoEquipmentTableConfig {
  TableConfig equipmentTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  GardenInfoEquipmentTablePageBackAction backAction;
  GardenInfoEquipmentTablePageExtendActions extendActions;
}
