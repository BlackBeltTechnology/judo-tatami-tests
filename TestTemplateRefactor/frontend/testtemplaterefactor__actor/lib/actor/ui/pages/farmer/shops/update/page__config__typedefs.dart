//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestTemplateRefactor::Actor

part of actor.ui.pages.farmer.shops.update;

typedef FarmerShopsUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  FarmerShopsUpdatePageStore pageStore,
});

typedef FarmerShopsUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  FarmerShopsUpdatePageStore pageStore,
  StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore,
});

typedef FarmerShopsUpdatePostNameChanged = Function(dynamic value,
    {FarmerShopsUpdatePageStore pageStore, StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore});
