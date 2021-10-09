//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestReadOnly::Actor

part of actor.ui.pages.room_info.back_door.view;

typedef RoomInfoBackDoorViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  RoomInfoBackDoorViewPageStore pageStore,
});

typedef RoomInfoBackDoorViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  RoomInfoBackDoorViewPageStore pageStore,
  RoomInfoStore ownerStore,
  DoorInfoStore targetStore,
});
