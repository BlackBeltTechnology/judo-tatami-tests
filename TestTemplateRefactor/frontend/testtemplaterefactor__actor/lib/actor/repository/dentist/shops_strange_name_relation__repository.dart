//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestTemplateRefactor::Actor
//
//   Relation: shops_strange_NameRelation
//   Relation owner: TestTemplateRefactor::Dentist
//   Relation target: TestTemplateRefactor::strange_packageName_shops::services::medicalServices::OrganicMarket
//   Access: false
//
//    Relation: TestTemplateRefactor::Dentist.shopsStrangeNameRelation (TestTemplateRefactor::strange_packageName_shops::services::medicalServices::OrganicMarket) behaviours:  LIST  SET  ADD  REMOVE  RANGE  REFRESH
//    TransferObject: TestTemplateRefactor::strange_packageName_shops::services::medicalServices::OrganicMarket behaviours:  REFRESH

part of actor.repository;

class DentistRepositoryForShopsStrangeNameRelation {
  /// GET Collection
  Future<List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore>> testTemplateRefactorDentistShopsStrangeNameRelationList(DentistStore owner,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore lastItem,
      bool reverse}) async {
    var queryCustomizer = TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerOrganicMarket();
    var seek = TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekOrganicMarket();

    var orderBy = TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarket();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeOrganicMarketAttributeEnum.values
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
      seek.lastItem =
          ActorRepositoryStoreMapper.createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsServicesMedicalServicesOrganicMarket(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> organicMarketListResponse = await locator<JudoApiClient>()
        .testTemplateRefactorDentistListShopsStrangeNameRelation(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return organicMarketListResponse
        .map<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore>(ActorRepositoryStoreMapper
            .createStrangePackageNameShopsServicesMedicalServicesOrganicMarketStoreFromTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarket)
        .toList();
  }

  // Target relations
}
