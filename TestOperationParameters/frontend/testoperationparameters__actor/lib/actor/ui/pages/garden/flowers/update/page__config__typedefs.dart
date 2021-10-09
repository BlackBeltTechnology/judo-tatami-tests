//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.garden.flowers.update;

typedef GardenFlowersUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  GardenFlowersUpdatePageStore pageStore,
});

typedef GardenFlowersUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  GardenFlowersUpdatePageStore pageStore,
  FlowerStore targetStore,
});

typedef GardenFlowersUpdatePostColourChanged = Function(dynamic value, {GardenFlowersUpdatePageStore pageStore, FlowerStore targetStore});

typedef GardenFlowersUpdatePostTypeChanged = Function(dynamic value, {GardenFlowersUpdatePageStore pageStore, FlowerStore targetStore});
