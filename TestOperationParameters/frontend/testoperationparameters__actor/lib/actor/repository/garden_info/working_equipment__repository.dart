//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Relation: workingEquipment
//   Relation owner: TestOperationParameters::GardenInfo
//   Relation target: TestOperationParameters::Equipment
//   Access: false
//
//    Relation: TestOperationParameters::GardenInfo.workingEquipment (TestOperationParameters::Equipment) behaviours:  LIST  SET  ADD  REMOVE  RANGE  REFRESH
//    TransferObject: TestOperationParameters::Equipment behaviours:  REFRESH

part of actor.repository;

class GardenInfoRepositoryForWorkingEquipment {
  /// GET Collection
  Future<List<EquipmentStore>> testOperationParametersGardenInfoWorkingEquipmentList(GardenInfoStore owner,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, EquipmentStore lastItem, bool reverse}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerEquipment();
    var seek = TestOperationParametersExtensionSeekEquipment();

    var orderBy = TestOperationParametersExtensionOrderingTypeEquipment();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;

        if (element.attributeName.uncapitalize() == 'damaged') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.damaged.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'idNumber') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.idNumber.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'name') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.name.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesEquipment(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> equipmentListResponse =
        await locator<JudoApiClient>().testOperationParametersGardenInfoListWorkingEquipment(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return equipmentListResponse.map<EquipmentStore>(ActorRepositoryStoreMapper.createEquipmentStoreFromTestOperationParametersEquipment).toList();
  }

  // Target relations
}
