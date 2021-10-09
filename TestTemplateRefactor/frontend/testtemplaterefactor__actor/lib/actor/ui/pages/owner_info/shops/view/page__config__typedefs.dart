//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestTemplateRefactor::Actor

part of actor.ui.pages.owner_info.shops.view;

typedef OwnerInfoShopsViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  OwnerInfoShopsViewPageStore pageStore,
});

typedef OwnerInfoShopsViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  OwnerInfoShopsViewPageStore pageStore,
  OwnerInfoStore ownerStore,
  StrangePackageNameShopsGiftShopStore targetStore,
});
