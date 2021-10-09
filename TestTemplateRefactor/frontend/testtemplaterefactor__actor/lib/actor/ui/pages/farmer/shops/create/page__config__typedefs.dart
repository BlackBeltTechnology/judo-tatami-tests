//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestTemplateRefactor::Actor

part of actor.ui.pages.farmer.shops.create;

typedef FarmerShopsCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  FarmerShopsCreatePageStore pageStore,
});

typedef FarmerShopsCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  FarmerShopsCreatePageStore pageStore,
  FarmerStore ownerStore,
  StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore,
});

typedef FarmerShopsCreatePostNameChanged = Function(dynamic value,
    {FarmerShopsCreatePageStore pageStore, StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore targetStore});
