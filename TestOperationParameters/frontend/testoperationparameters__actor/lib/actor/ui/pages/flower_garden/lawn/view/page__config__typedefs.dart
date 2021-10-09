//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.flower_garden.lawn.view;

typedef FlowerGardenLawnViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  FlowerGardenLawnViewPageStore pageStore,
});

typedef FlowerGardenLawnViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  FlowerGardenLawnViewPageStore pageStore,
  FlowerGardenStore ownerStore,
  LawnStore targetStore,
});
