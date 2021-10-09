//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestTemplateRefactor::Actor
//
//   Relation: shops
//   Relation owner: TestTemplateRefactor::Farmer
//   Relation target: TestTemplateRefactor::strange_packageName_shops::marketsOtherStrange_name_for_APackage::OrganicMarket
//   Access: false
//
//    Relation: TestTemplateRefactor::Farmer.shops (TestTemplateRefactor::strange_packageName_shops::marketsOtherStrange_name_for_APackage::OrganicMarket) behaviours:  LIST  CREATE  SET  ADD  REMOVE  RANGE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestTemplateRefactor::strange_packageName_shops::marketsOtherStrange_name_for_APackage::OrganicMarket behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class FarmerRepositoryForShops {
  /// GET Collection
  Future<List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>> testTemplateRefactorFarmerShopsList(FarmerStore owner,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore lastItem,
      bool reverse}) async {
    var queryCustomizer = TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageQueryCustomizerOrganicMarket();
    var seek = TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageSeekOrganicMarket();

    var orderBy = TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarket();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTemplateRefactorExtensionStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrderingTypeOrganicMarketAttributeEnum.values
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
      seek.lastItem = ActorRepositoryStoreMapper
          .createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> organicMarketListResponse =
        await locator<JudoApiClient>().testTemplateRefactorFarmerListShops(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return organicMarketListResponse
        .map<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>(ActorRepositoryStoreMapper
            .createStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStoreFromTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket)
        .toList();
  }

  /// CREATE
  Future<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> testTemplateRefactorFarmerShopsCreate(
      FarmerStore owner, StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore target) async {
    final organicMarketForCreateAndUpdateRequest = ActorRepositoryStoreMapper
        .createTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketForCreateAndUpdateFromStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore(
            target);
    final organicMarketResponse =
        await locator<JudoApiClient>().testTemplateRefactorFarmerCreateInstanceShops(owner.internal__signedIdentifier, organicMarketForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper
        .createStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStoreFromTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(
            organicMarketResponse);
  }

  /// VALIDATE CREATE
  Future<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> testTemplateRefactorFarmerShopsValidateForCreate(
      FarmerStore owner, StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore target) async {
    final organicMarketForCreateAndUpdateRequest = ActorRepositoryStoreMapper
        .createTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketForCreateAndUpdateFromStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore(
            target);
    final organicMarketResponse = await locator<JudoApiClient>()
        .testTemplateRefactorFarmerValidateCreateInstanceShops(owner.internal__signedIdentifier, organicMarketForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper
        .createStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStoreFromTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(
            organicMarketResponse);
  }

  /// DELETE
  Future<void> testTemplateRefactorFarmerShopsDelete(
      FarmerStore owner, StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore target) async {
    return await locator<ActorRepository>().testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketDelete(target);
  }

  /// UPDATE
  Future<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> testTemplateRefactorFarmerShopsUpdate(
      FarmerStore owner, StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore target) async {
    return await locator<ActorRepository>().testTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketUpdate(target);
  }

  // Target relations
}
