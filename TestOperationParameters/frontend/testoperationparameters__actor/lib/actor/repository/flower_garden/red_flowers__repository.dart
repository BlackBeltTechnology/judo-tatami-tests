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
//   Relation owner: TestOperationParameters::FlowerGarden
//   Relation target: TestOperationParameters::FlowerInfo
//   Access: false
//
//    Relation: TestOperationParameters::FlowerGarden.redFlowers (TestOperationParameters::FlowerInfo) behaviours:  LIST  REFRESH
//    TransferObject: TestOperationParameters::FlowerInfo behaviours:  REFRESH

part of actor.repository;

class FlowerGardenRepositoryForRedFlowers {
  /// GET Collection
  Future<List<FlowerInfoStore>> testOperationParametersFlowerGardenRedFlowersList(FlowerGardenStore owner,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, FlowerInfoStore lastItem, bool reverse}) async {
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

    List<dynamic> flowerInfoListResponse =
        await locator<JudoApiClient>().testOperationParametersFlowerGardenListRedFlowers(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return flowerInfoListResponse.map<FlowerInfoStore>(ActorRepositoryStoreMapper.createFlowerInfoStoreFromTestOperationParametersFlowerInfo).toList();
  }

  // Target relations
}
