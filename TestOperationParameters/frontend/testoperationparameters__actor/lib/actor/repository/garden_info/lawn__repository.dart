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
//   Relation owner: TestOperationParameters::GardenInfo
//   Relation target: TestOperationParameters::Lawn
//   Access: false
//
//    Relation: TestOperationParameters::GardenInfo.lawn (TestOperationParameters::Lawn) behaviours:  LIST  SET  UNSET  RANGE  REFRESH
//    TransferObject: TestOperationParameters::Lawn behaviours:  REFRESH  TEMPLATE

part of actor.repository;

class GardenInfoRepositoryForLawn {
  /// GET SINGLE
  Future<LawnStore> testOperationParametersGardenInfoLawnGet(GardenInfoStore owner, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerLawn();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final lawnResponse =
        await locator<JudoApiClient>().testOperationParametersGardenInfoListLawn(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createLawnStoreFromTestOperationParametersLawn(lawnResponse);
  }

  // Target relations
  /// GET CREATE RANGE FOR extraGnome
  Future<List<GnomeStore>> testOperationParametersGardenInfoLawnRangeOfExtraGnomeToCreate(LawnStore target,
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
  Future<List<GnomeStore>> testOperationParametersGardenInfoLawnRangeOfExtraGnomeToUpdate(LawnStore target,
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
  Future<List<LawnStore>> testOperationParametersGardenInfoLawnRangeOfNeighboursToCreate(LawnStore target,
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
  Future<List<LawnStore>> testOperationParametersGardenInfoLawnRangeOfNeighboursToUpdate(LawnStore target,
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
