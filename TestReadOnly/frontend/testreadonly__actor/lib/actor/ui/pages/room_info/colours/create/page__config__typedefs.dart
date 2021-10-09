//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestReadOnly::Actor

part of actor.ui.pages.room_info.colours.create;

typedef RoomInfoColoursCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  RoomInfoColoursCreatePageStore pageStore,
});

typedef RoomInfoColoursCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  RoomInfoColoursCreatePageStore pageStore,
  RoomInfoStore ownerStore,
  ColourInfoStore targetStore,
});

typedef RoomInfoColoursCreatePostNameChanged = Function(dynamic value, {RoomInfoColoursCreatePageStore pageStore, ColourInfoStore targetStore});

typedef RoomInfoColoursCreatePostRedChanged = Function(dynamic value, {RoomInfoColoursCreatePageStore pageStore, ColourInfoStore targetStore});

typedef RoomInfoColoursCreatePostGreenChanged = Function(dynamic value, {RoomInfoColoursCreatePageStore pageStore, ColourInfoStore targetStore});

typedef RoomInfoColoursCreatePostBlueChanged = Function(dynamic value, {RoomInfoColoursCreatePageStore pageStore, ColourInfoStore targetStore});
