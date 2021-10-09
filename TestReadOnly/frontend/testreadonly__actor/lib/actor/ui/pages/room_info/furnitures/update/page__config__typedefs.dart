//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestReadOnly::Actor

part of actor.ui.pages.room_info.furnitures.update;

typedef RoomInfoFurnituresUpdatePageBackAction = Future<void> Function({
  NavigationState navigation,
  RoomInfoFurnituresUpdatePageStore pageStore,
});

typedef RoomInfoFurnituresUpdatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  RoomInfoFurnituresUpdatePageStore pageStore,
  FurnitureInfoStore targetStore,
});

typedef RoomInfoFurnituresUpdatePostNameChanged = Function(dynamic value, {RoomInfoFurnituresUpdatePageStore pageStore, FurnitureInfoStore targetStore});

typedef RoomInfoFurnituresUpdatePostPriceChanged = Function(dynamic value, {RoomInfoFurnituresUpdatePageStore pageStore, FurnitureInfoStore targetStore});

typedef RoomInfoFurnituresUpdatePostMaterialChanged = Function(dynamic value, {RoomInfoFurnituresUpdatePageStore pageStore, FurnitureInfoStore targetStore});

typedef RoomInfoFurnituresUpdatePostSelectMaterialChanged = Function(dynamic value,
    {RoomInfoFurnituresUpdatePageStore pageStore, FurnitureInfoStore targetStore});
