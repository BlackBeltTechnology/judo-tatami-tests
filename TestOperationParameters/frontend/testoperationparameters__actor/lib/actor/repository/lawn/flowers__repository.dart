//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Relation: flowers
//   Relation owner: TestOperationParameters::Lawn
//   Relation target: TestOperationParameters::Flower
//   Access: false
//
//    Relation: TestOperationParameters::Lawn.flowers (TestOperationParameters::Flower) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOperationParameters::Flower behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class LawnRepositoryForFlowers {
  /// GET Collection
  Future<List<FlowerStore>> testOperationParametersLawnFlowersList(LawnStore owner,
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
        await locator<JudoApiClient>().testOperationParametersLawnListFlowers(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return flowerListResponse.map<FlowerStore>(ActorRepositoryStoreMapper.createFlowerStoreFromTestOperationParametersFlower).toList();
  }

  /// CREATE
  Future<FlowerStore> testOperationParametersLawnFlowersCreate(LawnStore owner, FlowerStore target) async {
    final flowerForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestOperationParametersFlowerForCreateAndUpdateFromFlowerStore(target);
    final flowerResponse =
        await locator<JudoApiClient>().testOperationParametersLawnCreateInstanceFlowers(owner.internal__signedIdentifier, flowerForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createFlowerStoreFromTestOperationParametersFlower(flowerResponse);
  }

  /// VALIDATE CREATE
  Future<FlowerStore> testOperationParametersLawnFlowersValidateForCreate(LawnStore owner, FlowerStore target) async {
    final flowerForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestOperationParametersFlowerForCreateAndUpdateFromFlowerStore(target);
    final flowerResponse = await locator<JudoApiClient>()
        .testOperationParametersLawnValidateCreateInstanceFlowers(owner.internal__signedIdentifier, flowerForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createFlowerStoreFromTestOperationParametersFlower(flowerResponse);
  }

  /// DELETE
  Future<void> testOperationParametersLawnFlowersDelete(LawnStore owner, FlowerStore target) async {
    return await locator<ActorRepository>().testOperationParametersFlowerDelete(target);
  }

  /// UPDATE
  Future<FlowerStore> testOperationParametersLawnFlowersUpdate(LawnStore owner, FlowerStore target) async {
    return await locator<ActorRepository>().testOperationParametersFlowerUpdate(target);
  }

  // Target relations
}
