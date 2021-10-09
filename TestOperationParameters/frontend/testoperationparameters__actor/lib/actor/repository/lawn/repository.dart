//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Class: TestOperationParameters::Lawn behaviours:  REFRESH  TEMPLATE

part of actor.repository;

class LawnRepository {
  /// TEMPLATE (Default)
  Future<LawnStore> testOperationParametersLawnDefault() async {
    final response = await locator<JudoApiClient>().testOperationParametersDefaultTransferobjecttypesLawnGetTemplateLawn();
    return ActorRepositoryStoreMapper.createLawnStoreFromTestOperationParametersLawn(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<LawnStore> testOperationParametersLawnGetByIdentifier(LawnStore target, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerLawn();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final lawnResponse = await locator<JudoApiClient>().testOperationParametersDefaultTransferobjecttypesLawnRefreshInstanceTestOperationParametersLawn(
        target.internal__signedIdentifier,
        input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createLawnStoreFromTestOperationParametersLawn(lawnResponse);
  }

  /// GET CREATE RANGE FOR extraGnome
  Future<List<GnomeStore>> testOperationParametersLawnRangeOfExtraGnomeToCreate(LawnStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, GnomeStore lastItem, bool reverse}) async {
    var lawnRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputLawnExtraGnomeFromLawnStore(target);
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerGnome();
    var seek = TestOperationParametersExtensionSeekGnome();

    var orderBy = TestOperationParametersExtensionOrderingTypeGnome();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeGnomeAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'hatColour') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.hatColour.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesGnome(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    lawnRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> gnomeListResponse = await locator<JudoApiClient>().testOperationParametersLawnGetRangeReferenceExtraGnome(input: lawnRequest);

    return gnomeListResponse.map<GnomeStore>(ActorRepositoryStoreMapper.createGnomeStoreFromTestOperationParametersGnome).toList();
  }

  /// GET UPDATE RANGE FOR extraGnome
  Future<List<GnomeStore>> testOperationParametersLawnRangeOfExtraGnomeToUpdate(LawnStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, GnomeStore lastItem, bool reverse}) async {
    var lawnRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputLawnExtraGnomeFromLawnStore(target);
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerGnome();
    var seek = TestOperationParametersExtensionSeekGnome();

    var orderBy = TestOperationParametersExtensionOrderingTypeGnome();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeGnomeAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'hatColour') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.hatColour.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesGnome(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    lawnRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> gnomeListResponse = await locator<JudoApiClient>().testOperationParametersLawnGetRangeReferenceExtraGnome(input: lawnRequest);

    return gnomeListResponse.map<GnomeStore>(ActorRepositoryStoreMapper.createGnomeStoreFromTestOperationParametersGnome).toList();
  }

  /// GET CREATE RANGE FOR neighbours
  Future<List<LawnStore>> testOperationParametersLawnRangeOfNeighboursToCreate(LawnStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, LawnStore lastItem, bool reverse}) async {
    var lawnRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputLawnNeighboursFromLawnStore(target);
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

    lawnRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> lawnListResponse = await locator<JudoApiClient>().testOperationParametersLawnGetRangeReferenceNeighbours(input: lawnRequest);

    return lawnListResponse.map<LawnStore>(ActorRepositoryStoreMapper.createLawnStoreFromTestOperationParametersLawn).toList();
  }

  /// GET UPDATE RANGE FOR neighbours
  Future<List<LawnStore>> testOperationParametersLawnRangeOfNeighboursToUpdate(LawnStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, LawnStore lastItem, bool reverse}) async {
    var lawnRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputLawnNeighboursFromLawnStore(target);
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

    lawnRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> lawnListResponse = await locator<JudoApiClient>().testOperationParametersLawnGetRangeReferenceNeighbours(input: lawnRequest);

    return lawnListResponse.map<LawnStore>(ActorRepositoryStoreMapper.createLawnStoreFromTestOperationParametersLawn).toList();
  }
}
