//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.flower_garden.flowers.view;

typedef FlowerGardenFlowersViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  FlowerGardenFlowersViewPageStore pageStore,
});

typedef FlowerGardenFlowersViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  FlowerGardenFlowersViewPageStore pageStore,
  FlowerGardenStore ownerStore,
  FlowerInfoStore targetStore,
});
