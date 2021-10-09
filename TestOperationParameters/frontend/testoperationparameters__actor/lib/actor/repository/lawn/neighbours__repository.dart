//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Relation: neighbours
//   Relation owner: TestOperationParameters::Lawn
//   Relation target: TestOperationParameters::Lawn
//   Access: false
//
//    Relation: TestOperationParameters::Lawn.neighbours (TestOperationParameters::Lawn) behaviours:  LIST  RANGE  REFRESH
//    TransferObject: TestOperationParameters::Lawn behaviours:  REFRESH  TEMPLATE

part of actor.repository;

class LawnRepositoryForNeighbours {
  /// GET Collection
  Future<List<LawnStore>> testOperationParametersLawnNeighboursList(LawnStore owner,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, LawnStore lastItem, bool reverse}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerLawn();
    var seek = TestOperationParametersExtensionSeekLawn();

    var orderBy = TestOperationParametersExtensionOrderingTypeLawn();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeLawnAttributeEnum.values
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
        if (element.attributeName.uncapitalize() == 'purpose') {
          var filter = repository_filters[filter_key.Purpose](element);
          queryCustomizer.purpose.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesLawn(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> lawnListResponse =
        await locator<JudoApiClient>().testOperationParametersLawnListNeighbours(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return lawnListResponse.map<LawnStore>(ActorRepositoryStoreMapper.createLawnStoreFromTestOperationParametersLawn).toList();
  }

  // Target relations
  /// GET CREATE RANGE FOR extraGnome
  Future<List<GnomeStore>> testOperationParametersLawnNeighboursRangeOfExtraGnomeToCreate(LawnStore target,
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
  Future<List<GnomeStore>> testOperationParametersLawnNeighboursRangeOfExtraGnomeToUpdate(LawnStore target,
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
  Future<List<LawnStore>> testOperationParametersLawnNeighboursRangeOfNeighboursToCreate(LawnStore target,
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
  Future<List<LawnStore>> testOperationParametersLawnNeighboursRangeOfNeighboursToUpdate(LawnStore target,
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
