part of actor.ui.pages.actor.rooms.create;

class ActorRoomsCreateConfig {
  TableConfig coloursTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  TableConfig furnituresTableConfig = TableConfig(
    sortColumnIndex: 0,
    sortColumnName: 'name',
  );
  TableConfig backDoorTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'sign',
  );
  TableConfig frontDoorTableConfig = TableConfig(
    sortColumnIndex: 1,
    sortColumnName: 'sign',
  );
  ActorRoomsCreatePostNameChanged postNameChanged;
  ActorRoomsCreatePostAreaChanged postAreaChanged;
  ActorRoomsCreatePostBuiltChanged postBuiltChanged;
  ActorRoomsCreatePostFurnishedChanged postFurnishedChanged;
  ActorRoomsCreatePostStyleChanged postStyleChanged;
  ActorRoomsCreatePostFeedbackAllowedChanged postFeedbackAllowedChanged;
  ActorRoomsCreatePageBackAction backAction;
  ActorRoomsCreatePageExtendActions extendActions;
}
