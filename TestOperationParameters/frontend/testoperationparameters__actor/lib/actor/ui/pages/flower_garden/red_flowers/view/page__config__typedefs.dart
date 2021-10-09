//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.flower_garden.red_flowers.view;

typedef FlowerGardenRedFlowersViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  FlowerGardenRedFlowersViewPageStore pageStore,
});

typedef FlowerGardenRedFlowersViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  FlowerGardenRedFlowersViewPageStore pageStore,
  FlowerGardenStore ownerStore,
  FlowerInfoStore targetStore,
});
