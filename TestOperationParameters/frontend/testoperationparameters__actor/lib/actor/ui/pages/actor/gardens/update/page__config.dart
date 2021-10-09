part of actor.ui.pages.actor.gardens.update;

class ActorGardensUpdateConfig {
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
  ActorGardensUpdatePostIdChanged postIdChanged;
  ActorGardensUpdatePostAddressChanged postAddressChanged;
  ActorGardensUpdatePostPrettyChanged postPrettyChanged;
  ActorGardensUpdatePostTypeChanged postTypeChanged;
  ActorGardensUpdatePostLastMowingDateChanged postLastMowingDateChanged;
  ActorGardensUpdatePostDesiredTypeChanged postDesiredTypeChanged;
  ActorGardensUpdatePageBackAction backAction;
  ActorGardensUpdatePageExtendActions extendActions;
}
