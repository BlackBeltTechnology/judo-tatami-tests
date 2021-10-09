part of actor.ui.pages.actor.rooms.view;

class ActorRoomsViewConfig {
  TableConfig coloursTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  TableConfig furnituresTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  TableConfig frontDoorTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'sign',
  );
  TableConfig backDoorTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'sign',
  );
  ActorRoomsViewPageBackAction backAction;
  ActorRoomsViewPageExtendActions extendActions;
}
