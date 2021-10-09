//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestTemplateRefactor::Actor

part of actor.ui.pages.hair_dresser.shops.view;

typedef HairDresserShopsViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  HairDresserShopsViewPageStore pageStore,
});

typedef HairDresserShopsViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  HairDresserShopsViewPageStore pageStore,
  HairDresserStore ownerStore,
  StrangePackageNameShopsServicesHairSalonStore targetStore,
});
