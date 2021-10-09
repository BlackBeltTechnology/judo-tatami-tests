//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestTemplateRefactor::Actor
//
//   Class: TestTemplateRefactor::OwnerInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class OwnerInfoRepository {
  /// TEMPLATE (Default)
  Future<OwnerInfoStore> testTemplateRefactorOwnerInfoDefault() async {
    final response = await locator<JudoApiClient>().testTemplateRefactorOwnerInfoGetTemplateOwnerInfo();
    return ActorRepositoryStoreMapper.createOwnerInfoStoreFromTestTemplateRefactorOwnerInfo(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<OwnerInfoStore> testTemplateRefactorOwnerInfoGetByIdentifier(OwnerInfoStore target, {String mask}) async {
    var queryCustomizer = TestTemplateRefactorExtensionQueryCustomizerOwnerInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final ownerInfoResponse = await locator<JudoApiClient>()
        .testTemplateRefactorOwnerInfoRefreshInstanceTestTemplateRefactorOwnerInfo(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createOwnerInfoStoreFromTestTemplateRefactorOwnerInfo(ownerInfoResponse);
  }

  /// VALIDATE UPDATE
  Future<OwnerInfoStore> testTemplateRefactorOwnerInfoValidateForUpdate(OwnerInfoStore target) async {
    final ownerInfoRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorOwnerInfoForCreateAndUpdateFromOwnerInfoStore(target);
    final ownerInfoResponse = await locator<JudoApiClient>()
        .testTemplateRefactorOwnerInfoValidateUpdateInstanceTestTemplateRefactorOwnerInfo(target.internal__signedIdentifier, ownerInfoRequest);
    return ActorRepositoryStoreMapper.createOwnerInfoStoreFromTestTemplateRefactorOwnerInfo(ownerInfoResponse);
  }

  /// DELETE
  Future<void> testTemplateRefactorOwnerInfoDelete(OwnerInfoStore target) async {
    return await locator<JudoApiClient>().testTemplateRefactorOwnerInfoDeleteInstanceTestTemplateRefactorOwnerInfo(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<OwnerInfoStore> testTemplateRefactorOwnerInfoUpdate(OwnerInfoStore target) async {
    final ownerInfoRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorOwnerInfoForCreateAndUpdateFromOwnerInfoStore(target);
    final ownerInfoResponse = await locator<JudoApiClient>()
        .testTemplateRefactorOwnerInfoUpdateInstanceTestTemplateRefactorOwnerInfo(target.internal__signedIdentifier, ownerInfoRequest);
    return ActorRepositoryStoreMapper.createOwnerInfoStoreFromTestTemplateRefactorOwnerInfo(ownerInfoResponse);
  }

  /// GET CREATE RANGE FOR shops
  Future<List<StrangePackageNameShopsGiftShopStore>> testTemplateRefactorOwnerInfoRangeOfShopsToCreate(OwnerInfoStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsGiftShopStore lastItem,
      bool reverse}) async {
    var ownerInfoRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorExtensionGetRangeInputOwnerInfoShopsFromOwnerInfoStore(target);
    var queryCustomizer = TestTemplateRefactorExtensionStrangePackageNameShopsQueryCustomizerGiftShop();
    var seek = TestTemplateRefactorExtensionStrangePackageNameShopsSeekGiftShop();

    var orderBy = TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShop();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShopAttributeEnum.values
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
      seek.lastItem = ActorRepositoryStoreMapper.createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsGiftShop(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    ownerInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> giftShopListResponse = await locator<JudoApiClient>().testTemplateRefactorOwnerInfoGetRangeReferenceShops(input: ownerInfoRequest);

    return giftShopListResponse
        .map<StrangePackageNameShopsGiftShopStore>(
            ActorRepositoryStoreMapper.createStrangePackageNameShopsGiftShopStoreFromTestTemplateRefactorStrangePackageNameShopsGiftShop)
        .toList();
  }

  /// GET UPDATE RANGE FOR shops
  Future<List<StrangePackageNameShopsGiftShopStore>> testTemplateRefactorOwnerInfoRangeOfShopsToUpdate(OwnerInfoStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsGiftShopStore lastItem,
      bool reverse}) async {
    var ownerInfoRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorExtensionGetRangeInputOwnerInfoShopsFromOwnerInfoStore(target);
    var queryCustomizer = TestTemplateRefactorExtensionStrangePackageNameShopsQueryCustomizerGiftShop();
    var seek = TestTemplateRefactorExtensionStrangePackageNameShopsSeekGiftShop();

    var orderBy = TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShop();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTemplateRefactorExtensionStrangePackageNameShopsOrderingTypeGiftShopAttributeEnum.values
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
      seek.lastItem = ActorRepositoryStoreMapper.createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsGiftShop(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    ownerInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> giftShopListResponse = await locator<JudoApiClient>().testTemplateRefactorOwnerInfoGetRangeReferenceShops(input: ownerInfoRequest);

    return giftShopListResponse
        .map<StrangePackageNameShopsGiftShopStore>(
            ActorRepositoryStoreMapper.createStrangePackageNameShopsGiftShopStoreFromTestTemplateRefactorStrangePackageNameShopsGiftShop)
        .toList();
  }

  /// SET shops (Collection)
  Future<void> testTemplateRefactorOwnerInfoSetShops(OwnerInfoStore target, List<StrangePackageNameShopsGiftShopStore> selected) async {
    List<dynamic> itemsToSet = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testTemplateRefactorOwnerInfoSetReferenceShops(target.internal__signedIdentifier, itemsToSet);
  }

  /// ADD shops
  Future<void> testTemplateRefactorOwnerInfoAddShops(OwnerInfoStore target, List<StrangePackageNameShopsGiftShopStore> selected) async {
    List<dynamic> itemsToAdd = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testTemplateRefactorOwnerInfoAddReferenceShops(target.internal__signedIdentifier, itemsToAdd);
  }

  /// REMOVE shops
  Future<void> testTemplateRefactorOwnerInfoRemoveShops(OwnerInfoStore target, List<StrangePackageNameShopsGiftShopStore> selected) async {
    List<dynamic> itemsToRemove = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testTemplateRefactorOwnerInfoRemoveReferenceShops(target.internal__signedIdentifier, itemsToRemove);
  }
}
