//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.gardener_info.grow_flowers.operation_input;

typedef GardenerInfoGrowFlowersOperationInputOperationCall = Future<void> Function({
  NavigationState navigation,
  GardenerInfoGrowFlowersOperationInputPageStore pageStore,
  GardenInfoStore targetStore,
});

typedef GardenerInfoGrowFlowersOperationInputOperationCallSuccess = Future<void> Function({
  NavigationState navigation,
  GardenerInfoGrowFlowersOperationInputPageStore pageStore,
  GardenInfoStore targetStore,
});

typedef GardenerInfoGrowFlowersOperationInputPageBackAction = Future<void> Function({
  NavigationState navigation,
  GardenerInfoGrowFlowersOperationInputPageStore pageStore,
});

typedef GardenerInfoGrowFlowersOperationInputPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  GardenerInfoGrowFlowersOperationInputPageStore pageStore,
  GardenInfoStore targetStore,
});

typedef GardenerInfoGrowFlowersOperationInputPostDesiredTypeChanged = Function(dynamic value,
    {GardenerInfoGrowFlowersOperationInputPageStore pageStore, GardenInfoStore targetStore});

typedef GardenerInfoGrowFlowersOperationInputPostTypeChanged = Function(dynamic value,
    {GardenerInfoGrowFlowersOperationInputPageStore pageStore, GardenInfoStore targetStore});

typedef GardenerInfoGrowFlowersOperationInputPostIdChanged = Function(dynamic value,
    {GardenerInfoGrowFlowersOperationInputPageStore pageStore, GardenInfoStore targetStore});

typedef GardenerInfoGrowFlowersOperationInputPostLastMowingDateChanged = Function(dynamic value,
    {GardenerInfoGrowFlowersOperationInputPageStore pageStore, GardenInfoStore targetStore});

typedef GardenerInfoGrowFlowersOperationInputPostAddressChanged = Function(dynamic value,
    {GardenerInfoGrowFlowersOperationInputPageStore pageStore, GardenInfoStore targetStore});

typedef GardenerInfoGrowFlowersOperationInputPostPrettyChanged = Function(dynamic value,
    {GardenerInfoGrowFlowersOperationInputPageStore pageStore, GardenInfoStore targetStore});
