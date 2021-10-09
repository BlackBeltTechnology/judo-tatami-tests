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
//   Relation owner: TestTemplateRefactor::OwnerInfo
//   Relation target: TestTemplateRefactor::strange_packageName_shops::GiftShop
//   Access: false
//
//    Relation: TestTemplateRefactor::OwnerInfo.shops (TestTemplateRefactor::strange_packageName_shops::GiftShop) behaviours:  LIST  SET  ADD  REMOVE  RANGE  REFRESH
//    TransferObject: TestTemplateRefactor::strange_packageName_shops::GiftShop behaviours:  REFRESH

part of actor.repository;

class OwnerInfoRepositoryForShops {
  /// GET Collection
  Future<List<StrangePackageNameShopsGiftShopStore>> testTemplateRefactorOwnerInfoShopsList(OwnerInfoStore owner,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsGiftShopStore lastItem,
      bool reverse}) async {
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

    List<dynamic> giftShopListResponse =
        await locator<JudoApiClient>().testTemplateRefactorOwnerInfoListShops(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return giftShopListResponse
        .map<StrangePackageNameShopsGiftShopStore>(
            ActorRepositoryStoreMapper.createStrangePackageNameShopsGiftShopStoreFromTestTemplateRefactorStrangePackageNameShopsGiftShop)
        .toList();
  }

  // Target relations
}
