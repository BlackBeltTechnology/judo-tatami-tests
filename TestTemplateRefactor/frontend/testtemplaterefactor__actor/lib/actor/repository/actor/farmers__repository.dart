//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestTemplateRefactor::Actor
//
//   Relation: farmers
//   Relation owner: TestTemplateRefactor::Actor
//   Relation target: TestTemplateRefactor::Farmer
//   Access: true
//
//    Relation: TestTemplateRefactor::Actor.farmers (TestTemplateRefactor::Farmer) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestTemplateRefactor::Farmer behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForFarmers {
  /// GET Collection (Access)
  Future<List<FarmerStore>> testTemplateRefactorActorFarmersList(
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, FarmerStore lastItem, bool reverse}) async {
    var queryCustomizer = TestTemplateRefactorExtensionQueryCustomizerFarmer();
    var seek = TestTemplateRefactorExtensionSeekFarmer();

    var orderBy = TestTemplateRefactorExtensionOrderingTypeFarmer();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTemplateRefactorExtensionOrderingTypeFarmerAttributeEnum.values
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
      seek.lastItem = ActorRepositoryStoreMapper.createTestTemplateRefactorOptionalTransferobjecttypesFarmer(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> farmerListResponse = await locator<JudoApiClient>().testTemplateRefactorActorListFarmers(null, input: queryCustomizer.toJson());
    return farmerListResponse.map<FarmerStore>(ActorRepositoryStoreMapper.createFarmerStoreFromTestTemplateRefactorFarmer).toList();
  }

  /// CREATE (Access)
  Future<FarmerStore> testTemplateRefactorActorFarmersCreate(FarmerStore target) async {
    final farmerForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorFarmerForCreateAndUpdateFromFarmerStore(target);
    final farmerResponse = await locator<JudoApiClient>().testTemplateRefactorActorCreateInstanceFarmers(null, farmerForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createFarmerStoreFromTestTemplateRefactorFarmer(farmerResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<FarmerStore> testTemplateRefactorActorFarmersValidateForCreate(FarmerStore target) async {
    final farmerForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorFarmerForCreateAndUpdateFromFarmerStore(target);
    final farmerResponse = await locator<JudoApiClient>().testTemplateRefactorActorValidateCreateInstanceFarmers(null, farmerForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createFarmerStoreFromTestTemplateRefactorFarmer(farmerResponse);
  }

  /// DELETE (Access)
  Future<void> testTemplateRefactorActorFarmersDelete(FarmerStore target) async {
    return await locator<ActorRepository>().testTemplateRefactorFarmerDelete(target);
  }

  /// UPDATE  (Access)
  Future<FarmerStore> testTemplateRefactorActorFarmersUpdate(FarmerStore target) async {
    return await locator<ActorRepository>().testTemplateRefactorFarmerUpdate(target);
  }

  // Target relations
  /// GET CREATE RANGE FOR shops
  Future<List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>> testTemplateRefactorActorFarmersRangeOfShopsToCreate(
      FarmerStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testTemplateRefactorFarmerRangeOfShopsToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR shops
  Future<List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>> testTemplateRefactorActorFarmersRangeOfShopsToUpdate(
      FarmerStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testTemplateRefactorFarmerRangeOfShopsToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET shops (Access) Collection
  Future<void> testTemplateRefactorActorFarmersSetShops(
      FarmerStore target, List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> selected) async {
    return await locator<ActorRepository>().testTemplateRefactorFarmerSetShops(target, selected);
  }

  /// ADD shops (Access)
  Future<void> testTemplateRefactorActorFarmersAddShops(
      FarmerStore target, List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> selected) async {
    return await locator<ActorRepository>().testTemplateRefactorFarmerAddShops(target, selected);
  }

  /// REMOVE shops (Access)
  Future<void> testTemplateRefactorActorFarmersRemoveShops(
      FarmerStore target, List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> selected) async {
    return await locator<ActorRepository>().testTemplateRefactorFarmerRemoveShops(target, selected);
  }
}
