//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.bouquet.flowers.create;

typedef BouquetFlowersCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  BouquetFlowersCreatePageStore pageStore,
});

typedef BouquetFlowersCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  BouquetFlowersCreatePageStore pageStore,
  BouquetStore ownerStore,
  FlowerStore targetStore,
});

typedef BouquetFlowersCreatePostColourChanged = Function(dynamic value, {BouquetFlowersCreatePageStore pageStore, FlowerStore targetStore});

typedef BouquetFlowersCreatePostTypeChanged = Function(dynamic value, {BouquetFlowersCreatePageStore pageStore, FlowerStore targetStore});
