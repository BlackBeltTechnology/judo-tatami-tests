//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Relation: gardens
//   Relation owner: TestOperationParameters::Actor
//   Relation target: TestOperationParameters::GardenInfo
//   Access: true
//
//    Relation: TestOperationParameters::Actor.gardens (TestOperationParameters::GardenInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOperationParameters::GardenInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForGardens {
  /// GET Collection (Access)
  Future<List<GardenInfoStore>> testOperationParametersActorGardensList(
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, GardenInfoStore lastItem, bool reverse}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerGardenInfo();
    var seek = TestOperationParametersExtensionSeekGardenInfo();

    var orderBy = TestOperationParametersExtensionOrderingTypeGardenInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeGardenInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'address') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.address.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'id') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.id.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'lastMowingDate') {
          var filter = repository_filters[filter_key.Date](element);
          queryCustomizer.lastMowingDate.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'pretty') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.pretty.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'type') {
          var filter = repository_filters[filter_key.GardenType](element);
          queryCustomizer.type.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesGardenInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> gardenInfoListResponse = await locator<JudoApiClient>().testOperationParametersActorListGardens(null, input: queryCustomizer.toJson());
    return gardenInfoListResponse.map<GardenInfoStore>(ActorRepositoryStoreMapper.createGardenInfoStoreFromTestOperationParametersGardenInfo).toList();
  }

  /// CREATE (Access)
  Future<GardenInfoStore> testOperationParametersActorGardensCreate(GardenInfoStore target) async {
    final gardenInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestOperationParametersGardenInfoForCreateAndUpdateFromGardenInfoStore(target);
    final gardenInfoResponse = await locator<JudoApiClient>().testOperationParametersActorCreateInstanceGardens(null, gardenInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createGardenInfoStoreFromTestOperationParametersGardenInfo(gardenInfoResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<GardenInfoStore> testOperationParametersActorGardensValidateForCreate(GardenInfoStore target) async {
    final gardenInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestOperationParametersGardenInfoForCreateAndUpdateFromGardenInfoStore(target);
    final gardenInfoResponse =
        await locator<JudoApiClient>().testOperationParametersActorValidateCreateInstanceGardens(null, gardenInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createGardenInfoStoreFromTestOperationParametersGardenInfo(gardenInfoResponse);
  }

  /// DELETE (Access)
  Future<void> testOperationParametersActorGardensDelete(GardenInfoStore target) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoDelete(target);
  }

  /// UPDATE  (Access)
  Future<GardenInfoStore> testOperationParametersActorGardensUpdate(GardenInfoStore target) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoUpdate(target);
  }

  // Target relations

  /// GET CREATE RANGE FOR delicateFlowers
  Future<List<FlowerInfoStore>> testOperationParametersActorGardensRangeOfDelicateFlowersToCreate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, FlowerInfoStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoRangeOfDelicateFlowersToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR delicateFlowers
  Future<List<FlowerInfoStore>> testOperationParametersActorGardensRangeOfDelicateFlowersToUpdate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, FlowerInfoStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoRangeOfDelicateFlowersToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET CREATE RANGE FOR equipment
  Future<List<EquipmentStore>> testOperationParametersActorGardensRangeOfEquipmentToCreate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, EquipmentStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoRangeOfEquipmentToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR equipment
  Future<List<EquipmentStore>> testOperationParametersActorGardensRangeOfEquipmentToUpdate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, EquipmentStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoRangeOfEquipmentToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET equipment (Access) Collection
  Future<void> testOperationParametersActorGardensSetEquipment(GardenInfoStore target, List<EquipmentStore> selected) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoSetEquipment(target, selected);
  }

  /// ADD equipment (Access)
  Future<void> testOperationParametersActorGardensAddEquipment(GardenInfoStore target, List<EquipmentStore> selected) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoAddEquipment(target, selected);
  }

  /// REMOVE equipment (Access)
  Future<void> testOperationParametersActorGardensRemoveEquipment(GardenInfoStore target, List<EquipmentStore> selected) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoRemoveEquipment(target, selected);
  }

  /// GET CREATE RANGE FOR extraGnome
  Future<List<GnomeInfoStore>> testOperationParametersActorGardensRangeOfExtraGnomeToCreate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, GnomeInfoStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoRangeOfExtraGnomeToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR extraGnome
  Future<List<GnomeInfoStore>> testOperationParametersActorGardensRangeOfExtraGnomeToUpdate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, GnomeInfoStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoRangeOfExtraGnomeToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET extraGnome (Access) Single
  Future<void> testOperationParametersActorGardensSetExtraGnome(GardenInfoStore target, GnomeInfoStore selected) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoSetExtraGnome(target, selected);
  }

  /// UNSET extraGnome (Access)
  Future<void> testOperationParametersActorGardensUnsetExtraGnome(GardenInfoStore target) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoUnsetExtraGnome(target);
  }

  /// GET CREATE RANGE FOR lawn
  Future<List<LawnStore>> testOperationParametersActorGardensRangeOfLawnToCreate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, LawnStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoRangeOfLawnToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR lawn
  Future<List<LawnStore>> testOperationParametersActorGardensRangeOfLawnToUpdate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, LawnStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoRangeOfLawnToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET lawn (Access) Single
  Future<void> testOperationParametersActorGardensSetLawn(GardenInfoStore target, LawnStore selected) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoSetLawn(target, selected);
  }

  /// UNSET lawn (Access)
  Future<void> testOperationParametersActorGardensUnsetLawn(GardenInfoStore target) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoUnsetLawn(target);
  }

  /// GET CREATE RANGE FOR welcomeFlower
  Future<List<FlowerInfoStore>> testOperationParametersActorGardensRangeOfWelcomeFlowerToCreate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, FlowerInfoStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoRangeOfWelcomeFlowerToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR welcomeFlower
  Future<List<FlowerInfoStore>> testOperationParametersActorGardensRangeOfWelcomeFlowerToUpdate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, FlowerInfoStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoRangeOfWelcomeFlowerToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET CREATE RANGE FOR workingEquipment
  Future<List<EquipmentStore>> testOperationParametersActorGardensRangeOfWorkingEquipmentToCreate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, EquipmentStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoRangeOfWorkingEquipmentToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR workingEquipment
  Future<List<EquipmentStore>> testOperationParametersActorGardensRangeOfWorkingEquipmentToUpdate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, EquipmentStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoRangeOfWorkingEquipmentToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET workingEquipment (Access) Collection
  Future<void> testOperationParametersActorGardensSetWorkingEquipment(GardenInfoStore target, List<EquipmentStore> selected) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoSetWorkingEquipment(target, selected);
  }

  /// ADD workingEquipment (Access)
  Future<void> testOperationParametersActorGardensAddWorkingEquipment(GardenInfoStore target, List<EquipmentStore> selected) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoAddWorkingEquipment(target, selected);
  }

  /// REMOVE workingEquipment (Access)
  Future<void> testOperationParametersActorGardensRemoveWorkingEquipment(GardenInfoStore target, List<EquipmentStore> selected) async {
    return await locator<ActorRepository>().testOperationParametersGardenInfoRemoveWorkingEquipment(target, selected);
  }
}
