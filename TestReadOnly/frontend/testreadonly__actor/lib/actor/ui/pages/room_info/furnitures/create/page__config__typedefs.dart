//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.pageContainers.?[layoutType.original]
// Path expression: #pageStoreConfigTypeDefPath(#self.owner)
// Overwrite: true
// Template name: flutter/lib/ui/pages/page/page__config__typedefs.dart.hbs
// Application: TestReadOnly::Actor

part of actor.ui.pages.room_info.furnitures.create;

typedef RoomInfoFurnituresCreatePageBackAction = Future<void> Function({
  NavigationState navigation,
  RoomInfoFurnituresCreatePageStore pageStore,
});

typedef RoomInfoFurnituresCreatePageExtendActions = List<Widget> Function(
  List<Widget> originalListOfActions, {
  BuildContext context,
  NavigationState navigation,
  RoomInfoFurnituresCreatePageStore pageStore,
  RoomInfoStore ownerStore,
  FurnitureInfoStore targetStore,
});

typedef RoomInfoFurnituresCreatePostNameChanged = Function(dynamic value, {RoomInfoFurnituresCreatePageStore pageStore, FurnitureInfoStore targetStore});

typedef RoomInfoFurnituresCreatePostPriceChanged = Function(dynamic value, {RoomInfoFurnituresCreatePageStore pageStore, FurnitureInfoStore targetStore});

typedef RoomInfoFurnituresCreatePostMaterialChanged = Function(dynamic value, {RoomInfoFurnituresCreatePageStore pageStore, FurnitureInfoStore targetStore});

typedef RoomInfoFurnituresCreatePostSelectMaterialChanged = Function(dynamic value,
    {RoomInfoFurnituresCreatePageStore pageStore, FurnitureInfoStore targetStore});
