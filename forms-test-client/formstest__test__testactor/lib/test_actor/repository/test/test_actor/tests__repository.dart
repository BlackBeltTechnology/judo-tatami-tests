//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: FormsTest::test::TestActor
//
//   Relation: tests
//   Relation owner: FormsTest::test::TestActor
//   Relation target: FormsTest::test::TestFormTO
//   Access: true
//
//    Relation: FormsTest::test::TestActor.tests (FormsTest::test::TestFormTO) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: FormsTest::test::TestFormTO behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of testActor.repository;

class TestTestActorRepositoryForTests {
  /// GET Collection (Access)
  Future<List<TestTestFormTOStore>> formsTestTestTestActorTestsList(
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      TestTestFormTOStore lastItem,
      bool reverse}) async {
    var queryCustomizer = FormsTestExtensionTestQueryCustomizerTestFormTO();
    var seek = FormsTestExtensionTestSeekTestFormTO();

    var orderBy = FormsTestExtensionTestOrderingTypeTestFormTO();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = FormsTestExtensionTestOrderingTypeTestFormTOAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'booleanAttribute') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.booleanAttribute.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'dateAttribute') {
          var filter = repository_filters[filter_key.Date](element);
          queryCustomizer.dateAttribute.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'integerAttribute') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.integerAttribute.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'integerEnabler') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.integerEnabler.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'stringAttribute') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.stringAttribute.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'textAttribute') {
          var filter = repository_filters[filter_key.Text](element);
          queryCustomizer.textAttribute.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'timeStampEnabler') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.timeStampEnabler.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'timestampAttribute') {
          var filter = repository_filters[filter_key.Timestamp](element);
          queryCustomizer.timestampAttribute.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = TestTestActorRepositoryStoreMapper.createFormsTestOptionalTransferobjecttypesTestTestFormTO(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> testFormTOListResponse = await locator<JudoApiClient>().formsTestTestTestActorListTests(null, input: queryCustomizer.toJson());
    return testFormTOListResponse.map<TestTestFormTOStore>(TestTestActorRepositoryStoreMapper.createTestTestFormTOStoreFromFormsTestTestTestFormTO).toList();
  }

  /// CREATE (Access)
  Future<TestTestFormTOStore> formsTestTestTestActorTestsCreate(TestTestFormTOStore target) async {
    final testFormTOForCreateAndUpdateRequest =
        TestTestActorRepositoryStoreMapper.createFormsTestTestTestFormTOForCreateAndUpdateFromTestTestFormTOStore(target);
    final testFormTOResponse = await locator<JudoApiClient>().formsTestTestTestActorCreateInstanceTests(null, testFormTOForCreateAndUpdateRequest);
    return TestTestActorRepositoryStoreMapper.createTestTestFormTOStoreFromFormsTestTestTestFormTO(testFormTOResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<TestTestFormTOStore> formsTestTestTestActorTestsValidateForCreate(TestTestFormTOStore target) async {
    final testFormTOForCreateAndUpdateRequest =
        TestTestActorRepositoryStoreMapper.createFormsTestTestTestFormTOForCreateAndUpdateFromTestTestFormTOStore(target);
    final testFormTOResponse = await locator<JudoApiClient>().formsTestTestTestActorValidateCreateInstanceTests(null, testFormTOForCreateAndUpdateRequest);
    return TestTestActorRepositoryStoreMapper.createTestTestFormTOStoreFromFormsTestTestTestFormTO(testFormTOResponse);
  }

  /// DELETE (Access)
  Future<void> formsTestTestTestActorTestsDelete(TestTestFormTOStore target) async {
    return await locator<TestTestActorRepository>().formsTestTestTestFormTODelete(target);
  }

  /// UPDATE  (Access)
  Future<TestTestFormTOStore> formsTestTestTestActorTestsUpdate(TestTestFormTOStore target) async {
    return await locator<TestTestActorRepository>().formsTestTestTestFormTOUpdate(target);
  }

  // Target relations
  /// GET CREATE RANGE FOR multipleOtherAssocTO
  Future<List<TestOtherAssocTOStore>> formsTestTestTestActorTestsRangeOfMultipleOtherAssocTOToCreate(TestTestFormTOStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      TestOtherAssocTOStore lastItem,
      bool reverse}) async {
    return await locator<TestTestActorRepository>().formsTestTestTestFormTORangeOfMultipleOtherAssocTOToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR multipleOtherAssocTO
  Future<List<TestOtherAssocTOStore>> formsTestTestTestActorTestsRangeOfMultipleOtherAssocTOToUpdate(TestTestFormTOStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      TestOtherAssocTOStore lastItem,
      bool reverse}) async {
    return await locator<TestTestActorRepository>().formsTestTestTestFormTORangeOfMultipleOtherAssocTOToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET multipleOtherAssocTO (Access) Collection
  Future<void> formsTestTestTestActorTestsSetMultipleOtherAssocTO(TestTestFormTOStore target, List<TestOtherAssocTOStore> selected) async {
    return await locator<TestTestActorRepository>().formsTestTestTestFormTOSetMultipleOtherAssocTO(target, selected);
  }

  /// ADD multipleOtherAssocTO (Access)
  Future<void> formsTestTestTestActorTestsAddMultipleOtherAssocTO(TestTestFormTOStore target, List<TestOtherAssocTOStore> selected) async {
    return await locator<TestTestActorRepository>().formsTestTestTestFormTOAddMultipleOtherAssocTO(target, selected);
  }

  /// REMOVE multipleOtherAssocTO (Access)
  Future<void> formsTestTestTestActorTestsRemoveMultipleOtherAssocTO(TestTestFormTOStore target, List<TestOtherAssocTOStore> selected) async {
    return await locator<TestTestActorRepository>().formsTestTestTestFormTORemoveMultipleOtherAssocTO(target, selected);
  }

  /// GET CREATE RANGE FOR oneOtherAssocTO
  Future<List<TestOtherAssocTOStore>> formsTestTestTestActorTestsRangeOfOneOtherAssocTOToCreate(TestTestFormTOStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      TestOtherAssocTOStore lastItem,
      bool reverse}) async {
    return await locator<TestTestActorRepository>().formsTestTestTestFormTORangeOfOneOtherAssocTOToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR oneOtherAssocTO
  Future<List<TestOtherAssocTOStore>> formsTestTestTestActorTestsRangeOfOneOtherAssocTOToUpdate(TestTestFormTOStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      TestOtherAssocTOStore lastItem,
      bool reverse}) async {
    return await locator<TestTestActorRepository>().formsTestTestTestFormTORangeOfOneOtherAssocTOToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// SET oneOtherAssocTO (Access) Single
  Future<void> formsTestTestTestActorTestsSetOneOtherAssocTO(TestTestFormTOStore target, TestOtherAssocTOStore selected) async {
    return await locator<TestTestActorRepository>().formsTestTestTestFormTOSetOneOtherAssocTO(target, selected);
  }

  /// UNSET oneOtherAssocTO (Access)
  Future<void> formsTestTestTestActorTestsUnsetOneOtherAssocTO(TestTestFormTOStore target) async {
    return await locator<TestTestActorRepository>().formsTestTestTestFormTOUnsetOneOtherAssocTO(target);
  }
}
