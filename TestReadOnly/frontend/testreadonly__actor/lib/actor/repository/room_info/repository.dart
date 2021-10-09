//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestReadOnly::Actor
//
//   Class: TestReadOnly::RoomInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class RoomInfoRepository {
  /// TEMPLATE (Default)
  Future<RoomInfoStore> testReadOnlyRoomInfoDefault() async {
    final response = await locator<JudoApiClient>().testReadOnlyRoomInfoGetTemplateRoomInfo();
    return ActorRepositoryStoreMapper.createRoomInfoStoreFromTestReadOnlyRoomInfo(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<RoomInfoStore> testReadOnlyRoomInfoGetByIdentifier(RoomInfoStore target, {String mask}) async {
    var queryCustomizer = TestReadOnlyExtensionQueryCustomizerRoomInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final roomInfoResponse = await locator<JudoApiClient>()
        .testReadOnlyRoomInfoRefreshInstanceTestReadOnlyRoomInfo(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createRoomInfoStoreFromTestReadOnlyRoomInfo(roomInfoResponse);
  }

  /// VALIDATE UPDATE
  Future<RoomInfoStore> testReadOnlyRoomInfoValidateForUpdate(RoomInfoStore target) async {
    final roomInfoRequest = ActorRepositoryStoreMapper.createTestReadOnlyRoomInfoForCreateAndUpdateFromRoomInfoStore(target);
    final roomInfoResponse =
        await locator<JudoApiClient>().testReadOnlyRoomInfoValidateUpdateInstanceTestReadOnlyRoomInfo(target.internal__signedIdentifier, roomInfoRequest);
    return ActorRepositoryStoreMapper.createRoomInfoStoreFromTestReadOnlyRoomInfo(roomInfoResponse);
  }

  /// DELETE
  Future<void> testReadOnlyRoomInfoDelete(RoomInfoStore target) async {
    return await locator<JudoApiClient>().testReadOnlyRoomInfoDeleteInstanceTestReadOnlyRoomInfo(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<RoomInfoStore> testReadOnlyRoomInfoUpdate(RoomInfoStore target) async {
    final roomInfoRequest = ActorRepositoryStoreMapper.createTestReadOnlyRoomInfoForCreateAndUpdateFromRoomInfoStore(target);
    final roomInfoResponse =
        await locator<JudoApiClient>().testReadOnlyRoomInfoUpdateInstanceTestReadOnlyRoomInfo(target.internal__signedIdentifier, roomInfoRequest);
    return ActorRepositoryStoreMapper.createRoomInfoStoreFromTestReadOnlyRoomInfo(roomInfoResponse);
  }

  /// GET CREATE RANGE FOR backDoor
  Future<List<DoorInfoStore>> testReadOnlyRoomInfoRangeOfBackDoorToCreate(RoomInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, DoorInfoStore lastItem, bool reverse}) async {
    var roomInfoRequest = ActorRepositoryStoreMapper.createTestReadOnlyExtensionGetRangeInputRoomInfoBackDoorFromRoomInfoStore(target);
    var queryCustomizer = TestReadOnlyExtensionQueryCustomizerDoorInfo();
    var seek = TestReadOnlyExtensionSeekDoorInfo();

    var orderBy = TestReadOnlyExtensionOrderingTypeDoorInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'material') {
          var filter = repository_filters[filter_key.Material](element);
          queryCustomizer.material.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'selectMaterial') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.selectMaterial.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'sign') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.sign.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestReadOnlyOptionalTransferobjecttypesDoorInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    roomInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> doorInfoListResponse = await locator<JudoApiClient>().testReadOnlyRoomInfoGetRangeReferenceBackDoor(input: roomInfoRequest);

    return doorInfoListResponse.map<DoorInfoStore>(ActorRepositoryStoreMapper.createDoorInfoStoreFromTestReadOnlyDoorInfo).toList();
  }

  /// GET UPDATE RANGE FOR backDoor
  Future<List<DoorInfoStore>> testReadOnlyRoomInfoRangeOfBackDoorToUpdate(RoomInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, DoorInfoStore lastItem, bool reverse}) async {
    var roomInfoRequest = ActorRepositoryStoreMapper.createTestReadOnlyExtensionGetRangeInputRoomInfoBackDoorFromRoomInfoStore(target);
    var queryCustomizer = TestReadOnlyExtensionQueryCustomizerDoorInfo();
    var seek = TestReadOnlyExtensionSeekDoorInfo();

    var orderBy = TestReadOnlyExtensionOrderingTypeDoorInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'material') {
          var filter = repository_filters[filter_key.Material](element);
          queryCustomizer.material.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'selectMaterial') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.selectMaterial.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'sign') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.sign.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestReadOnlyOptionalTransferobjecttypesDoorInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    roomInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> doorInfoListResponse = await locator<JudoApiClient>().testReadOnlyRoomInfoGetRangeReferenceBackDoor(input: roomInfoRequest);

    return doorInfoListResponse.map<DoorInfoStore>(ActorRepositoryStoreMapper.createDoorInfoStoreFromTestReadOnlyDoorInfo).toList();
  }

  /// SET backDoor (Single)
  Future<void> testReadOnlyRoomInfoSetBackDoor(RoomInfoStore target, DoorInfoStore selected) async {
    return await locator<JudoApiClient>().testReadOnlyRoomInfoSetReferenceBackDoor(
        target.internal__signedIdentifier, SingleReference().copyWith(internal__signedIdentifier: selected.internal__signedIdentifier));
  }

  /// UNSET backDoor
  Future<void> testReadOnlyRoomInfoUnsetBackDoor(RoomInfoStore target) async {
    return await locator<JudoApiClient>().testReadOnlyRoomInfoUnsetReferenceBackDoor(target.internal__signedIdentifier);
  }

  /// GET CREATE RANGE FOR colours
  Future<List<ColourInfoStore>> testReadOnlyRoomInfoRangeOfColoursToCreate(RoomInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ColourInfoStore lastItem, bool reverse}) async {
    var roomInfoRequest = ActorRepositoryStoreMapper.createTestReadOnlyExtensionGetRangeInputRoomInfoColoursFromRoomInfoStore(target);
    var queryCustomizer = TestReadOnlyExtensionQueryCustomizerColourInfo();
    var seek = TestReadOnlyExtensionSeekColourInfo();

    var orderBy = TestReadOnlyExtensionOrderingTypeColourInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'blue') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.blue.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'green') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.green.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'name') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.name.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'red') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.red.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestReadOnlyOptionalTransferobjecttypesColourInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    roomInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> colourInfoListResponse = await locator<JudoApiClient>().testReadOnlyRoomInfoGetRangeReferenceColours(input: roomInfoRequest);

    return colourInfoListResponse.map<ColourInfoStore>(ActorRepositoryStoreMapper.createColourInfoStoreFromTestReadOnlyColourInfo).toList();
  }

  /// GET UPDATE RANGE FOR colours
  Future<List<ColourInfoStore>> testReadOnlyRoomInfoRangeOfColoursToUpdate(RoomInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ColourInfoStore lastItem, bool reverse}) async {
    var roomInfoRequest = ActorRepositoryStoreMapper.createTestReadOnlyExtensionGetRangeInputRoomInfoColoursFromRoomInfoStore(target);
    var queryCustomizer = TestReadOnlyExtensionQueryCustomizerColourInfo();
    var seek = TestReadOnlyExtensionSeekColourInfo();

    var orderBy = TestReadOnlyExtensionOrderingTypeColourInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestReadOnlyExtensionOrderingTypeColourInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'blue') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.blue.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'green') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.green.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'name') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.name.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'red') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.red.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestReadOnlyOptionalTransferobjecttypesColourInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    roomInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> colourInfoListResponse = await locator<JudoApiClient>().testReadOnlyRoomInfoGetRangeReferenceColours(input: roomInfoRequest);

    return colourInfoListResponse.map<ColourInfoStore>(ActorRepositoryStoreMapper.createColourInfoStoreFromTestReadOnlyColourInfo).toList();
  }

  /// SET colours (Collection)
  Future<void> testReadOnlyRoomInfoSetColours(RoomInfoStore target, List<ColourInfoStore> selected) async {
    List<dynamic> itemsToSet = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testReadOnlyRoomInfoSetReferenceColours(target.internal__signedIdentifier, itemsToSet);
  }

  /// ADD colours
  Future<void> testReadOnlyRoomInfoAddColours(RoomInfoStore target, List<ColourInfoStore> selected) async {
    List<dynamic> itemsToAdd = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testReadOnlyRoomInfoAddReferenceColours(target.internal__signedIdentifier, itemsToAdd);
  }

  /// REMOVE colours
  Future<void> testReadOnlyRoomInfoRemoveColours(RoomInfoStore target, List<ColourInfoStore> selected) async {
    List<dynamic> itemsToRemove = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testReadOnlyRoomInfoRemoveReferenceColours(target.internal__signedIdentifier, itemsToRemove);
  }

  /// GET CREATE RANGE FOR frontDoor
  Future<List<DoorInfoStore>> testReadOnlyRoomInfoRangeOfFrontDoorToCreate(RoomInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, DoorInfoStore lastItem, bool reverse}) async {
    var roomInfoRequest = ActorRepositoryStoreMapper.createTestReadOnlyExtensionGetRangeInputRoomInfoFrontDoorFromRoomInfoStore(target);
    var queryCustomizer = TestReadOnlyExtensionQueryCustomizerDoorInfo();
    var seek = TestReadOnlyExtensionSeekDoorInfo();

    var orderBy = TestReadOnlyExtensionOrderingTypeDoorInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'material') {
          var filter = repository_filters[filter_key.Material](element);
          queryCustomizer.material.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'selectMaterial') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.selectMaterial.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'sign') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.sign.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestReadOnlyOptionalTransferobjecttypesDoorInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    roomInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> doorInfoListResponse = await locator<JudoApiClient>().testReadOnlyRoomInfoGetRangeReferenceFrontDoor(input: roomInfoRequest);

    return doorInfoListResponse.map<DoorInfoStore>(ActorRepositoryStoreMapper.createDoorInfoStoreFromTestReadOnlyDoorInfo).toList();
  }

  /// GET UPDATE RANGE FOR frontDoor
  Future<List<DoorInfoStore>> testReadOnlyRoomInfoRangeOfFrontDoorToUpdate(RoomInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, DoorInfoStore lastItem, bool reverse}) async {
    var roomInfoRequest = ActorRepositoryStoreMapper.createTestReadOnlyExtensionGetRangeInputRoomInfoFrontDoorFromRoomInfoStore(target);
    var queryCustomizer = TestReadOnlyExtensionQueryCustomizerDoorInfo();
    var seek = TestReadOnlyExtensionSeekDoorInfo();

    var orderBy = TestReadOnlyExtensionOrderingTypeDoorInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'material') {
          var filter = repository_filters[filter_key.Material](element);
          queryCustomizer.material.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'selectMaterial') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.selectMaterial.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'sign') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.sign.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestReadOnlyOptionalTransferobjecttypesDoorInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    roomInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> doorInfoListResponse = await locator<JudoApiClient>().testReadOnlyRoomInfoGetRangeReferenceFrontDoor(input: roomInfoRequest);

    return doorInfoListResponse.map<DoorInfoStore>(ActorRepositoryStoreMapper.createDoorInfoStoreFromTestReadOnlyDoorInfo).toList();
  }

  /// SET frontDoor (Single)
  Future<void> testReadOnlyRoomInfoSetFrontDoor(RoomInfoStore target, DoorInfoStore selected) async {
    return await locator<JudoApiClient>().testReadOnlyRoomInfoSetReferenceFrontDoor(
        target.internal__signedIdentifier, SingleReference().copyWith(internal__signedIdentifier: selected.internal__signedIdentifier));
  }

  /// GET CREATE RANGE FOR furnitures
  Future<List<FurnitureInfoStore>> testReadOnlyRoomInfoRangeOfFurnituresToCreate(RoomInfoStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      FurnitureInfoStore lastItem,
      bool reverse}) async {
    var roomInfoRequest = ActorRepositoryStoreMapper.createTestReadOnlyExtensionGetRangeInputRoomInfoFurnituresFromRoomInfoStore(target);
    var queryCustomizer = TestReadOnlyExtensionQueryCustomizerFurnitureInfo();
    var seek = TestReadOnlyExtensionSeekFurnitureInfo();

    var orderBy = TestReadOnlyExtensionOrderingTypeFurnitureInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'material') {
          var filter = repository_filters[filter_key.Material](element);
          queryCustomizer.material.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'name') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.name.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'price') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.price.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'selectMaterial') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.selectMaterial.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestReadOnlyOptionalTransferobjecttypesFurnitureInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    roomInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> furnitureInfoListResponse = await locator<JudoApiClient>().testReadOnlyRoomInfoGetRangeReferenceFurnitures(input: roomInfoRequest);

    return furnitureInfoListResponse.map<FurnitureInfoStore>(ActorRepositoryStoreMapper.createFurnitureInfoStoreFromTestReadOnlyFurnitureInfo).toList();
  }

  /// GET UPDATE RANGE FOR furnitures
  Future<List<FurnitureInfoStore>> testReadOnlyRoomInfoRangeOfFurnituresToUpdate(RoomInfoStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      FurnitureInfoStore lastItem,
      bool reverse}) async {
    var roomInfoRequest = ActorRepositoryStoreMapper.createTestReadOnlyExtensionGetRangeInputRoomInfoFurnituresFromRoomInfoStore(target);
    var queryCustomizer = TestReadOnlyExtensionQueryCustomizerFurnitureInfo();
    var seek = TestReadOnlyExtensionSeekFurnitureInfo();

    var orderBy = TestReadOnlyExtensionOrderingTypeFurnitureInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestReadOnlyExtensionOrderingTypeFurnitureInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'material') {
          var filter = repository_filters[filter_key.Material](element);
          queryCustomizer.material.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'name') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.name.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'price') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.price.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'selectMaterial') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.selectMaterial.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestReadOnlyOptionalTransferobjecttypesFurnitureInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    roomInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> furnitureInfoListResponse = await locator<JudoApiClient>().testReadOnlyRoomInfoGetRangeReferenceFurnitures(input: roomInfoRequest);

    return furnitureInfoListResponse.map<FurnitureInfoStore>(ActorRepositoryStoreMapper.createFurnitureInfoStoreFromTestReadOnlyFurnitureInfo).toList();
  }

  /// SET furnitures (Collection)
  Future<void> testReadOnlyRoomInfoSetFurnitures(RoomInfoStore target, List<FurnitureInfoStore> selected) async {
    List<dynamic> itemsToSet = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testReadOnlyRoomInfoSetReferenceFurnitures(target.internal__signedIdentifier, itemsToSet);
  }

  /// ADD furnitures
  Future<void> testReadOnlyRoomInfoAddFurnitures(RoomInfoStore target, List<FurnitureInfoStore> selected) async {
    List<dynamic> itemsToAdd = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testReadOnlyRoomInfoAddReferenceFurnitures(target.internal__signedIdentifier, itemsToAdd);
  }

  /// REMOVE furnitures
  Future<void> testReadOnlyRoomInfoRemoveFurnitures(RoomInfoStore target, List<FurnitureInfoStore> selected) async {
    List<dynamic> itemsToRemove = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testReadOnlyRoomInfoRemoveReferenceFurnitures(target.internal__signedIdentifier, itemsToRemove);
  }
}
