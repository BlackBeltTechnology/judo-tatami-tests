//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestReadOnly::Actor

part of actor.ui.pages.room_info.front_door.view;

typedef RoomInfoFrontDoorViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  RoomInfoFrontDoorViewPageStore pageStore,
});

typedef RoomInfoFrontDoorViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  RoomInfoFrontDoorViewPageStore pageStore,
  RoomInfoStore ownerStore,
  DoorInfoStore targetStore,
});
