//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.gardener_info.create_garden.operation_input;

typedef GardenerInfoCreateGardenOperationInputOperationCall = Future<void> Function({
  NavigationState navigation,
  GardenerInfoCreateGardenOperationInputPageStore pageStore,
  GardenPlanStore targetStore,
});

typedef GardenerInfoCreateGardenOperationInputOperationCallSuccess = Future<void> Function({
  NavigationState navigation,
  GardenerInfoCreateGardenOperationInputPageStore pageStore,
  GardenPlanStore targetStore,
});

typedef GardenerInfoCreateGardenOperationInputPageBackAction = Future<void> Function({
  NavigationState navigation,
  GardenerInfoCreateGardenOperationInputPageStore pageStore,
});

typedef GardenerInfoCreateGardenOperationInputPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  GardenerInfoCreateGardenOperationInputPageStore pageStore,
  GardenPlanStore targetStore,
});

typedef GardenerInfoCreateGardenOperationInputPostAddressChanged = Function(dynamic value,
    {GardenerInfoCreateGardenOperationInputPageStore pageStore, GardenPlanStore targetStore});

typedef GardenerInfoCreateGardenOperationInputPostLastMowingDateChanged = Function(dynamic value,
    {GardenerInfoCreateGardenOperationInputPageStore pageStore, GardenPlanStore targetStore});

typedef GardenerInfoCreateGardenOperationInputPostTypeChanged = Function(dynamic value,
    {GardenerInfoCreateGardenOperationInputPageStore pageStore, GardenPlanStore targetStore});

typedef GardenerInfoCreateGardenOperationInputPostDesiredTypeChanged = Function(dynamic value,
    {GardenerInfoCreateGardenOperationInputPageStore pageStore, GardenPlanStore targetStore});

typedef GardenerInfoCreateGardenOperationInputPostPrettyChanged = Function(dynamic value,
    {GardenerInfoCreateGardenOperationInputPageStore pageStore, GardenPlanStore targetStore});
