//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestTransientFields::Actor
//
//   Relation: messages
//   Relation owner: TestTransientFields::Campaign
//   Relation target: TestTransientFields::Message
//   Access: false
//
//    Relation: TestTransientFields::Campaign.messages (TestTransientFields::Message) behaviours:
//    TransferObject: TestTransientFields::Message behaviours:  TEMPLATE

part of actor.repository;

class CampaignRepositoryForMessages {
  // Target relations

  /// GET CREATE RANGE FOR assistants
  Future<List<ManagerStore>> testTransientFieldsCampaignMessagesRangeOfAssistantsToCreate(MessageStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ManagerStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testTransientFieldsMessageRangeOfAssistantsToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR assistants
  Future<List<ManagerStore>> testTransientFieldsCampaignMessagesRangeOfAssistantsToUpdate(MessageStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ManagerStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testTransientFieldsMessageRangeOfAssistantsToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET CREATE RANGE FOR manager
  Future<List<ManagerStore>> testTransientFieldsCampaignMessagesRangeOfManagerToCreate(MessageStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ManagerStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testTransientFieldsMessageRangeOfManagerToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR manager
  Future<List<ManagerStore>> testTransientFieldsCampaignMessagesRangeOfManagerToUpdate(MessageStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ManagerStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testTransientFieldsMessageRangeOfManagerToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }
}
