//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.bouquet_plan.roses.view;

typedef BouquetPlanRosesViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  BouquetPlanRosesViewPageStore pageStore,
});

typedef BouquetPlanRosesViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  BouquetPlanRosesViewPageStore pageStore,
  BouquetPlanStore ownerStore,
  FlowerInfoStore targetStore,
});
