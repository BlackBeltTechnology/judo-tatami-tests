//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestTransientFields::Actor
//
//   Relation: managers
//   Relation owner: TestTransientFields::Actor
//   Relation target: TestTransientFields::Manager
//   Access: true
//
//    Relation: TestTransientFields::Actor.managers (TestTransientFields::Manager) behaviours:  LIST  REFRESH  DELETE
//    TransferObject: TestTransientFields::Manager behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForManagers {
  /// GET Collection (Access)
  Future<List<ManagerStore>> testTransientFieldsActorManagersList(
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ManagerStore lastItem, bool reverse}) async {
    var queryCustomizer = TestTransientFieldsExtensionQueryCustomizerManager();
    var seek = TestTransientFieldsExtensionSeekManager();

    var orderBy = TestTransientFieldsExtensionOrderingTypeManager();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'email') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.email.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'name') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.name.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestTransientFieldsOptionalTransferobjecttypesManager(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> managerListResponse = await locator<JudoApiClient>().testTransientFieldsActorListManagers(null, input: queryCustomizer.toJson());
    return managerListResponse.map<ManagerStore>(ActorRepositoryStoreMapper.createManagerStoreFromTestTransientFieldsManager).toList();
  }

  /// DELETE (Access)
  Future<void> testTransientFieldsActorManagersDelete(ManagerStore target) async {
    return await locator<ActorRepository>().testTransientFieldsManagerDelete(target);
  }

  // Target relations
}
