//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.gardener_info.pick_flowers.operation_output;

typedef GardenerInfoPickFlowersOperationOutputPageBackAction = Future<void> Function({
  NavigationState navigation,
  GardenerInfoPickFlowersOperationOutputPageStore pageStore,
});

typedef GardenerInfoPickFlowersOperationOutputPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  GardenerInfoPickFlowersOperationOutputPageStore pageStore,
  BouquetStore targetStore,
});
