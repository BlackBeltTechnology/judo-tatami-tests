//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestReadOnly::Actor
//
//   Relation: furnitures
//   Relation owner: TestReadOnly::RoomInfo
//   Relation target: TestReadOnly::FurnitureInfo
//   Access: false
//
//    Relation: TestReadOnly::RoomInfo.furnitures (TestReadOnly::FurnitureInfo) behaviours:  LIST  CREATE  SET  ADD  REMOVE  RANGE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestReadOnly::FurnitureInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class RoomInfoRepositoryForFurnitures {
  /// GET Collection
  Future<List<FurnitureInfoStore>> testReadOnlyRoomInfoFurnituresList(RoomInfoStore owner,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      FurnitureInfoStore lastItem,
      bool reverse}) async {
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

    List<dynamic> furnitureInfoListResponse =
        await locator<JudoApiClient>().testReadOnlyRoomInfoListFurnitures(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return furnitureInfoListResponse.map<FurnitureInfoStore>(ActorRepositoryStoreMapper.createFurnitureInfoStoreFromTestReadOnlyFurnitureInfo).toList();
  }

  /// CREATE
  Future<FurnitureInfoStore> testReadOnlyRoomInfoFurnituresCreate(RoomInfoStore owner, FurnitureInfoStore target) async {
    final furnitureInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestReadOnlyFurnitureInfoForCreateAndUpdateFromFurnitureInfoStore(target);
    final furnitureInfoResponse =
        await locator<JudoApiClient>().testReadOnlyRoomInfoCreateInstanceFurnitures(owner.internal__signedIdentifier, furnitureInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createFurnitureInfoStoreFromTestReadOnlyFurnitureInfo(furnitureInfoResponse);
  }

  /// VALIDATE CREATE
  Future<FurnitureInfoStore> testReadOnlyRoomInfoFurnituresValidateForCreate(RoomInfoStore owner, FurnitureInfoStore target) async {
    final furnitureInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestReadOnlyFurnitureInfoForCreateAndUpdateFromFurnitureInfoStore(target);
    final furnitureInfoResponse = await locator<JudoApiClient>()
        .testReadOnlyRoomInfoValidateCreateInstanceFurnitures(owner.internal__signedIdentifier, furnitureInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createFurnitureInfoStoreFromTestReadOnlyFurnitureInfo(furnitureInfoResponse);
  }

  /// DELETE
  Future<void> testReadOnlyRoomInfoFurnituresDelete(RoomInfoStore owner, FurnitureInfoStore target) async {
    return await locator<ActorRepository>().testReadOnlyFurnitureInfoDelete(target);
  }

  /// UPDATE
  Future<FurnitureInfoStore> testReadOnlyRoomInfoFurnituresUpdate(RoomInfoStore owner, FurnitureInfoStore target) async {
    return await locator<ActorRepository>().testReadOnlyFurnitureInfoUpdate(target);
  }

  // Target relations
}
