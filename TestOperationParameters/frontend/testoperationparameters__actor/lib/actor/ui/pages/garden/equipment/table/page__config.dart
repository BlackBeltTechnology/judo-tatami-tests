part of actor.ui.pages.garden.equipment.table;

class GardenEquipmentTableConfig {
  TableConfig equipmentTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  GardenEquipmentTablePageBackAction backAction;
  GardenEquipmentTablePageExtendActions extendActions;
}
