//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Relation: lawn
//   Relation owner: TestOperationParameters::Garden
//   Relation target: TestOperationParameters::Lawn
//   Access: false
//
//    Relation: TestOperationParameters::Garden.lawn (TestOperationParameters::Lawn) behaviours:  LIST  REFRESH
//    TransferObject: TestOperationParameters::Lawn behaviours:  REFRESH  TEMPLATE

part of actor.repository;

class GardenRepositoryForLawn {
  /// GET SINGLE
  Future<LawnStore> testOperationParametersGardenLawnGet(GardenStore owner, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerLawn();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final lawnResponse =
        await locator<JudoApiClient>().testOperationParametersGardenListLawn(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createLawnStoreFromTestOperationParametersLawn(lawnResponse);
  }

  // Target relations
  /// GET CREATE RANGE FOR extraGnome
  Future<List<GnomeStore>> testOperationParametersGardenLawnRangeOfExtraGnomeToCreate(LawnStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, GnomeStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOperationParametersLawnRangeOfExtraGnomeToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR extraGnome
  Future<List<GnomeStore>> testOperationParametersGardenLawnRangeOfExtraGnomeToUpdate(LawnStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, GnomeStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOperationParametersLawnRangeOfExtraGnomeToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET CREATE RANGE FOR neighbours
  Future<List<LawnStore>> testOperationParametersGardenLawnRangeOfNeighboursToCreate(LawnStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, LawnStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOperationParametersLawnRangeOfNeighboursToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR neighbours
  Future<List<LawnStore>> testOperationParametersGardenLawnRangeOfNeighboursToUpdate(LawnStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, LawnStore lastItem, bool reverse}) async {
    return await locator<ActorRepository>().testOperationParametersLawnRangeOfNeighboursToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }
}
