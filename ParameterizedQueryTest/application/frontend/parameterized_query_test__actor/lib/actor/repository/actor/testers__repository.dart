//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: ParameterizedQueryTest::Actor
//
//   Relation: testers
//   Relation owner: ParameterizedQueryTest::Actor
//   Relation target: ParameterizedQueryTest::Tester
//   Access: true
//
//    Relation: ParameterizedQueryTest::Actor.testers (ParameterizedQueryTest::Tester) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: ParameterizedQueryTest::Tester behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForTesters {
  /// GET Collection (Access)
  Future<List<TesterStore>> parameterizedQueryTestActorTestersList(
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, TesterStore lastItem, bool reverse}) async {
    var queryCustomizer = ParameterizedQueryTestExtensionQueryCustomizerTester();
    var seek = ParameterizedQueryTestExtensionSeekTester();

    var orderBy = ParameterizedQueryTestExtensionOrderingTypeTester();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = ParameterizedQueryTestExtensionOrderingTypeTesterAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'attribute') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.attribute.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createParameterizedQueryTestOptionalTransferobjecttypesTester(lastItem, keepAllFields: true);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> testerListResponse = await locator<JudoApiClient>().parameterizedQueryTestActorListTesters(null, input: queryCustomizer.toJson());
    return testerListResponse.map<TesterStore>(ActorRepositoryStoreMapper.createTesterStoreFromParameterizedQueryTestTester).toList();
  }

  /// CREATE (Access)
  Future<TesterStore> parameterizedQueryTestActorTestersCreate(TesterStore target) async {
    final testerForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createParameterizedQueryTestTesterForCreateAndUpdateFromTesterStore(target);
    final testerResponse = await locator<JudoApiClient>().parameterizedQueryTestActorCreateInstanceTesters(null, testerForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createTesterStoreFromParameterizedQueryTestTester(testerResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<TesterStore> parameterizedQueryTestActorTestersValidateForCreate(TesterStore target) async {
    final testerForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createParameterizedQueryTestTesterForCreateAndUpdateFromTesterStore(target);
    final testerResponse = await locator<JudoApiClient>().parameterizedQueryTestActorValidateCreateInstanceTesters(null, testerForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createTesterStoreFromParameterizedQueryTestTester(testerResponse);
  }

  /// DELETE (Access)
  Future<void> parameterizedQueryTestActorTestersDelete(TesterStore target) async {
    return await locator<ActorRepository>().parameterizedQueryTestTesterDelete(target);
  }

  /// UPDATE  (Access)
  Future<TesterStore> parameterizedQueryTestActorTestersUpdate(TesterStore target) async {
    return await locator<ActorRepository>().parameterizedQueryTestTesterUpdate(target);
  }

  // Target relations

}
