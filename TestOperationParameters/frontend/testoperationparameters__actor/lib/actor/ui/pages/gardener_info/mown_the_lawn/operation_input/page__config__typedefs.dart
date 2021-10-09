//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.gardener_info.mown_the_lawn.operation_input;

typedef GardenerInfoMownTheLawnOperationInputOperationCall = Future<void> Function({
  NavigationState navigation,
  GardenerInfoMownTheLawnOperationInputPageStore pageStore,
  LawnStore targetStore,
});

typedef GardenerInfoMownTheLawnOperationInputOperationCallSuccess = Future<void> Function({
  NavigationState navigation,
  GardenerInfoMownTheLawnOperationInputPageStore pageStore,
  LawnStore targetStore,
});

typedef GardenerInfoMownTheLawnOperationInputPageBackAction = Future<void> Function({
  NavigationState navigation,
  GardenerInfoMownTheLawnOperationInputPageStore pageStore,
});

typedef GardenerInfoMownTheLawnOperationInputPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  GardenerInfoMownTheLawnOperationInputPageStore pageStore,
  LawnStore targetStore,
});

typedef GardenerInfoMownTheLawnOperationInputPostLastMowingDateChanged = Function(dynamic value,
    {GardenerInfoMownTheLawnOperationInputPageStore pageStore, LawnStore targetStore});

typedef GardenerInfoMownTheLawnOperationInputPostIdChanged = Function(dynamic value,
    {GardenerInfoMownTheLawnOperationInputPageStore pageStore, LawnStore targetStore});

typedef GardenerInfoMownTheLawnOperationInputPostAddressChanged = Function(dynamic value,
    {GardenerInfoMownTheLawnOperationInputPageStore pageStore, LawnStore targetStore});

typedef GardenerInfoMownTheLawnOperationInputPostPurposeChanged = Function(dynamic value,
    {GardenerInfoMownTheLawnOperationInputPageStore pageStore, LawnStore targetStore});
