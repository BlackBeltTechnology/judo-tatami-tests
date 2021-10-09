//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Relation: redFlowers
//   Relation owner: TestOperationParameters::Garden
//   Relation target: TestOperationParameters::Flower
//   Access: false
//
//    Relation: TestOperationParameters::Garden.redFlowers (TestOperationParameters::Flower) behaviours:  LIST  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOperationParameters::Flower behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class GardenRepositoryForRedFlowers {
  /// GET Collection
  Future<List<FlowerStore>> testOperationParametersGardenRedFlowersList(GardenStore owner,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, FlowerStore lastItem, bool reverse}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerFlower();
    var seek = TestOperationParametersExtensionSeekFlower();

    var orderBy = TestOperationParametersExtensionOrderingTypeFlower();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeFlowerAttributeEnum.values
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
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesFlower(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> flowerListResponse =
        await locator<JudoApiClient>().testOperationParametersGardenListRedFlowers(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return flowerListResponse.map<FlowerStore>(ActorRepositoryStoreMapper.createFlowerStoreFromTestOperationParametersFlower).toList();
  }

  /// DELETE
  Future<void> testOperationParametersGardenRedFlowersDelete(GardenStore owner, FlowerStore target) async {
    return await locator<ActorRepository>().testOperationParametersFlowerDelete(target);
  }

  /// UPDATE
  Future<FlowerStore> testOperationParametersGardenRedFlowersUpdate(GardenStore owner, FlowerStore target) async {
    return await locator<ActorRepository>().testOperationParametersFlowerUpdate(target);
  }

  // Target relations
}
