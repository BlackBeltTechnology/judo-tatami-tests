//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Relation: florists
//   Relation owner: TestOperationParameters::Actor
//   Relation target: TestOperationParameters::FloristInfo
//   Access: true
//
//    Relation: TestOperationParameters::Actor.florists (TestOperationParameters::FloristInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOperationParameters::FloristInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForFlorists {
  /// GET Collection (Access)
  Future<List<FloristInfoStore>> testOperationParametersActorFloristsList(
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, FloristInfoStore lastItem, bool reverse}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerFloristInfo();
    var seek = TestOperationParametersExtensionSeekFloristInfo();

    var orderBy = TestOperationParametersExtensionOrderingTypeFloristInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeFloristInfoAttributeEnum.values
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
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesFloristInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> floristInfoListResponse = await locator<JudoApiClient>().testOperationParametersActorListFlorists(null, input: queryCustomizer.toJson());
    return floristInfoListResponse.map<FloristInfoStore>(ActorRepositoryStoreMapper.createFloristInfoStoreFromTestOperationParametersFloristInfo).toList();
  }

  /// CREATE (Access)
  Future<FloristInfoStore> testOperationParametersActorFloristsCreate(FloristInfoStore target) async {
    final floristInfoForCreateAndUpdateRequest =
        ActorRepositoryStoreMapper.createTestOperationParametersFloristInfoForCreateAndUpdateFromFloristInfoStore(target);
    final floristInfoResponse = await locator<JudoApiClient>().testOperationParametersActorCreateInstanceFlorists(null, floristInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createFloristInfoStoreFromTestOperationParametersFloristInfo(floristInfoResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<FloristInfoStore> testOperationParametersActorFloristsValidateForCreate(FloristInfoStore target) async {
    final floristInfoForCreateAndUpdateRequest =
        ActorRepositoryStoreMapper.createTestOperationParametersFloristInfoForCreateAndUpdateFromFloristInfoStore(target);
    final floristInfoResponse =
        await locator<JudoApiClient>().testOperationParametersActorValidateCreateInstanceFlorists(null, floristInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createFloristInfoStoreFromTestOperationParametersFloristInfo(floristInfoResponse);
  }

  /// DELETE (Access)
  Future<void> testOperationParametersActorFloristsDelete(FloristInfoStore target) async {
    return await locator<ActorRepository>().testOperationParametersFloristInfoDelete(target);
  }

  /// UPDATE  (Access)
  Future<FloristInfoStore> testOperationParametersActorFloristsUpdate(FloristInfoStore target) async {
    return await locator<ActorRepository>().testOperationParametersFloristInfoUpdate(target);
  }

  // Target relations
}
