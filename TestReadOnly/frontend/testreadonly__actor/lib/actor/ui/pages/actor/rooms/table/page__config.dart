part of actor.ui.pages.actor.rooms.table;

class ActorRoomsTableConfig {
  TableConfig roomsTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  ActorRoomsTablePageBackAction backAction;
  ActorRoomsTablePageExtendActions extendActions;
}
