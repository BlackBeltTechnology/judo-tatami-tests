//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestReadOnly::Actor

part of actor.ui.pages.colour_info.door_info.view;

typedef ColourInfoDoorInfoViewPageBackAction = Future<void> Function({
  NavigationState navigation,
  ColourInfoDoorInfoViewPageStore pageStore,
});

typedef ColourInfoDoorInfoViewPageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  ColourInfoDoorInfoViewPageStore pageStore,
  ColourInfoStore ownerStore,
  DoorInfoStore targetStore,
});
