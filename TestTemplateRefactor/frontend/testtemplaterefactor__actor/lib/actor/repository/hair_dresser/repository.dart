//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestTemplateRefactor::Actor
//
//   Class: TestTemplateRefactor::HairDresser behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class HairDresserRepository {
  /// TEMPLATE (Default)
  Future<HairDresserStore> testTemplateRefactorHairDresserDefault() async {
    final response = await locator<JudoApiClient>().testTemplateRefactorHairDresserGetTemplateHairDresser();
    return ActorRepositoryStoreMapper.createHairDresserStoreFromTestTemplateRefactorHairDresser(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<HairDresserStore> testTemplateRefactorHairDresserGetByIdentifier(HairDresserStore target, {String mask}) async {
    var queryCustomizer = TestTemplateRefactorExtensionQueryCustomizerHairDresser();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final hairDresserResponse = await locator<JudoApiClient>()
        .testTemplateRefactorHairDresserRefreshInstanceTestTemplateRefactorHairDresser(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createHairDresserStoreFromTestTemplateRefactorHairDresser(hairDresserResponse);
  }

  /// VALIDATE UPDATE
  Future<HairDresserStore> testTemplateRefactorHairDresserValidateForUpdate(HairDresserStore target) async {
    final hairDresserRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorHairDresserForCreateAndUpdateFromHairDresserStore(target);
    final hairDresserResponse = await locator<JudoApiClient>()
        .testTemplateRefactorHairDresserValidateUpdateInstanceTestTemplateRefactorHairDresser(target.internal__signedIdentifier, hairDresserRequest);
    return ActorRepositoryStoreMapper.createHairDresserStoreFromTestTemplateRefactorHairDresser(hairDresserResponse);
  }

  /// DELETE
  Future<void> testTemplateRefactorHairDresserDelete(HairDresserStore target) async {
    return await locator<JudoApiClient>().testTemplateRefactorHairDresserDeleteInstanceTestTemplateRefactorHairDresser(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<HairDresserStore> testTemplateRefactorHairDresserUpdate(HairDresserStore target) async {
    final hairDresserRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorHairDresserForCreateAndUpdateFromHairDresserStore(target);
    final hairDresserResponse = await locator<JudoApiClient>()
        .testTemplateRefactorHairDresserUpdateInstanceTestTemplateRefactorHairDresser(target.internal__signedIdentifier, hairDresserRequest);
    return ActorRepositoryStoreMapper.createHairDresserStoreFromTestTemplateRefactorHairDresser(hairDresserResponse);
  }

  /// GET CREATE RANGE FOR shops
  Future<List<StrangePackageNameShopsServicesHairSalonStore>> testTemplateRefactorHairDresserRangeOfShopsToCreate(HairDresserStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsServicesHairSalonStore lastItem,
      bool reverse}) async {
    var hairDresserRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorExtensionGetRangeInputHairDresserShopsFromHairDresserStore(target);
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

    hairDresserRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> hairSalonListResponse = await locator<JudoApiClient>().testTemplateRefactorHairDresserGetRangeReferenceShops(input: hairDresserRequest);

    return hairSalonListResponse
        .map<StrangePackageNameShopsServicesHairSalonStore>(
            ActorRepositoryStoreMapper.createStrangePackageNameShopsServicesHairSalonStoreFromTestTemplateRefactorStrangePackageNameShopsServicesHairSalon)
        .toList();
  }

  /// GET UPDATE RANGE FOR shops
  Future<List<StrangePackageNameShopsServicesHairSalonStore>> testTemplateRefactorHairDresserRangeOfShopsToUpdate(HairDresserStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      StrangePackageNameShopsServicesHairSalonStore lastItem,
      bool reverse}) async {
    var hairDresserRequest = ActorRepositoryStoreMapper.createTestTemplateRefactorExtensionGetRangeInputHairDresserShopsFromHairDresserStore(target);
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

    hairDresserRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> hairSalonListResponse = await locator<JudoApiClient>().testTemplateRefactorHairDresserGetRangeReferenceShops(input: hairDresserRequest);

    return hairSalonListResponse
        .map<StrangePackageNameShopsServicesHairSalonStore>(
            ActorRepositoryStoreMapper.createStrangePackageNameShopsServicesHairSalonStoreFromTestTemplateRefactorStrangePackageNameShopsServicesHairSalon)
        .toList();
  }

  /// SET shops (Collection)
  Future<void> testTemplateRefactorHairDresserSetShops(HairDresserStore target, List<StrangePackageNameShopsServicesHairSalonStore> selected) async {
    List<dynamic> itemsToSet = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testTemplateRefactorHairDresserSetReferenceShops(target.internal__signedIdentifier, itemsToSet);
  }

  /// ADD shops
  Future<void> testTemplateRefactorHairDresserAddShops(HairDresserStore target, List<StrangePackageNameShopsServicesHairSalonStore> selected) async {
    List<dynamic> itemsToAdd = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testTemplateRefactorHairDresserAddReferenceShops(target.internal__signedIdentifier, itemsToAdd);
  }

  /// REMOVE shops
  Future<void> testTemplateRefactorHairDresserRemoveShops(HairDresserStore target, List<StrangePackageNameShopsServicesHairSalonStore> selected) async {
    List<dynamic> itemsToRemove = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testTemplateRefactorHairDresserRemoveReferenceShops(target.internal__signedIdentifier, itemsToRemove);
  }
}
