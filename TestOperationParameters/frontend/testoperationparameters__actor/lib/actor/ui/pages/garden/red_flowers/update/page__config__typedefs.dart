//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.garden.red_flowers.update;

typedef GardenRedFlowersUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  GardenRedFlowersUpdatePageStore pageStore,
});

typedef GardenRedFlowersUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  GardenRedFlowersUpdatePageStore pageStore,
  FlowerStore targetStore,
});

typedef GardenRedFlowersUpdatePostColourChanged = Function(dynamic value, {GardenRedFlowersUpdatePageStore pageStore, FlowerStore targetStore});

typedef GardenRedFlowersUpdatePostTypeChanged = Function(dynamic value, {GardenRedFlowersUpdatePageStore pageStore, FlowerStore targetStore});
