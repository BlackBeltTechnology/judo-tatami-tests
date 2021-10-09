//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.ui.pages.garden_info.lawn.view;

typedef GardenInfoLawnViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  GardenInfoLawnViewPageStore pageStore,
});

typedef GardenInfoLawnViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  GardenInfoLawnViewPageStore pageStore,
  GardenInfoStore ownerStore,
  LawnStore targetStore,
});
