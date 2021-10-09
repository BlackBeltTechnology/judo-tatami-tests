//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestReadOnly::Actor
//
//   Relation: colours
//   Relation owner: TestReadOnly::RoomInfo
//   Relation target: TestReadOnly::ColourInfo
//   Access: false
//
//    Relation: TestReadOnly::RoomInfo.colours (TestReadOnly::ColourInfo) behaviours:  LIST  CREATE  SET  ADD  REMOVE  RANGE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestReadOnly::ColourInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class RoomInfoRepositoryForColours {
  /// GET Collection
  Future<List<ColourInfoStore>> testReadOnlyRoomInfoColoursList(RoomInfoStore owner,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ColourInfoStore lastItem, bool reverse}) async {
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

    List<dynamic> colourInfoListResponse =
        await locator<JudoApiClient>().testReadOnlyRoomInfoListColours(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return colourInfoListResponse.map<ColourInfoStore>(ActorRepositoryStoreMapper.createColourInfoStoreFromTestReadOnlyColourInfo).toList();
  }

  /// CREATE
  Future<ColourInfoStore> testReadOnlyRoomInfoColoursCreate(RoomInfoStore owner, ColourInfoStore target) async {
    final colourInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestReadOnlyColourInfoForCreateAndUpdateFromColourInfoStore(target);
    final colourInfoResponse =
        await locator<JudoApiClient>().testReadOnlyRoomInfoCreateInstanceColours(owner.internal__signedIdentifier, colourInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createColourInfoStoreFromTestReadOnlyColourInfo(colourInfoResponse);
  }

  /// VALIDATE CREATE
  Future<ColourInfoStore> testReadOnlyRoomInfoColoursValidateForCreate(RoomInfoStore owner, ColourInfoStore target) async {
    final colourInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestReadOnlyColourInfoForCreateAndUpdateFromColourInfoStore(target);
    final colourInfoResponse =
        await locator<JudoApiClient>().testReadOnlyRoomInfoValidateCreateInstanceColours(owner.internal__signedIdentifier, colourInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createColourInfoStoreFromTestReadOnlyColourInfo(colourInfoResponse);
  }

  /// DELETE
  Future<void> testReadOnlyRoomInfoColoursDelete(RoomInfoStore owner, ColourInfoStore target) async {
    return await locator<ActorRepository>().testReadOnlyColourInfoDelete(target);
  }

  /// UPDATE
  Future<ColourInfoStore> testReadOnlyRoomInfoColoursUpdate(RoomInfoStore owner, ColourInfoStore target) async {
    return await locator<ActorRepository>().testReadOnlyColourInfoUpdate(target);
  }

  // Target relations
  /// GET CREATE RANGE FOR doorInfo
  Future<List<DoorInfoStore>> testReadOnlyRoomInfoColoursRangeOfDoorInfoToCreate(ColourInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, DoorInfoStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testReadOnlyColourInfoRangeOfDoorInfoToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR doorInfo
  Future<List<DoorInfoStore>> testReadOnlyRoomInfoColoursRangeOfDoorInfoToUpdate(ColourInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, DoorInfoStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testReadOnlyColourInfoRangeOfDoorInfoToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }
}
