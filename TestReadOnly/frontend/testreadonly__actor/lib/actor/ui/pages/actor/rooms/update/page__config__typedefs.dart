//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestReadOnly::Actor

part of actor.ui.pages.actor.rooms.update;

typedef ActorRoomsUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorRoomsUpdatePageStore pageStore,
});

typedef ActorRoomsUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorRoomsUpdatePageStore pageStore,
  RoomInfoStore targetStore,
});

typedef ActorRoomsUpdatePostFeedbackAllowedChanged = Function(dynamic value, {ActorRoomsUpdatePageStore pageStore, RoomInfoStore targetStore});

typedef ActorRoomsUpdatePostUpdateDoorsChanged = Function(dynamic value, {ActorRoomsUpdatePageStore pageStore, RoomInfoStore targetStore});

typedef ActorRoomsUpdatePostNameChanged = Function(dynamic value, {ActorRoomsUpdatePageStore pageStore, RoomInfoStore targetStore});

typedef ActorRoomsUpdatePostAreaChanged = Function(dynamic value, {ActorRoomsUpdatePageStore pageStore, RoomInfoStore targetStore});

typedef ActorRoomsUpdatePostBuiltChanged = Function(dynamic value, {ActorRoomsUpdatePageStore pageStore, RoomInfoStore targetStore});

typedef ActorRoomsUpdatePostCozyChanged = Function(dynamic value, {ActorRoomsUpdatePageStore pageStore, RoomInfoStore targetStore});

typedef ActorRoomsUpdatePostHappyFeedbackChanged = Function(dynamic value, {ActorRoomsUpdatePageStore pageStore, RoomInfoStore targetStore});

typedef ActorRoomsUpdatePostStyleChanged = Function(dynamic value, {ActorRoomsUpdatePageStore pageStore, RoomInfoStore targetStore});

typedef ActorRoomsUpdatePostFurnishedChanged = Function(dynamic value, {ActorRoomsUpdatePageStore pageStore, RoomInfoStore targetStore});

typedef ActorRoomsUpdatePostUncomfyChanged = Function(dynamic value, {ActorRoomsUpdatePageStore pageStore, RoomInfoStore targetStore});

typedef ActorRoomsUpdatePostSadFeedbackChanged = Function(dynamic value, {ActorRoomsUpdatePageStore pageStore, RoomInfoStore targetStore});
