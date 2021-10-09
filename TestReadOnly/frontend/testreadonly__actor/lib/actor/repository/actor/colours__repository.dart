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
//   Relation owner: TestReadOnly::Actor
//   Relation target: TestReadOnly::ColourInfo
//   Access: true
//
//    Relation: TestReadOnly::Actor.colours (TestReadOnly::ColourInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestReadOnly::ColourInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForColours {
  /// GET Collection (Access)
  Future<List<ColourInfoStore>> testReadOnlyActorColoursList(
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

    List<dynamic> colourInfoListResponse = await locator<JudoApiClient>().testReadOnlyActorListColours(null, input: queryCustomizer.toJson());
    return colourInfoListResponse.map<ColourInfoStore>(ActorRepositoryStoreMapper.createColourInfoStoreFromTestReadOnlyColourInfo).toList();
  }

  /// CREATE (Access)
  Future<ColourInfoStore> testReadOnlyActorColoursCreate(ColourInfoStore target) async {
    final colourInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestReadOnlyColourInfoForCreateAndUpdateFromColourInfoStore(target);
    final colourInfoResponse = await locator<JudoApiClient>().testReadOnlyActorCreateInstanceColours(null, colourInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createColourInfoStoreFromTestReadOnlyColourInfo(colourInfoResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<ColourInfoStore> testReadOnlyActorColoursValidateForCreate(ColourInfoStore target) async {
    final colourInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestReadOnlyColourInfoForCreateAndUpdateFromColourInfoStore(target);
    final colourInfoResponse = await locator<JudoApiClient>().testReadOnlyActorValidateCreateInstanceColours(null, colourInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createColourInfoStoreFromTestReadOnlyColourInfo(colourInfoResponse);
  }

  /// DELETE (Access)
  Future<void> testReadOnlyActorColoursDelete(ColourInfoStore target) async {
    return await locator<ActorRepository>().testReadOnlyColourInfoDelete(target);
  }

  /// UPDATE  (Access)
  Future<ColourInfoStore> testReadOnlyActorColoursUpdate(ColourInfoStore target) async {
    return await locator<ActorRepository>().testReadOnlyColourInfoUpdate(target);
  }

  // Target relations
  /// GET CREATE RANGE FOR doorInfo
  Future<List<DoorInfoStore>> testReadOnlyActorColoursRangeOfDoorInfoToCreate(ColourInfoStore target,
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
  Future<List<DoorInfoStore>> testReadOnlyActorColoursRangeOfDoorInfoToUpdate(ColourInfoStore target,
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
