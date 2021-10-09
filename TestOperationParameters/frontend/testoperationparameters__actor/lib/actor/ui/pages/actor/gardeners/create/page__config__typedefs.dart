//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.actor.gardeners.create;

typedef ActorGardenersCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  ActorGardenersCreatePageStore pageStore,
});

typedef ActorGardenersCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ActorGardenersCreatePageStore pageStore,
  GardenerInfoStore targetStore,
});

typedef ActorGardenersCreatePostNameChanged = Function(dynamic value, {ActorGardenersCreatePageStore pageStore, GardenerInfoStore targetStore});
