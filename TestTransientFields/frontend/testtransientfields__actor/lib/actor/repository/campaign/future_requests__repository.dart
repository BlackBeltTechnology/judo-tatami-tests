//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestTransientFields::Actor
//
//   Relation: futureRequests
//   Relation owner: TestTransientFields::Campaign
//   Relation target: TestTransientFields::ConfirmationRequest
//   Access: false
//
//    Relation: TestTransientFields::Campaign.futureRequests (TestTransientFields::ConfirmationRequest) behaviours:  LIST  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestTransientFields::ConfirmationRequest behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class CampaignRepositoryForFutureRequests {
  /// GET Collection
  Future<List<ConfirmationRequestStore>> testTransientFieldsCampaignFutureRequestsList(CampaignStore owner,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      ConfirmationRequestStore lastItem,
      bool reverse}) async {
    var queryCustomizer = TestTransientFieldsExtensionQueryCustomizerConfirmationRequest();
    var seek = TestTransientFieldsExtensionSeekConfirmationRequest();

    var orderBy = TestTransientFieldsExtensionOrderingTypeConfirmationRequest();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;

        if (element.attributeName.uncapitalize() == 'effectiveDate') {
          var filter = repository_filters[filter_key.Date](element);
          queryCustomizer.effectiveDate.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestTransientFieldsOptionalTransferobjecttypesConfirmationRequest(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> confirmationRequestListResponse =
        await locator<JudoApiClient>().testTransientFieldsCampaignListFutureRequests(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return confirmationRequestListResponse
        .map<ConfirmationRequestStore>(ActorRepositoryStoreMapper.createConfirmationRequestStoreFromTestTransientFieldsConfirmationRequest)
        .toList();
  }

  /// DELETE
  Future<void> testTransientFieldsCampaignFutureRequestsDelete(CampaignStore owner, ConfirmationRequestStore target) async {
    return await locator<ActorRepository>().testTransientFieldsConfirmationRequestDelete(target);
  }

  /// UPDATE
  Future<ConfirmationRequestStore> testTransientFieldsCampaignFutureRequestsUpdate(CampaignStore owner, ConfirmationRequestStore target) async {
    return await locator<ActorRepository>().testTransientFieldsConfirmationRequestUpdate(target);
  }

  // Target relations

  /// GET CREATE RANGE FOR manager
  Future<List<ManagerStore>> testTransientFieldsCampaignFutureRequestsRangeOfManagerToCreate(ConfirmationRequestStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ManagerStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testTransientFieldsConfirmationRequestRangeOfManagerToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR manager
  Future<List<ManagerStore>> testTransientFieldsCampaignFutureRequestsRangeOfManagerToUpdate(ConfirmationRequestStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ManagerStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testTransientFieldsConfirmationRequestRangeOfManagerToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET manager Single
  Future<void> testTransientFieldsCampaignFutureRequestsSetManager(CampaignStore owner, ConfirmationRequestStore target, ManagerStore selected) async {
    return await locator<ActorRepository>().testTransientFieldsConfirmationRequestSetManager(target, selected);
  }

  /// UNSET manager
  Future<void> testTransientFieldsCampaignFutureRequestsUnsetManager(CampaignStore owner, ConfirmationRequestStore target) async {
    return await locator<ActorRepository>().testTransientFieldsConfirmationRequestUnsetManager(target);
  }
}
