//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.garden.flowers.create;

typedef GardenFlowersCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  GardenFlowersCreatePageStore pageStore,
});

typedef GardenFlowersCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  GardenFlowersCreatePageStore pageStore,
  GardenStore ownerStore,
  FlowerStore targetStore,
});

typedef GardenFlowersCreatePostColourChanged = Function(dynamic value, {GardenFlowersCreatePageStore pageStore, FlowerStore targetStore});

typedef GardenFlowersCreatePostTypeChanged = Function(dynamic value, {GardenFlowersCreatePageStore pageStore, FlowerStore targetStore});
