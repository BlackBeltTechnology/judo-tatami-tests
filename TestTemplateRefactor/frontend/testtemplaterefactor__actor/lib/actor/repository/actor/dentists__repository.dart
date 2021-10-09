//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestTemplateRefactor::Actor
//
//   Relation: dentists
//   Relation owner: TestTemplateRefactor::Actor
//   Relation target: TestTemplateRefactor::Dentist
//   Access: true
//
//    Relation: TestTemplateRefactor::Actor.dentists (TestTemplateRefactor::Dentist) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestTemplateRefactor::Dentist behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForDentists {
  /// GET Collection (Access)
  Future<List<DentistStore>> testTemplateRefactorActorDentistsList(
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, DentistStore lastItem, bool reverse}) async {
    var queryCustomizer = TestTemplateRefactorExtensionQueryCustomizerDentist();
    var seek = TestTemplateRefactorExtensionSeekDentist();

    var orderBy = TestTemplateRefactorExtensionOrderingTypeDentist();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTemplateRefactorExtensionOrderingTypeDentistAttributeEnum.values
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
      seek.lastItem = ActorRepositoryStoreMapper.createTestTemplateRefactorOptionalTransferobjecttypesDentist(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> dentistListResponse = await locator<JudoApiClient>().testTemplateRefactorActorListDentists(null, input: queryCustomizer.toJson());
    return dentistListResponse.map<DentistStore>(ActorRepositoryStoreMapper.createDentistStoreFromTestTemplateRefactorDentist).toList();
  }

  /// CREATE (Access)
  Future<DentistStore> testTemplateRefactorActorDentistsCreate(DentistStore target) async {
    final dentistForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorDentistForCreateAndUpdateFromDentistStore(target);
    final dentistResponse = await locator<JudoApiClient>().testTemplateRefactorActorCreateInstanceDentists(null, dentistForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createDentistStoreFromTestTemplateRefactorDentist(dentistResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<DentistStore> testTemplateRefactorActorDentistsValidateForCreate(DentistStore target) async {
    final dentistForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorDentistForCreateAndUpdateFromDentistStore(target);
    final dentistResponse = await locator<JudoApiClient>().testTemplateRefactorActorValidateCreateInstanceDentists(null, dentistForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createDentistStoreFromTestTemplateRefactorDentist(dentistResponse);
  }

  /// DELETE (Access)
  Future<void> testTemplateRefactorActorDentistsDelete(DentistStore target) async {
    return await locator<ActorRepository>().testTemplateRefactorDentistDelete(target);
  }

  /// UPDATE  (Access)
  Future<DentistStore> testTemplateRefactorActorDentistsUpdate(DentistStore target) async {
    return await locator<ActorRepository>().testTemplateRefactorDentistUpdate(target);
  }

  // Target relations
  /// GET CREATE RANGE FOR shops
  Future<List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore>> testTemplateRefactorActorDentistsRangeOfShopsToCreate(DentistStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsServicesMedicalServicesDentalClinicStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testTemplateRefactorDentistRangeOfShopsToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR shops
  Future<List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore>> testTemplateRefactorActorDentistsRangeOfShopsToUpdate(DentistStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsServicesMedicalServicesDentalClinicStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testTemplateRefactorDentistRangeOfShopsToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET shops (Access) Collection
  Future<void> testTemplateRefactorActorDentistsSetShops(
      DentistStore target, List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore> selected) async {
    return await locator<ActorRepository>().testTemplateRefactorDentistSetShops(target, selected);
  }

  /// ADD shops (Access)
  Future<void> testTemplateRefactorActorDentistsAddShops(
      DentistStore target, List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore> selected) async {
    return await locator<ActorRepository>().testTemplateRefactorDentistAddShops(target, selected);
  }

  /// REMOVE shops (Access)
  Future<void> testTemplateRefactorActorDentistsRemoveShops(
      DentistStore target, List<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore> selected) async {
    return await locator<ActorRepository>().testTemplateRefactorDentistRemoveShops(target, selected);
  }

  /// GET CREATE RANGE FOR shopsStrangeNameRelation
  Future<List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore>> testTemplateRefactorActorDentistsRangeOfShopsStrangeNameRelationToCreate(
      DentistStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testTemplateRefactorDentistRangeOfShopsStrangeNameRelationToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR shopsStrangeNameRelation
  Future<List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore>> testTemplateRefactorActorDentistsRangeOfShopsStrangeNameRelationToUpdate(
      DentistStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testTemplateRefactorDentistRangeOfShopsStrangeNameRelationToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET shopsStrangeNameRelation (Access) Collection
  Future<void> testTemplateRefactorActorDentistsSetShopsStrangeNameRelation(
      DentistStore target, List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore> selected) async {
    return await locator<ActorRepository>().testTemplateRefactorDentistSetShopsStrangeNameRelation(target, selected);
  }

  /// ADD shopsStrangeNameRelation (Access)
  Future<void> testTemplateRefactorActorDentistsAddShopsStrangeNameRelation(
      DentistStore target, List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore> selected) async {
    return await locator<ActorRepository>().testTemplateRefactorDentistAddShopsStrangeNameRelation(target, selected);
  }

  /// REMOVE shopsStrangeNameRelation (Access)
  Future<void> testTemplateRefactorActorDentistsRemoveShopsStrangeNameRelation(
      DentistStore target, List<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore> selected) async {
    return await locator<ActorRepository>().testTemplateRefactorDentistRemoveShopsStrangeNameRelation(target, selected);
  }
}
