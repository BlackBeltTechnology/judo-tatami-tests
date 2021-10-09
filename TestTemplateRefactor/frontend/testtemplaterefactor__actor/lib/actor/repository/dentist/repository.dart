//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestTemplateRefactor::Actor
//
//   Class: TestTemplateRefactor::Dentist behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class DentistRepository {
  /// TEMPLATE (Default)
  Future<DentistStore> testTemplateRefactorDentistDefault() async {
    final response = await locator<JudoApiClient>().testTemplateRefactorDentistGetTemplateDentist();
    return ActorRepositoryStoreMapper.createDentistStoreFromTestTemplateRefactorDentist(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<DentistStore> testTemplateRefactorDentistGetByIdentifier(DentistStore target, {String mask}) async {
    var queryCustomizer = TestTemplateRefactorExtensionQueryCustomizerDentist();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final dentistResponse = await locator<JudoApiClient>()
        .testTemplateRefactorDentistRefreshInstanceTestTemplateRefactorDentist(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createDentistStoreFromTestTemplateRefactorDentist(dentistResponse);
  }

  /// VALIDATE UPDATE
  Future<DentistStore> testTemplateRefactorDentistValidateForUpdate(DentistStore target) async {
    final dentistRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorDentistForCreateAndUpdateFromDentistStore(target);
    final dentistResponse = await locator<JudoApiClient>()
        .testTemplateRefactorDentistValidateUpdateInstanceTestTemplateRefactorDentist(target.internal__signedIdentifier, dentistRequest);
    return ActorRepositoryStoreMapper.createDentistStoreFromTestTemplateRefactorDentist(dentistResponse);
  }

  /// DELETE
  Future<void> testTemplateRefactorDentistDelete(DentistStore target) async {
    return await locator<JudoApiClient>().testTemplateRefactorDentistDeleteInstanceTestTemplateRefactorDentist(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<DentistStore> testTemplateRefactorDentistUpdate(DentistStore target) async {
    final dentistRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorDentistForCreateAndUpdateFromDentistStore(target);
    final dentistResponse =
        await locator<JudoApiClient>().testTemplateRefactorDentistUpdateInstanceTestTemplateRefactorDentist(target.internal__signedIdentifier, dentistRequest);
    return ActorRepositoryStoreMapper.createDentistStoreFromTestTemplateRefactorDentist(dentistResponse);
  }

  /// GET CREATE RANGE FOR shops
  Future<List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore>> testTemplateRefactorDentistRangeOfShopsToCreate(DentistStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsServicesMedicalServicesDentalClinicStore lastItem,
      bool reverse}) async {
    var dentistRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorExtensionGetRangeInputDentistShopsFromDentistStore(target);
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

    dentistRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> dentalClinicListResponse = await locator<JudoApiClient>().testTemplateRefactorDentistGetRangeReferenceShops(input: dentistRequest);

    return dentalClinicListResponse
        .map<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore>(ActorRepositoryStoreMapper
            .createStrangePackageNameShopsServicesMedicalServicesDentalClinicStoreFromTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinic)
        .toList();
  }

  /// GET UPDATE RANGE FOR shops
  Future<List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore>> testTemplateRefactorDentistRangeOfShopsToUpdate(DentistStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsServicesMedicalServicesDentalClinicStore lastItem,
      bool reverse}) async {
    var dentistRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorExtensionGetRangeInputDentistShopsFromDentistStore(target);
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

    dentistRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> dentalClinicListResponse = await locator<JudoApiClient>().testTemplateRefactorDentistGetRangeReferenceShops(input: dentistRequest);

    return dentalClinicListResponse
        .map<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore>(ActorRepositoryStoreMapper
            .createStrangePackageNameShopsServicesMedicalServicesDentalClinicStoreFromTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinic)
        .toList();
  }

  /// SET shops (Collection)
  Future<void> testTemplateRefactorDentistSetShops(DentistStore target, List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore> selected) async {
    List<dynamic> itemsToSet = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testTemplateRefactorDentistSetReferenceShops(target.internal__signedIdentifier, itemsToSet);
  }

  /// ADD shops
  Future<void> testTemplateRefactorDentistAddShops(DentistStore target, List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore> selected) async {
    List<dynamic> itemsToAdd = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testTemplateRefactorDentistAddReferenceShops(target.internal__signedIdentifier, itemsToAdd);
  }

  /// REMOVE shops
  Future<void> testTemplateRefactorDentistRemoveShops(
      DentistStore target, List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore> selected) async {
    List<dynamic> itemsToRemove = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testTemplateRefactorDentistRemoveReferenceShops(target.internal__signedIdentifier, itemsToRemove);
  }

  /// GET CREATE RANGE FOR shopsStrangeNameRelation
  Future<List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore>> testTemplateRefactorDentistRangeOfShopsStrangeNameRelationToCreate(
      DentistStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore lastItem,
      bool reverse}) async {
    var dentistRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorExtensionGetRangeInputDentistShopsStrangeNameRelationFromDentistStore(target);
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

    dentistRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> organicMarketListResponse =
        await locator<JudoApiClient>().testTemplateRefactorDentistGetRangeReferenceShopsStrangeNameRelation(input: dentistRequest);

    return organicMarketListResponse
        .map<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore>(ActorRepositoryStoreMapper
            .createStrangePackageNameShopsServicesMedicalServicesOrganicMarketStoreFromTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarket)
        .toList();
  }

  /// GET UPDATE RANGE FOR shopsStrangeNameRelation
  Future<List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore>> testTemplateRefactorDentistRangeOfShopsStrangeNameRelationToUpdate(
      DentistStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore lastItem,
      bool reverse}) async {
    var dentistRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorExtensionGetRangeInputDentistShopsStrangeNameRelationFromDentistStore(target);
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

    dentistRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> organicMarketListResponse =
        await locator<JudoApiClient>().testTemplateRefactorDentistGetRangeReferenceShopsStrangeNameRelation(input: dentistRequest);

    return organicMarketListResponse
        .map<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore>(ActorRepositoryStoreMapper
            .createStrangePackageNameShopsServicesMedicalServicesOrganicMarketStoreFromTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarket)
        .toList();
  }

  /// SET shopsStrangeNameRelation (Collection)
  Future<void> testTemplateRefactorDentistSetShopsStrangeNameRelation(
      DentistStore target, List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore> selected) async {
    List<dynamic> itemsToSet = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testTemplateRefactorDentistSetReferenceShopsStrangeNameRelation(target.internal__signedIdentifier, itemsToSet);
  }

  /// ADD shopsStrangeNameRelation
  Future<void> testTemplateRefactorDentistAddShopsStrangeNameRelation(
      DentistStore target, List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore> selected) async {
    List<dynamic> itemsToAdd = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testTemplateRefactorDentistAddReferenceShopsStrangeNameRelation(target.internal__signedIdentifier, itemsToAdd);
  }

  /// REMOVE shopsStrangeNameRelation
  Future<void> testTemplateRefactorDentistRemoveShopsStrangeNameRelation(
      DentistStore target, List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore> selected) async {
    List<dynamic> itemsToRemove = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testTemplateRefactorDentistRemoveReferenceShopsStrangeNameRelation(target.internal__signedIdentifier, itemsToRemove);
  }
}
