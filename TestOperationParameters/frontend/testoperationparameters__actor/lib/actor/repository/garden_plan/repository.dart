//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Class: TestOperationParameters::GardenPlan behaviours:  TEMPLATE

part of actor.repository;

class GardenPlanRepository {
  /// TEMPLATE (Default)
  Future<GardenPlanStore> testOperationParametersGardenPlanDefault() async {
    final response = await locator<JudoApiClient>().testOperationParametersGardenPlanGetTemplateGardenPlan();
    return ActorRepositoryStoreMapper.createGardenPlanStoreFromTestOperationParametersGardenPlan(response);
  }

  /// GET CREATE RANGE FOR flowers
  Future<List<FlowerInfoStore>> testOperationParametersGardenPlanRangeOfFlowersToCreate(GardenPlanStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, FlowerInfoStore lastItem, bool reverse}) async {
    var gardenPlanRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputGardenPlanFlowersFromGardenPlanStore(target);
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerFlowerInfo();
    var seek = TestOperationParametersExtensionSeekFlowerInfo();

    var orderBy = TestOperationParametersExtensionOrderingTypeFlowerInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'colour') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.colour.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'type') {
          var filter = repository_filters[filter_key.FlowerType](element);
          queryCustomizer.type.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesFlowerInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    gardenPlanRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> flowerInfoListResponse = await locator<JudoApiClient>().testOperationParametersGardenPlanGetRangeReferenceFlowers(input: gardenPlanRequest);

    return flowerInfoListResponse.map<FlowerInfoStore>(ActorRepositoryStoreMapper.createFlowerInfoStoreFromTestOperationParametersFlowerInfo).toList();
  }

  /// GET UPDATE RANGE FOR flowers
  Future<List<FlowerInfoStore>> testOperationParametersGardenPlanRangeOfFlowersToUpdate(GardenPlanStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, FlowerInfoStore lastItem, bool reverse}) async {
    var gardenPlanRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputGardenPlanFlowersFromGardenPlanStore(target);
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerFlowerInfo();
    var seek = TestOperationParametersExtensionSeekFlowerInfo();

    var orderBy = TestOperationParametersExtensionOrderingTypeFlowerInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'colour') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.colour.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'type') {
          var filter = repository_filters[filter_key.FlowerType](element);
          queryCustomizer.type.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesFlowerInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    gardenPlanRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> flowerInfoListResponse = await locator<JudoApiClient>().testOperationParametersGardenPlanGetRangeReferenceFlowers(input: gardenPlanRequest);

    return flowerInfoListResponse.map<FlowerInfoStore>(ActorRepositoryStoreMapper.createFlowerInfoStoreFromTestOperationParametersFlowerInfo).toList();
  }

  /// GET CREATE RANGE FOR gnome
  Future<List<GnomeInfoStore>> testOperationParametersGardenPlanRangeOfGnomeToCreate(GardenPlanStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, GnomeInfoStore lastItem, bool reverse}) async {
    var gardenPlanRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputGardenPlanGnomeFromGardenPlanStore(target);
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerGnomeInfo();
    var seek = TestOperationParametersExtensionSeekGnomeInfo();

    var orderBy = TestOperationParametersExtensionOrderingTypeGnomeInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'hatColour') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.hatColour.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesGnomeInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    gardenPlanRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> gnomeInfoListResponse = await locator<JudoApiClient>().testOperationParametersGardenPlanGetRangeReferenceGnome(input: gardenPlanRequest);

    return gnomeInfoListResponse.map<GnomeInfoStore>(ActorRepositoryStoreMapper.createGnomeInfoStoreFromTestOperationParametersGnomeInfo).toList();
  }

  /// GET UPDATE RANGE FOR gnome
  Future<List<GnomeInfoStore>> testOperationParametersGardenPlanRangeOfGnomeToUpdate(GardenPlanStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, GnomeInfoStore lastItem, bool reverse}) async {
    var gardenPlanRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputGardenPlanGnomeFromGardenPlanStore(target);
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerGnomeInfo();
    var seek = TestOperationParametersExtensionSeekGnomeInfo();

    var orderBy = TestOperationParametersExtensionOrderingTypeGnomeInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'hatColour') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.hatColour.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesGnomeInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    gardenPlanRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> gnomeInfoListResponse = await locator<JudoApiClient>().testOperationParametersGardenPlanGetRangeReferenceGnome(input: gardenPlanRequest);

    return gnomeInfoListResponse.map<GnomeInfoStore>(ActorRepositoryStoreMapper.createGnomeInfoStoreFromTestOperationParametersGnomeInfo).toList();
  }
}
