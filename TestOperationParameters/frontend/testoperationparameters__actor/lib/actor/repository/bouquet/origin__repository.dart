//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Relation: origin
//   Relation owner: TestOperationParameters::Bouquet
//   Relation target: TestOperationParameters::Garden
//   Access: false
//
//    Relation: TestOperationParameters::Bouquet.origin (TestOperationParameters::Garden) behaviours:  LIST  REFRESH
//    TransferObject: TestOperationParameters::Garden behaviours:  REFRESH

part of actor.repository;

class BouquetRepositoryForOrigin {
  /// GET Collection
  Future<List<GardenStore>> testOperationParametersBouquetOriginList(BouquetStore owner,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, GardenStore lastItem, bool reverse}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerGarden();
    var seek = TestOperationParametersExtensionSeekGarden();

    var orderBy = TestOperationParametersExtensionOrderingTypeGarden();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeGardenAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;

        if (element.attributeName.uncapitalize() == 'address') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.address.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'id') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.id.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'lastMowingDate') {
          var filter = repository_filters[filter_key.Date](element);
          queryCustomizer.lastMowingDate.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'pretty') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.pretty.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'type') {
          var filter = repository_filters[filter_key.GardenType](element);
          queryCustomizer.type.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesGarden(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> gardenListResponse =
        await locator<JudoApiClient>().testOperationParametersBouquetListOrigin(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return gardenListResponse.map<GardenStore>(ActorRepositoryStoreMapper.createGardenStoreFromTestOperationParametersGarden).toList();
  }

  // Target relations

}
