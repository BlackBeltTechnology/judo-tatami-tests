//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: FormsTest::test::TestActor
//
//   Relation: otherTOs
//   Relation owner: FormsTest::test::TestActor
//   Relation target: FormsTest::test::OtherTO
//   Access: true
//
//    Relation: FormsTest::test::TestActor.otherTOs (FormsTest::test::OtherTO) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: FormsTest::test::OtherTO behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of testActor.repository;

class TestTestActorRepositoryForOtherTOs {
  /// GET Collection (Access)
  Future<List<TestOtherTOStore>> formsTestTestTestActorOtherTOsList(
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, TestOtherTOStore lastItem, bool reverse}) async {
    var queryCustomizer = FormsTestExtensionTestQueryCustomizerOtherTO();
    var seek = FormsTestExtensionTestSeekOtherTO();

    var orderBy = FormsTestExtensionTestOrderingTypeOtherTO();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = FormsTestExtensionTestOrderingTypeOtherTOAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'attr1') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.attr1.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'attr2') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.attr2.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = TestTestActorRepositoryStoreMapper.createFormsTestOptionalTransferobjecttypesTestOtherTO(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> otherTOListResponse = await locator<JudoApiClient>().formsTestTestTestActorListOtherTOs(null, input: queryCustomizer.toJson());
    return otherTOListResponse.map<TestOtherTOStore>(TestTestActorRepositoryStoreMapper.createTestOtherTOStoreFromFormsTestTestOtherTO).toList();
  }

  /// CREATE (Access)
  Future<TestOtherTOStore> formsTestTestTestActorOtherTOsCreate(TestOtherTOStore target) async {
    final otherTOForCreateAndUpdateRequest = TestTestActorRepositoryStoreMapper.createFormsTestTestOtherTOForCreateAndUpdateFromTestOtherTOStore(target);
    final otherTOResponse = await locator<JudoApiClient>().formsTestTestTestActorCreateInstanceOtherTOs(null, otherTOForCreateAndUpdateRequest);
    return TestTestActorRepositoryStoreMapper.createTestOtherTOStoreFromFormsTestTestOtherTO(otherTOResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<TestOtherTOStore> formsTestTestTestActorOtherTOsValidateForCreate(TestOtherTOStore target) async {
    final otherTOForCreateAndUpdateRequest = TestTestActorRepositoryStoreMapper.createFormsTestTestOtherTOForCreateAndUpdateFromTestOtherTOStore(target);
    final otherTOResponse = await locator<JudoApiClient>().formsTestTestTestActorValidateCreateInstanceOtherTOs(null, otherTOForCreateAndUpdateRequest);
    return TestTestActorRepositoryStoreMapper.createTestOtherTOStoreFromFormsTestTestOtherTO(otherTOResponse);
  }

  /// DELETE (Access)
  Future<void> formsTestTestTestActorOtherTOsDelete(TestOtherTOStore target) async {
    return await locator<TestTestActorRepository>().formsTestTestOtherTODelete(target);
  }

  /// UPDATE  (Access)
  Future<TestOtherTOStore> formsTestTestTestActorOtherTOsUpdate(TestOtherTOStore target) async {
    return await locator<TestTestActorRepository>().formsTestTestOtherTOUpdate(target);
  }

  // Target relations
}
