//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestReadOnly::Actor

part of actor.ui.pages.actor.doors.create;

typedef ActorDoorsCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorDoorsCreatePageStore pageStore,
});

typedef ActorDoorsCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorDoorsCreatePageStore pageStore,
  DoorInfoStore targetStore,
});

typedef ActorDoorsCreatePostMaterialChanged = Function(dynamic value, {ActorDoorsCreatePageStore pageStore, DoorInfoStore targetStore});

typedef ActorDoorsCreatePostSignChanged = Function(dynamic value, {ActorDoorsCreatePageStore pageStore, DoorInfoStore targetStore});

typedef ActorDoorsCreatePostSelectMaterialChanged = Function(dynamic value, {ActorDoorsCreatePageStore pageStore, DoorInfoStore targetStore});
