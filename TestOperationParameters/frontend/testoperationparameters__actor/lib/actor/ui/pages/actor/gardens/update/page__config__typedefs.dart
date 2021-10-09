//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.actor.gardens.update;

typedef ActorGardensUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorGardensUpdatePageStore pageStore,
});

typedef ActorGardensUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorGardensUpdatePageStore pageStore,
  GardenInfoStore targetStore,
});

typedef ActorGardensUpdatePostIdChanged = Function(dynamic value, {ActorGardensUpdatePageStore pageStore, GardenInfoStore targetStore});

typedef ActorGardensUpdatePostAddressChanged = Function(dynamic value, {ActorGardensUpdatePageStore pageStore, GardenInfoStore targetStore});

typedef ActorGardensUpdatePostPrettyChanged = Function(dynamic value, {ActorGardensUpdatePageStore pageStore, GardenInfoStore targetStore});

typedef ActorGardensUpdatePostTypeChanged = Function(dynamic value, {ActorGardensUpdatePageStore pageStore, GardenInfoStore targetStore});

typedef ActorGardensUpdatePostLastMowingDateChanged = Function(dynamic value, {ActorGardensUpdatePageStore pageStore, GardenInfoStore targetStore});

typedef ActorGardensUpdatePostDesiredTypeChanged = Function(dynamic value, {ActorGardensUpdatePageStore pageStore, GardenInfoStore targetStore});
