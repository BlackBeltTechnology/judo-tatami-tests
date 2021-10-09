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
//   Relation owner: TestTemplateRefactor::Dentist
//   Relation target: TestTemplateRefactor::strange_packageName_shops::services::medicalServices::DentalClinic
//   Access: false
//
//    Relation: TestTemplateRefactor::Dentist.shops (TestTemplateRefactor::strange_packageName_shops::services::medicalServices::DentalClinic) behaviours:  LIST  SET  ADD  REMOVE  RANGE  REFRESH
//    TransferObject: TestTemplateRefactor::strange_packageName_shops::services::medicalServices::DentalClinic behaviours:  REFRESH

part of actor.repository;

class DentistRepositoryForShops {
  /// GET Collection
  Future<List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore>> testTemplateRefactorDentistShopsList(DentistStore owner,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsServicesMedicalServicesDentalClinicStore lastItem,
      bool reverse}) async {
    var queryCustomizer = TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerDentalClinic();
    var seek = TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesSeekDentalClinic();

    var orderBy = TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinic();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesOrderingTypeDentalClinicAttributeEnum.values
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
          ActorRepositoryStoreMapper.createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsServicesMedicalServicesDentalClinic(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> dentalClinicListResponse =
        await locator<JudoApiClient>().testTemplateRefactorDentistListShops(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return dentalClinicListResponse
        .map<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore>(ActorRepositoryStoreMapper
            .createStrangePackageNameShopsServicesMedicalServicesDentalClinicStoreFromTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinic)
        .toList();
  }

  // Target relations
}
