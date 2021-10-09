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
//   Relation owner: TestTemplateRefactor::HairDresser
//   Relation target: TestTemplateRefactor::strange_packageName_shops::services::HairSalon
//   Access: false
//
//    Relation: TestTemplateRefactor::HairDresser.shops (TestTemplateRefactor::strange_packageName_shops::services::HairSalon) behaviours:  LIST  SET  ADD  REMOVE  RANGE  REFRESH
//    TransferObject: TestTemplateRefactor::strange_packageName_shops::services::HairSalon behaviours:  REFRESH

part of actor.repository;

class HairDresserRepositoryForShops {
  /// GET Collection
  Future<List<StrangePackageNameShopsServicesHairSalonStore>> testTemplateRefactorHairDresserShopsList(HairDresserStore owner,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsServicesHairSalonStore lastItem,
      bool reverse}) async {
    var queryCustomizer = TestTemplateRefactorExtensionStrangePackageNameShopsServicesQueryCustomizerHairSalon();
    var seek = TestTemplateRefactorExtensionStrangePackageNameShopsServicesSeekHairSalon();

    var orderBy = TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalon();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTemplateRefactorExtensionStrangePackageNameShopsServicesOrderingTypeHairSalonAttributeEnum.values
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
      seek.lastItem = ActorRepositoryStoreMapper.createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsServicesHairSalon(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> hairSalonListResponse =
        await locator<JudoApiClient>().testTemplateRefactorHairDresserListShops(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return hairSalonListResponse
        .map<StrangePackageNameShopsServicesHairSalonStore>(
            ActorRepositoryStoreMapper.createStrangePackageNameShopsServicesHairSalonStoreFromTestTemplateRefactorStrangePackageNameShopsServicesHairSalon)
        .toList();
  }

  // Target relations
}
