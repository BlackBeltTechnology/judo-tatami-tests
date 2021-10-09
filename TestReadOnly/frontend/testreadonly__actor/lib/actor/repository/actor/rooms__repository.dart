//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestReadOnly::Actor
//
//   Relation: rooms
//   Relation owner: TestReadOnly::Actor
//   Relation target: TestReadOnly::RoomInfo
//   Access: true
//
//    Relation: TestReadOnly::Actor.rooms (TestReadOnly::RoomInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestReadOnly::RoomInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForRooms {
  /// GET Collection (Access)
  Future<List<RoomInfoStore>> testReadOnlyActorRoomsList(
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, RoomInfoStore lastItem, bool reverse}) async {
    var queryCustomizer = TestReadOnlyExtensionQueryCustomizerRoomInfo();
    var seek = TestReadOnlyExtensionSeekRoomInfo();

    var orderBy = TestReadOnlyExtensionOrderingTypeRoomInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestReadOnlyExtensionOrderingTypeRoomInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'area') {
          var filter = repository_filters[filter_key.Double](element);
          queryCustomizer.area.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'built') {
          var filter = repository_filters[filter_key.Timestamp](element);
          queryCustomizer.built.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'cozy') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.cozy.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'feedbackAllowed') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.feedbackAllowed.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'furnished') {
          var filter = repository_filters[filter_key.Date](element);
          queryCustomizer.furnished.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'goodbye') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.goodbye.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'happyFeedback') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.happyFeedback.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'message') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.message.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'moreInfo') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.moreInfo.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'name') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.name.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'sadFeedback') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.sadFeedback.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'style') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.style.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'uncomfy') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.uncomfy.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'updateDoors') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.updateDoors.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'welcome') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.welcome.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestReadOnlyOptionalTransferobjecttypesRoomInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> roomInfoListResponse = await locator<JudoApiClient>().testReadOnlyActorListRooms(null, input: queryCustomizer.toJson());
    return roomInfoListResponse.map<RoomInfoStore>(ActorRepositoryStoreMapper.createRoomInfoStoreFromTestReadOnlyRoomInfo).toList();
  }

  /// CREATE (Access)
  Future<RoomInfoStore> testReadOnlyActorRoomsCreate(RoomInfoStore target) async {
    final roomInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestReadOnlyRoomInfoForCreateAndUpdateFromRoomInfoStore(target);
    final roomInfoResponse = await locator<JudoApiClient>().testReadOnlyActorCreateInstanceRooms(null, roomInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createRoomInfoStoreFromTestReadOnlyRoomInfo(roomInfoResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<RoomInfoStore> testReadOnlyActorRoomsValidateForCreate(RoomInfoStore target) async {
    final roomInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestReadOnlyRoomInfoForCreateAndUpdateFromRoomInfoStore(target);
    final roomInfoResponse = await locator<JudoApiClient>().testReadOnlyActorValidateCreateInstanceRooms(null, roomInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createRoomInfoStoreFromTestReadOnlyRoomInfo(roomInfoResponse);
  }

  /// DELETE (Access)
  Future<void> testReadOnlyActorRoomsDelete(RoomInfoStore target) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoDelete(target);
  }

  /// UPDATE  (Access)
  Future<RoomInfoStore> testReadOnlyActorRoomsUpdate(RoomInfoStore target) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoUpdate(target);
  }

  // Target relations
  /// GET CREATE RANGE FOR backDoor
  Future<List<DoorInfoStore>> testReadOnlyActorRoomsRangeOfBackDoorToCreate(RoomInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, DoorInfoStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoRangeOfBackDoorToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR backDoor
  Future<List<DoorInfoStore>> testReadOnlyActorRoomsRangeOfBackDoorToUpdate(RoomInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, DoorInfoStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoRangeOfBackDoorToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET backDoor (Access) Single
  Future<void> testReadOnlyActorRoomsSetBackDoor(RoomInfoStore target, DoorInfoStore selected) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoSetBackDoor(target, selected);
  }

  /// UNSET backDoor (Access)
  Future<void> testReadOnlyActorRoomsUnsetBackDoor(RoomInfoStore target) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoUnsetBackDoor(target);
  }

  /// GET CREATE RANGE FOR colours
  Future<List<ColourInfoStore>> testReadOnlyActorRoomsRangeOfColoursToCreate(RoomInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ColourInfoStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoRangeOfColoursToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR colours
  Future<List<ColourInfoStore>> testReadOnlyActorRoomsRangeOfColoursToUpdate(RoomInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ColourInfoStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoRangeOfColoursToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET colours (Access) Collection
  Future<void> testReadOnlyActorRoomsSetColours(RoomInfoStore target, List<ColourInfoStore> selected) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoSetColours(target, selected);
  }

  /// ADD colours (Access)
  Future<void> testReadOnlyActorRoomsAddColours(RoomInfoStore target, List<ColourInfoStore> selected) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoAddColours(target, selected);
  }

  /// REMOVE colours (Access)
  Future<void> testReadOnlyActorRoomsRemoveColours(RoomInfoStore target, List<ColourInfoStore> selected) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoRemoveColours(target, selected);
  }

  /// GET CREATE RANGE FOR frontDoor
  Future<List<DoorInfoStore>> testReadOnlyActorRoomsRangeOfFrontDoorToCreate(RoomInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, DoorInfoStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoRangeOfFrontDoorToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR frontDoor
  Future<List<DoorInfoStore>> testReadOnlyActorRoomsRangeOfFrontDoorToUpdate(RoomInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, DoorInfoStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoRangeOfFrontDoorToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET frontDoor (Access) Single
  Future<void> testReadOnlyActorRoomsSetFrontDoor(RoomInfoStore target, DoorInfoStore selected) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoSetFrontDoor(target, selected);
  }

  /// GET CREATE RANGE FOR furnitures
  Future<List<FurnitureInfoStore>> testReadOnlyActorRoomsRangeOfFurnituresToCreate(RoomInfoStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      FurnitureInfoStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoRangeOfFurnituresToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR furnitures
  Future<List<FurnitureInfoStore>> testReadOnlyActorRoomsRangeOfFurnituresToUpdate(RoomInfoStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      FurnitureInfoStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoRangeOfFurnituresToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET furnitures (Access) Collection
  Future<void> testReadOnlyActorRoomsSetFurnitures(RoomInfoStore target, List<FurnitureInfoStore> selected) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoSetFurnitures(target, selected);
  }

  /// ADD furnitures (Access)
  Future<void> testReadOnlyActorRoomsAddFurnitures(RoomInfoStore target, List<FurnitureInfoStore> selected) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoAddFurnitures(target, selected);
  }

  /// REMOVE furnitures (Access)
  Future<void> testReadOnlyActorRoomsRemoveFurnitures(RoomInfoStore target, List<FurnitureInfoStore> selected) async {
    return await locator<ActorRepository>().testReadOnlyRoomInfoRemoveFurnitures(target, selected);
  }
}
