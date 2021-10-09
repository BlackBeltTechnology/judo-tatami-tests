//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.garden.extra_gnome.view;

typedef GardenExtraGnomeViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  GardenExtraGnomeViewPageStore pageStore,
});

typedef GardenExtraGnomeViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  GardenExtraGnomeViewPageStore pageStore,
  GardenStore ownerStore,
  GnomeStore targetStore,
});
