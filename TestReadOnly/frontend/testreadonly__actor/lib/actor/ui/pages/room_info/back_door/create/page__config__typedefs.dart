//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestReadOnly::Actor

part of actor.ui.pages.room_info.back_door.create;

typedef RoomInfoBackDoorCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  RoomInfoBackDoorCreatePageStore pageStore,
});

typedef RoomInfoBackDoorCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  RoomInfoBackDoorCreatePageStore pageStore,
  RoomInfoStore ownerStore,
  DoorInfoStore targetStore,
});

typedef RoomInfoBackDoorCreatePostMaterialChanged = Function(dynamic value, {RoomInfoBackDoorCreatePageStore pageStore, DoorInfoStore targetStore});

typedef RoomInfoBackDoorCreatePostSignChanged = Function(dynamic value, {RoomInfoBackDoorCreatePageStore pageStore, DoorInfoStore targetStore});

typedef RoomInfoBackDoorCreatePostSelectMaterialChanged = Function(dynamic value, {RoomInfoBackDoorCreatePageStore pageStore, DoorInfoStore targetStore});
