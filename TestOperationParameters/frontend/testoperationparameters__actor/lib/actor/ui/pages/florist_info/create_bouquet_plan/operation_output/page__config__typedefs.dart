//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.florist_info.create_bouquet_plan.operation_output;

typedef FloristInfoCreateBouquetPlanOperationOutputPageBackAction = Future<void> Function({
  NavigationState navigation,
  FloristInfoCreateBouquetPlanOperationOutputPageStore pageStore,
});

typedef FloristInfoCreateBouquetPlanOperationOutputPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  FloristInfoCreateBouquetPlanOperationOutputPageStore pageStore,
  BouquetPlanStore targetStore,
});
