part of actor.ui.pages.actor.gardens.view;

class ActorGardensViewConfig {
  TableConfig daisiesTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'colour',
  );
  TableConfig delicateFlowersTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'colour',
  );
  TableConfig flowersTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'colour',
  );
  TableConfig redFlowersTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'colour',
  );
  TableConfig workingEquipmentTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  TableConfig gnomeTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'hatColour',
  );
  TableConfig lawnTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'address',
  );
  ActorGardensViewPageBackAction backAction;
  ActorGardensViewPageExtendActions extendActions;
}
