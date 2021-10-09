//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestReadOnly::Actor
//
//   Relation: doors
//   Relation owner: TestReadOnly::Actor
//   Relation target: TestReadOnly::DoorInfo
//   Access: true
//
//    Relation: TestReadOnly::Actor.doors (TestReadOnly::DoorInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestReadOnly::DoorInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForDoors {
  /// GET Collection (Access)
  Future<List<DoorInfoStore>> testReadOnlyActorDoorsList(
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, DoorInfoStore lastItem, bool reverse}) async {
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

    List<dynamic> doorInfoListResponse = await locator<JudoApiClient>().testReadOnlyActorListDoors(null, input: queryCustomizer.toJson());
    return doorInfoListResponse.map<DoorInfoStore>(ActorRepositoryStoreMapper.createDoorInfoStoreFromTestReadOnlyDoorInfo).toList();
  }

  /// CREATE (Access)
  Future<DoorInfoStore> testReadOnlyActorDoorsCreate(DoorInfoStore target) async {
    final doorInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestReadOnlyDoorInfoForCreateAndUpdateFromDoorInfoStore(target);
    final doorInfoResponse = await locator<JudoApiClient>().testReadOnlyActorCreateInstanceDoors(null, doorInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createDoorInfoStoreFromTestReadOnlyDoorInfo(doorInfoResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<DoorInfoStore> testReadOnlyActorDoorsValidateForCreate(DoorInfoStore target) async {
    final doorInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestReadOnlyDoorInfoForCreateAndUpdateFromDoorInfoStore(target);
    final doorInfoResponse = await locator<JudoApiClient>().testReadOnlyActorValidateCreateInstanceDoors(null, doorInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createDoorInfoStoreFromTestReadOnlyDoorInfo(doorInfoResponse);
  }

  /// DELETE (Access)
  Future<void> testReadOnlyActorDoorsDelete(DoorInfoStore target) async {
    return await locator<ActorRepository>().testReadOnlyDoorInfoDelete(target);
  }

  /// UPDATE  (Access)
  Future<DoorInfoStore> testReadOnlyActorDoorsUpdate(DoorInfoStore target) async {
    return await locator<ActorRepository>().testReadOnlyDoorInfoUpdate(target);
  }

  // Target relations
}
