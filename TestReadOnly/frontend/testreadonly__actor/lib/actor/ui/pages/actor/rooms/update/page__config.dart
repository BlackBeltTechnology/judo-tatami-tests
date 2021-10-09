part of actor.ui.pages.actor.rooms.update;

class ActorRoomsUpdateConfig {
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
  ActorRoomsUpdatePostFeedbackAllowedChanged postFeedbackAllowedChanged;
  ActorRoomsUpdatePostUpdateDoorsChanged postUpdateDoorsChanged;
  ActorRoomsUpdatePostNameChanged postNameChanged;
  ActorRoomsUpdatePostAreaChanged postAreaChanged;
  ActorRoomsUpdatePostBuiltChanged postBuiltChanged;
  ActorRoomsUpdatePostCozyChanged postCozyChanged;
  ActorRoomsUpdatePostHappyFeedbackChanged postHappyFeedbackChanged;
  ActorRoomsUpdatePostStyleChanged postStyleChanged;
  ActorRoomsUpdatePostFurnishedChanged postFurnishedChanged;
  ActorRoomsUpdatePostUncomfyChanged postUncomfyChanged;
  ActorRoomsUpdatePostSadFeedbackChanged postSadFeedbackChanged;
  ActorRoomsUpdatePageBackAction backAction;
  ActorRoomsUpdatePageExtendActions extendActions;
}
