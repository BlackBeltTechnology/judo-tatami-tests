//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.actor.gardeners.update;

typedef ActorGardenersUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorGardenersUpdatePageStore pageStore,
});

typedef ActorGardenersUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorGardenersUpdatePageStore pageStore,
  GardenerInfoStore targetStore,
});

typedef ActorGardenersUpdatePostNameChanged = Function(dynamic value, {ActorGardenersUpdatePageStore pageStore, GardenerInfoStore targetStore});
