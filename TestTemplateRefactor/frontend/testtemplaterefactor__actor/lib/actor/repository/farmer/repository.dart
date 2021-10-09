//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestTemplateRefactor::Actor
//
//   Class: TestTemplateRefactor::Farmer behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class FarmerRepository {
  /// TEMPLATE (Default)
  Future<FarmerStore> testTemplateRefactorFarmerDefault() async {
    final response = await locator<JudoApiClient>().testTemplateRefactorFarmerGetTemplateFarmer();
    return ActorRepositoryStoreMapper.createFarmerStoreFromTestTemplateRefactorFarmer(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<FarmerStore> testTemplateRefactorFarmerGetByIdentifier(FarmerStore target, {String mask}) async {
    var queryCustomizer = TestTemplateRefactorExtensionQueryCustomizerFarmer();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final farmerResponse = await locator<JudoApiClient>()
        .testTemplateRefactorFarmerRefreshInstanceTestTemplateRefactorFarmer(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createFarmerStoreFromTestTemplateRefactorFarmer(farmerResponse);
  }

  /// VALIDATE UPDATE
  Future<FarmerStore> testTemplateRefactorFarmerValidateForUpdate(FarmerStore target) async {
    final farmerRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorFarmerForCreateAndUpdateFromFarmerStore(target);
    final farmerResponse = await locator<JudoApiClient>()
        .testTemplateRefactorFarmerValidateUpdateInstanceTestTemplateRefactorFarmer(target.internal__signedIdentifier, farmerRequest);
    return ActorRepositoryStoreMapper.createFarmerStoreFromTestTemplateRefactorFarmer(farmerResponse);
  }

  /// DELETE
  Future<void> testTemplateRefactorFarmerDelete(FarmerStore target) async {
    return await locator<JudoApiClient>().testTemplateRefactorFarmerDeleteInstanceTestTemplateRefactorFarmer(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<FarmerStore> testTemplateRefactorFarmerUpdate(FarmerStore target) async {
    final farmerRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorFarmerForCreateAndUpdateFromFarmerStore(target);
    final farmerResponse =
        await locator<JudoApiClient>().testTemplateRefactorFarmerUpdateInstanceTestTemplateRefactorFarmer(target.internal__signedIdentifier, farmerRequest);
    return ActorRepositoryStoreMapper.createFarmerStoreFromTestTemplateRefactorFarmer(farmerResponse);
  }

  /// GET CREATE RANGE FOR shops
  Future<List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>> testTemplateRefactorFarmerRangeOfShopsToCreate(FarmerStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore lastItem,
      bool reverse}) async {
    var farmerRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorExtensionGetRangeInputFarmerShopsFromFarmerStore(target);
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

    farmerRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> organicMarketListResponse = await locator<JudoApiClient>().testTemplateRefactorFarmerGetRangeReferenceShops(input: farmerRequest);

    return organicMarketListResponse
        .map<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>(ActorRepositoryStoreMapper
            .createStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStoreFromTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket)
        .toList();
  }

  /// GET UPDATE RANGE FOR shops
  Future<List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>> testTemplateRefactorFarmerRangeOfShopsToUpdate(FarmerStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore lastItem,
      bool reverse}) async {
    var farmerRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorExtensionGetRangeInputFarmerShopsFromFarmerStore(target);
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

    farmerRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> organicMarketListResponse = await locator<JudoApiClient>().testTemplateRefactorFarmerGetRangeReferenceShops(input: farmerRequest);

    return organicMarketListResponse
        .map<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>(ActorRepositoryStoreMapper
            .createStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStoreFromTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket)
        .toList();
  }

  /// SET shops (Collection)
  Future<void> testTemplateRefactorFarmerSetShops(
      FarmerStore target, List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> selected) async {
    List<dynamic> itemsToSet = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testTemplateRefactorFarmerSetReferenceShops(target.internal__signedIdentifier, itemsToSet);
  }

  /// ADD shops
  Future<void> testTemplateRefactorFarmerAddShops(
      FarmerStore target, List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> selected) async {
    List<dynamic> itemsToAdd = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testTemplateRefactorFarmerAddReferenceShops(target.internal__signedIdentifier, itemsToAdd);
  }

  /// REMOVE shops
  Future<void> testTemplateRefactorFarmerRemoveShops(
      FarmerStore target, List<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore> selected) async {
    List<dynamic> itemsToRemove = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testTemplateRefactorFarmerRemoveReferenceShops(target.internal__signedIdentifier, itemsToRemove);
  }
}
