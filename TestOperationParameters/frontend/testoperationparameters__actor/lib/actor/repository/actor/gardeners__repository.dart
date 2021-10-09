//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Relation: gardeners
//   Relation owner: TestOperationParameters::Actor
//   Relation target: TestOperationParameters::GardenerInfo
//   Access: true
//
//    Relation: TestOperationParameters::Actor.gardeners (TestOperationParameters::GardenerInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOperationParameters::GardenerInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForGardeners {
  /// GET Collection (Access)
  Future<List<GardenerInfoStore>> testOperationParametersActorGardenersList(
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, GardenerInfoStore lastItem, bool reverse}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerGardenerInfo();
    var seek = TestOperationParametersExtensionSeekGardenerInfo();

    var orderBy = TestOperationParametersExtensionOrderingTypeGardenerInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeGardenerInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'name') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.name.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'nameStartsWithJ') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.nameStartsWithJ.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesGardenerInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> gardenerInfoListResponse = await locator<JudoApiClient>().testOperationParametersActorListGardeners(null, input: queryCustomizer.toJson());
    return gardenerInfoListResponse.map<GardenerInfoStore>(ActorRepositoryStoreMapper.createGardenerInfoStoreFromTestOperationParametersGardenerInfo).toList();
  }

  /// CREATE (Access)
  Future<GardenerInfoStore> testOperationParametersActorGardenersCreate(GardenerInfoStore target) async {
    final gardenerInfoForCreateAndUpdateRequest =
        ActorRepositoryStoreMapper.createTestOperationParametersGardenerInfoForCreateAndUpdateFromGardenerInfoStore(target);
    final gardenerInfoResponse =
        await locator<JudoApiClient>().testOperationParametersActorCreateInstanceGardeners(null, gardenerInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createGardenerInfoStoreFromTestOperationParametersGardenerInfo(gardenerInfoResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<GardenerInfoStore> testOperationParametersActorGardenersValidateForCreate(GardenerInfoStore target) async {
    final gardenerInfoForCreateAndUpdateRequest =
        ActorRepositoryStoreMapper.createTestOperationParametersGardenerInfoForCreateAndUpdateFromGardenerInfoStore(target);
    final gardenerInfoResponse =
        await locator<JudoApiClient>().testOperationParametersActorValidateCreateInstanceGardeners(null, gardenerInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createGardenerInfoStoreFromTestOperationParametersGardenerInfo(gardenerInfoResponse);
  }

  /// DELETE (Access)
  Future<void> testOperationParametersActorGardenersDelete(GardenerInfoStore target) async {
    return await locator<ActorRepository>().testOperationParametersGardenerInfoDelete(target);
  }

  /// UPDATE  (Access)
  Future<GardenerInfoStore> testOperationParametersActorGardenersUpdate(GardenerInfoStore target) async {
    return await locator<ActorRepository>().testOperationParametersGardenerInfoUpdate(target);
  }

  // Target relations
}
