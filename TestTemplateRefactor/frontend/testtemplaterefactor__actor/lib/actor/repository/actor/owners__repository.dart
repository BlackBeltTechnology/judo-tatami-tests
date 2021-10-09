//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestTemplateRefactor::Actor
//
//   Relation: owners
//   Relation owner: TestTemplateRefactor::Actor
//   Relation target: TestTemplateRefactor::OwnerInfo
//   Access: true
//
//    Relation: TestTemplateRefactor::Actor.owners (TestTemplateRefactor::OwnerInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestTemplateRefactor::OwnerInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForOwners {
  /// GET Collection (Access)
  Future<List<OwnerInfoStore>> testTemplateRefactorActorOwnersList(
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, OwnerInfoStore lastItem, bool reverse}) async {
    var queryCustomizer = TestTemplateRefactorExtensionQueryCustomizerOwnerInfo();
    var seek = TestTemplateRefactorExtensionSeekOwnerInfo();

    var orderBy = TestTemplateRefactorExtensionOrderingTypeOwnerInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTemplateRefactorExtensionOrderingTypeOwnerInfoAttributeEnum.values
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
      seek.lastItem = ActorRepositoryStoreMapper.createTestTemplateRefactorOptionalTransferobjecttypesOwnerInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> ownerInfoListResponse = await locator<JudoApiClient>().testTemplateRefactorActorListOwners(null, input: queryCustomizer.toJson());
    return ownerInfoListResponse.map<OwnerInfoStore>(ActorRepositoryStoreMapper.createOwnerInfoStoreFromTestTemplateRefactorOwnerInfo).toList();
  }

  /// CREATE (Access)
  Future<OwnerInfoStore> testTemplateRefactorActorOwnersCreate(OwnerInfoStore target) async {
    final ownerInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorOwnerInfoForCreateAndUpdateFromOwnerInfoStore(target);
    final ownerInfoResponse = await locator<JudoApiClient>().testTemplateRefactorActorCreateInstanceOwners(null, ownerInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createOwnerInfoStoreFromTestTemplateRefactorOwnerInfo(ownerInfoResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<OwnerInfoStore> testTemplateRefactorActorOwnersValidateForCreate(OwnerInfoStore target) async {
    final ownerInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorOwnerInfoForCreateAndUpdateFromOwnerInfoStore(target);
    final ownerInfoResponse = await locator<JudoApiClient>().testTemplateRefactorActorValidateCreateInstanceOwners(null, ownerInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createOwnerInfoStoreFromTestTemplateRefactorOwnerInfo(ownerInfoResponse);
  }

  /// DELETE (Access)
  Future<void> testTemplateRefactorActorOwnersDelete(OwnerInfoStore target) async {
    return await locator<ActorRepository>().testTemplateRefactorOwnerInfoDelete(target);
  }

  /// UPDATE  (Access)
  Future<OwnerInfoStore> testTemplateRefactorActorOwnersUpdate(OwnerInfoStore target) async {
    return await locator<ActorRepository>().testTemplateRefactorOwnerInfoUpdate(target);
  }

  // Target relations
  /// GET CREATE RANGE FOR shops
  Future<List<StrangePackageNameShopsGiftShopStore>> testTemplateRefactorActorOwnersRangeOfShopsToCreate(OwnerInfoStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsGiftShopStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testTemplateRefactorOwnerInfoRangeOfShopsToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR shops
  Future<List<StrangePackageNameShopsGiftShopStore>> testTemplateRefactorActorOwnersRangeOfShopsToUpdate(OwnerInfoStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsGiftShopStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testTemplateRefactorOwnerInfoRangeOfShopsToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET shops (Access) Collection
  Future<void> testTemplateRefactorActorOwnersSetShops(OwnerInfoStore target, List<StrangePackageNameShopsGiftShopStore> selected) async {
    return await locator<ActorRepository>().testTemplateRefactorOwnerInfoSetShops(target, selected);
  }

  /// ADD shops (Access)
  Future<void> testTemplateRefactorActorOwnersAddShops(OwnerInfoStore target, List<StrangePackageNameShopsGiftShopStore> selected) async {
    return await locator<ActorRepository>().testTemplateRefactorOwnerInfoAddShops(target, selected);
  }

  /// REMOVE shops (Access)
  Future<void> testTemplateRefactorActorOwnersRemoveShops(OwnerInfoStore target, List<StrangePackageNameShopsGiftShopStore> selected) async {
    return await locator<ActorRepository>().testTemplateRefactorOwnerInfoRemoveShops(target, selected);
  }
}
