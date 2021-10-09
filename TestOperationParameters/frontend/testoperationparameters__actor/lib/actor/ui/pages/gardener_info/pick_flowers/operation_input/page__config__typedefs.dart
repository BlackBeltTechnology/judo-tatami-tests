//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.gardener_info.pick_flowers.operation_input;

typedef GardenerInfoPickFlowersOperationInputOperationCall = Future<void> Function({
  NavigationState navigation,
  GardenerInfoPickFlowersOperationInputPageStore pageStore,
  GardenInfoStore targetStore,
});

typedef GardenerInfoPickFlowersOperationInputOperationCallSuccess = Future<void> Function({
  NavigationState navigation,
  GardenerInfoPickFlowersOperationInputPageStore pageStore,
  GardenInfoStore targetStore,
});

typedef GardenerInfoPickFlowersOperationInputPageBackAction = Future<void> Function({
  NavigationState navigation,
  GardenerInfoPickFlowersOperationInputPageStore pageStore,
});

typedef GardenerInfoPickFlowersOperationInputPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  GardenerInfoPickFlowersOperationInputPageStore pageStore,
  GardenInfoStore targetStore,
});

typedef GardenerInfoPickFlowersOperationInputPostDesiredTypeChanged = Function(dynamic value,
    {GardenerInfoPickFlowersOperationInputPageStore pageStore, GardenInfoStore targetStore});

typedef GardenerInfoPickFlowersOperationInputPostTypeChanged = Function(dynamic value,
    {GardenerInfoPickFlowersOperationInputPageStore pageStore, GardenInfoStore targetStore});

typedef GardenerInfoPickFlowersOperationInputPostIdChanged = Function(dynamic value,
    {GardenerInfoPickFlowersOperationInputPageStore pageStore, GardenInfoStore targetStore});

typedef GardenerInfoPickFlowersOperationInputPostLastMowingDateChanged = Function(dynamic value,
    {GardenerInfoPickFlowersOperationInputPageStore pageStore, GardenInfoStore targetStore});

typedef GardenerInfoPickFlowersOperationInputPostAddressChanged = Function(dynamic value,
    {GardenerInfoPickFlowersOperationInputPageStore pageStore, GardenInfoStore targetStore});

typedef GardenerInfoPickFlowersOperationInputPostPrettyChanged = Function(dynamic value,
    {GardenerInfoPickFlowersOperationInputPageStore pageStore, GardenInfoStore targetStore});
