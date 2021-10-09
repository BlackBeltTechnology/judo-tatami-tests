//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestTemplateRefactor::Actor
//
//   Relation: hairDressers
//   Relation owner: TestTemplateRefactor::Actor
//   Relation target: TestTemplateRefactor::HairDresser
//   Access: true
//
//    Relation: TestTemplateRefactor::Actor.hairDressers (TestTemplateRefactor::HairDresser) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestTemplateRefactor::HairDresser behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForHairDressers {
  /// GET Collection (Access)
  Future<List<HairDresserStore>> testTemplateRefactorActorHairDressersList(
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, HairDresserStore lastItem, bool reverse}) async {
    var queryCustomizer = TestTemplateRefactorExtensionQueryCustomizerHairDresser();
    var seek = TestTemplateRefactorExtensionSeekHairDresser();

    var orderBy = TestTemplateRefactorExtensionOrderingTypeHairDresser();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTemplateRefactorExtensionOrderingTypeHairDresserAttributeEnum.values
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
      seek.lastItem = ActorRepositoryStoreMapper.createTestTemplateRefactorOptionalTransferobjecttypesHairDresser(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> hairDresserListResponse = await locator<JudoApiClient>().testTemplateRefactorActorListHairDressers(null, input: queryCustomizer.toJson());
    return hairDresserListResponse.map<HairDresserStore>(ActorRepositoryStoreMapper.createHairDresserStoreFromTestTemplateRefactorHairDresser).toList();
  }

  /// CREATE (Access)
  Future<HairDresserStore> testTemplateRefactorActorHairDressersCreate(HairDresserStore target) async {
    final hairDresserForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorHairDresserForCreateAndUpdateFromHairDresserStore(target);
    final hairDresserResponse = await locator<JudoApiClient>().testTemplateRefactorActorCreateInstanceHairDressers(null, hairDresserForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createHairDresserStoreFromTestTemplateRefactorHairDresser(hairDresserResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<HairDresserStore> testTemplateRefactorActorHairDressersValidateForCreate(HairDresserStore target) async {
    final hairDresserForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorHairDresserForCreateAndUpdateFromHairDresserStore(target);
    final hairDresserResponse =
        await locator<JudoApiClient>().testTemplateRefactorActorValidateCreateInstanceHairDressers(null, hairDresserForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createHairDresserStoreFromTestTemplateRefactorHairDresser(hairDresserResponse);
  }

  /// DELETE (Access)
  Future<void> testTemplateRefactorActorHairDressersDelete(HairDresserStore target) async {
    return await locator<ActorRepository>().testTemplateRefactorHairDresserDelete(target);
  }

  /// UPDATE  (Access)
  Future<HairDresserStore> testTemplateRefactorActorHairDressersUpdate(HairDresserStore target) async {
    return await locator<ActorRepository>().testTemplateRefactorHairDresserUpdate(target);
  }

  // Target relations
  /// GET CREATE RANGE FOR shops
  Future<List<StrangePackageNameShopsServicesHairSalonStore>> testTemplateRefactorActorHairDressersRangeOfShopsToCreate(HairDresserStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsServicesHairSalonStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testTemplateRefactorHairDresserRangeOfShopsToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR shops
  Future<List<StrangePackageNameShopsServicesHairSalonStore>> testTemplateRefactorActorHairDressersRangeOfShopsToUpdate(HairDresserStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsServicesHairSalonStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testTemplateRefactorHairDresserRangeOfShopsToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET shops (Access) Collection
  Future<void> testTemplateRefactorActorHairDressersSetShops(HairDresserStore target, List<StrangePackageNameShopsServicesHairSalonStore> selected) async {
    return await locator<ActorRepository>().testTemplateRefactorHairDresserSetShops(target, selected);
  }

  /// ADD shops (Access)
  Future<void> testTemplateRefactorActorHairDressersAddShops(HairDresserStore target, List<StrangePackageNameShopsServicesHairSalonStore> selected) async {
    return await locator<ActorRepository>().testTemplateRefactorHairDresserAddShops(target, selected);
  }

  /// REMOVE shops (Access)
  Future<void> testTemplateRefactorActorHairDressersRemoveShops(HairDresserStore target, List<StrangePackageNameShopsServicesHairSalonStore> selected) async {
    return await locator<ActorRepository>().testTemplateRefactorHairDresserRemoveShops(target, selected);
  }
}
