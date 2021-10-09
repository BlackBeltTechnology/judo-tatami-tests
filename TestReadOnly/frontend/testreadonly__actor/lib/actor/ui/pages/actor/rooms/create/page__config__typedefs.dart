//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestReadOnly::Actor

part of actor.ui.pages.actor.rooms.create;

typedef ActorRoomsCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorRoomsCreatePageStore pageStore,
});

typedef ActorRoomsCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorRoomsCreatePageStore pageStore,
  RoomInfoStore targetStore,
});

typedef ActorRoomsCreatePostNameChanged = Function(dynamic value, {ActorRoomsCreatePageStore pageStore, RoomInfoStore targetStore});

typedef ActorRoomsCreatePostAreaChanged = Function(dynamic value, {ActorRoomsCreatePageStore pageStore, RoomInfoStore targetStore});

typedef ActorRoomsCreatePostBuiltChanged = Function(dynamic value, {ActorRoomsCreatePageStore pageStore, RoomInfoStore targetStore});

typedef ActorRoomsCreatePostFurnishedChanged = Function(dynamic value, {ActorRoomsCreatePageStore pageStore, RoomInfoStore targetStore});

typedef ActorRoomsCreatePostStyleChanged = Function(dynamic value, {ActorRoomsCreatePageStore pageStore, RoomInfoStore targetStore});

typedef ActorRoomsCreatePostFeedbackAllowedChanged = Function(dynamic value, {ActorRoomsCreatePageStore pageStore, RoomInfoStore targetStore});
