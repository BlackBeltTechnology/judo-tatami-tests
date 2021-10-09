//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.actor.gardens.create;

typedef ActorGardensCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorGardensCreatePageStore pageStore,
});

typedef ActorGardensCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorGardensCreatePageStore pageStore,
  GardenInfoStore targetStore,
});

typedef ActorGardensCreatePostDesiredTypeChanged = Function(dynamic value, {ActorGardensCreatePageStore pageStore, GardenInfoStore targetStore});

typedef ActorGardensCreatePostTypeChanged = Function(dynamic value, {ActorGardensCreatePageStore pageStore, GardenInfoStore targetStore});

typedef ActorGardensCreatePostIdChanged = Function(dynamic value, {ActorGardensCreatePageStore pageStore, GardenInfoStore targetStore});

typedef ActorGardensCreatePostLastMowingDateChanged = Function(dynamic value, {ActorGardensCreatePageStore pageStore, GardenInfoStore targetStore});

typedef ActorGardensCreatePostAddressChanged = Function(dynamic value, {ActorGardensCreatePageStore pageStore, GardenInfoStore targetStore});

typedef ActorGardensCreatePostPrettyChanged = Function(dynamic value, {ActorGardensCreatePageStore pageStore, GardenInfoStore targetStore});
