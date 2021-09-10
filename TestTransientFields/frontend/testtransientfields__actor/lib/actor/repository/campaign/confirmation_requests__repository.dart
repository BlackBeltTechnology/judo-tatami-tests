//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestTransientFields::Actor
//
//   Relation: confirmationRequests
//   Relation owner: TestTransientFields::Campaign
//   Relation target: TestTransientFields::ConfirmationRequest
//   Access: false
//
//    Relation: TestTransientFields::Campaign.confirmationRequests (TestTransientFields::ConfirmationRequest) behaviours:  RANGE  REFRESH
//    TransferObject: TestTransientFields::ConfirmationRequest behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class CampaignRepositoryForConfirmationRequests {
  // Target relations

  /// GET CREATE RANGE FOR manager
  Future<List<ManagerStore>> testTransientFieldsCampaignConfirmationRequestsRangeOfManagerToCreate(ConfirmationRequestStore target,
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
  Future<List<ManagerStore>> testTransientFieldsCampaignConfirmationRequestsRangeOfManagerToUpdate(ConfirmationRequestStore target,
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
  Future<void> testTransientFieldsCampaignConfirmationRequestsSetManager(CampaignStore owner, ConfirmationRequestStore target, ManagerStore selected) async {
    return await locator<ActorRepository>().testTransientFieldsConfirmationRequestSetManager(target, selected);
  }

  /// UNSET manager
  Future<void> testTransientFieldsCampaignConfirmationRequestsUnsetManager(CampaignStore owner, ConfirmationRequestStore target) async {
    return await locator<ActorRepository>().testTransientFieldsConfirmationRequestUnsetManager(target);
  }
}
