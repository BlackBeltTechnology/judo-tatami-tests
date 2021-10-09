//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.bouquet.red_flowers.view;

typedef BouquetRedFlowersViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  BouquetRedFlowersViewPageStore pageStore,
});

typedef BouquetRedFlowersViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  BouquetRedFlowersViewPageStore pageStore,
  BouquetStore ownerStore,
  FlowerStore targetStore,
});
