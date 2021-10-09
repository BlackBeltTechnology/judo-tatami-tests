//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestReadOnly::Actor

part of actor.ui.pages.room_info.front_door.update;

typedef RoomInfoFrontDoorUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  RoomInfoFrontDoorUpdatePageStore pageStore,
});

typedef RoomInfoFrontDoorUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  RoomInfoFrontDoorUpdatePageStore pageStore,
  DoorInfoStore targetStore,
});

typedef RoomInfoFrontDoorUpdatePostMaterialChanged = Function(dynamic value, {RoomInfoFrontDoorUpdatePageStore pageStore, DoorInfoStore targetStore});

typedef RoomInfoFrontDoorUpdatePostSignChanged = Function(dynamic value, {RoomInfoFrontDoorUpdatePageStore pageStore, DoorInfoStore targetStore});

typedef RoomInfoFrontDoorUpdatePostSelectMaterialChanged = Function(dynamic value, {RoomInfoFrontDoorUpdatePageStore pageStore, DoorInfoStore targetStore});
