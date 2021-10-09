//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.bouquet.flowers.update;

typedef BouquetFlowersUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  BouquetFlowersUpdatePageStore pageStore,
});

typedef BouquetFlowersUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  BouquetFlowersUpdatePageStore pageStore,
  FlowerStore targetStore,
});

typedef BouquetFlowersUpdatePostColourChanged = Function(dynamic value, {BouquetFlowersUpdatePageStore pageStore, FlowerStore targetStore});

typedef BouquetFlowersUpdatePostTypeChanged = Function(dynamic value, {BouquetFlowersUpdatePageStore pageStore, FlowerStore targetStore});
