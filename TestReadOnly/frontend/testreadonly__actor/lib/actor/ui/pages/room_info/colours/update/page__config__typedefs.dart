//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestReadOnly::Actor

part of actor.ui.pages.room_info.colours.update;

typedef RoomInfoColoursUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  RoomInfoColoursUpdatePageStore pageStore,
});

typedef RoomInfoColoursUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  RoomInfoColoursUpdatePageStore pageStore,
  ColourInfoStore targetStore,
});

typedef RoomInfoColoursUpdatePostNameChanged = Function(dynamic value, {RoomInfoColoursUpdatePageStore pageStore, ColourInfoStore targetStore});

typedef RoomInfoColoursUpdatePostRedChanged = Function(dynamic value, {RoomInfoColoursUpdatePageStore pageStore, ColourInfoStore targetStore});

typedef RoomInfoColoursUpdatePostGreenChanged = Function(dynamic value, {RoomInfoColoursUpdatePageStore pageStore, ColourInfoStore targetStore});

typedef RoomInfoColoursUpdatePostBlueChanged = Function(dynamic value, {RoomInfoColoursUpdatePageStore pageStore, ColourInfoStore targetStore});
