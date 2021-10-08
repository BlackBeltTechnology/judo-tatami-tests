//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: FormsTest::test::TestActor
//
//   Class: FormsTest::test::TestFormTO behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of testActor.repository;

class TestTestFormTORepository {
  /// TEMPLATE (Default)
  Future<TestTestFormTOStore> formsTestTestTestFormTODefault() async {
    final response = await locator<JudoApiClient>().formsTestTestTestFormTOGetTemplateTestFormTO();
    return TestTestActorRepositoryStoreMapper.createTestTestFormTOStoreFromFormsTestTestTestFormTO(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<TestTestFormTOStore> formsTestTestTestFormTOGetByIdentifier(TestTestFormTOStore target, {String mask}) async {
    var queryCustomizer = FormsTestExtensionTestQueryCustomizerTestFormTO();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final testFormTOResponse = await locator<JudoApiClient>()
        .formsTestTestTestFormTORefreshInstanceFormsTestTestTestFormTO(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return TestTestActorRepositoryStoreMapper.createTestTestFormTOStoreFromFormsTestTestTestFormTO(testFormTOResponse);
  }

  /// VALIDATE UPDATE
  Future<TestTestFormTOStore> formsTestTestTestFormTOValidateForUpdate(TestTestFormTOStore target) async {
    final testFormTORequest = TestTestActorRepositoryStoreMapper.createFormsTestTestTestFormTOForCreateAndUpdateFromTestTestFormTOStore(target);
    final testFormTOResponse = await locator<JudoApiClient>()
        .formsTestTestTestFormTOValidateUpdateInstanceFormsTestTestTestFormTO(target.internal__signedIdentifier, testFormTORequest);
    return TestTestActorRepositoryStoreMapper.createTestTestFormTOStoreFromFormsTestTestTestFormTO(testFormTOResponse);
  }

  /// DELETE
  Future<void> formsTestTestTestFormTODelete(TestTestFormTOStore target) async {
    return await locator<JudoApiClient>().formsTestTestTestFormTODeleteInstanceFormsTestTestTestFormTO(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<TestTestFormTOStore> formsTestTestTestFormTOUpdate(TestTestFormTOStore target) async {
    final testFormTORequest = TestTestActorRepositoryStoreMapper.createFormsTestTestTestFormTOForCreateAndUpdateFromTestTestFormTOStore(target);
    final testFormTOResponse =
        await locator<JudoApiClient>().formsTestTestTestFormTOUpdateInstanceFormsTestTestTestFormTO(target.internal__signedIdentifier, testFormTORequest);
    return TestTestActorRepositoryStoreMapper.createTestTestFormTOStoreFromFormsTestTestTestFormTO(testFormTOResponse);
  }

  /// GET CREATE RANGE FOR multipleOtherAssocTO
  Future<List<TestOtherAssocTOStore>> formsTestTestTestFormTORangeOfMultipleOtherAssocTOToCreate(TestTestFormTOStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      TestOtherAssocTOStore lastItem,
      bool reverse}) async {
    var testFormTORequest =
        TestTestActorRepositoryStoreMapper.createFormsTestExtensionTestGetRangeInputTestFormTOMultipleOtherAssocTOFromTestTestFormTOStore(target);
    var queryCustomizer = FormsTestExtensionTestQueryCustomizerOtherAssocTO();
    var seek = FormsTestExtensionTestSeekOtherAssocTO();

    var orderBy = FormsTestExtensionTestOrderingTypeOtherAssocTO();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'attributeeeeee') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.attributeeeeee.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'integeeeeer') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.integeeeeer.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = TestTestActorRepositoryStoreMapper.createFormsTestOptionalTransferobjecttypesTestOtherAssocTO(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    testFormTORequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> otherAssocTOListResponse =
        await locator<JudoApiClient>().formsTestTestTestFormTOGetRangeReferenceMultipleOtherAssocTO(input: testFormTORequest);

    return otherAssocTOListResponse
        .map<TestOtherAssocTOStore>(TestTestActorRepositoryStoreMapper.createTestOtherAssocTOStoreFromFormsTestTestOtherAssocTO)
        .toList();
  }

  /// GET UPDATE RANGE FOR multipleOtherAssocTO
  Future<List<TestOtherAssocTOStore>> formsTestTestTestFormTORangeOfMultipleOtherAssocTOToUpdate(TestTestFormTOStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      TestOtherAssocTOStore lastItem,
      bool reverse}) async {
    var testFormTORequest =
        TestTestActorRepositoryStoreMapper.createFormsTestExtensionTestGetRangeInputTestFormTOMultipleOtherAssocTOFromTestTestFormTOStore(target);
    var queryCustomizer = FormsTestExtensionTestQueryCustomizerOtherAssocTO();
    var seek = FormsTestExtensionTestSeekOtherAssocTO();

    var orderBy = FormsTestExtensionTestOrderingTypeOtherAssocTO();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'attributeeeeee') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.attributeeeeee.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'integeeeeer') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.integeeeeer.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = TestTestActorRepositoryStoreMapper.createFormsTestOptionalTransferobjecttypesTestOtherAssocTO(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    testFormTORequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> otherAssocTOListResponse =
        await locator<JudoApiClient>().formsTestTestTestFormTOGetRangeReferenceMultipleOtherAssocTO(input: testFormTORequest);

    return otherAssocTOListResponse
        .map<TestOtherAssocTOStore>(TestTestActorRepositoryStoreMapper.createTestOtherAssocTOStoreFromFormsTestTestOtherAssocTO)
        .toList();
  }

  /// SET multipleOtherAssocTO (Collection)
  Future<void> formsTestTestTestFormTOSetMultipleOtherAssocTO(TestTestFormTOStore target, List<TestOtherAssocTOStore> selected) async {
    List<dynamic> itemsToSet = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().formsTestTestTestFormTOSetReferenceMultipleOtherAssocTO(target.internal__signedIdentifier, itemsToSet);
  }

  /// ADD multipleOtherAssocTO
  Future<void> formsTestTestTestFormTOAddMultipleOtherAssocTO(TestTestFormTOStore target, List<TestOtherAssocTOStore> selected) async {
    List<dynamic> itemsToAdd = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().formsTestTestTestFormTOAddReferenceMultipleOtherAssocTO(target.internal__signedIdentifier, itemsToAdd);
  }

  /// REMOVE multipleOtherAssocTO
  Future<void> formsTestTestTestFormTORemoveMultipleOtherAssocTO(TestTestFormTOStore target, List<TestOtherAssocTOStore> selected) async {
    List<dynamic> itemsToRemove = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().formsTestTestTestFormTORemoveReferenceMultipleOtherAssocTO(target.internal__signedIdentifier, itemsToRemove);
  }

  /// GET CREATE RANGE FOR oneOtherAssocTO
  Future<List<TestOtherAssocTOStore>> formsTestTestTestFormTORangeOfOneOtherAssocTOToCreate(TestTestFormTOStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      TestOtherAssocTOStore lastItem,
      bool reverse}) async {
    var testFormTORequest =
        TestTestActorRepositoryStoreMapper.createFormsTestExtensionTestGetRangeInputTestFormTOOneOtherAssocTOFromTestTestFormTOStore(target);
    var queryCustomizer = FormsTestExtensionTestQueryCustomizerOtherAssocTO();
    var seek = FormsTestExtensionTestSeekOtherAssocTO();

    var orderBy = FormsTestExtensionTestOrderingTypeOtherAssocTO();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'attributeeeeee') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.attributeeeeee.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'integeeeeer') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.integeeeeer.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = TestTestActorRepositoryStoreMapper.createFormsTestOptionalTransferobjecttypesTestOtherAssocTO(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    testFormTORequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> otherAssocTOListResponse = await locator<JudoApiClient>().formsTestTestTestFormTOGetRangeReferenceOneOtherAssocTO(input: testFormTORequest);

    return otherAssocTOListResponse
        .map<TestOtherAssocTOStore>(TestTestActorRepositoryStoreMapper.createTestOtherAssocTOStoreFromFormsTestTestOtherAssocTO)
        .toList();
  }

  /// GET UPDATE RANGE FOR oneOtherAssocTO
  Future<List<TestOtherAssocTOStore>> formsTestTestTestFormTORangeOfOneOtherAssocTOToUpdate(TestTestFormTOStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      TestOtherAssocTOStore lastItem,
      bool reverse}) async {
    var testFormTORequest =
        TestTestActorRepositoryStoreMapper.createFormsTestExtensionTestGetRangeInputTestFormTOOneOtherAssocTOFromTestTestFormTOStore(target);
    var queryCustomizer = FormsTestExtensionTestQueryCustomizerOtherAssocTO();
    var seek = FormsTestExtensionTestSeekOtherAssocTO();

    var orderBy = FormsTestExtensionTestOrderingTypeOtherAssocTO();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = FormsTestExtensionTestOrderingTypeOtherAssocTOAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'attributeeeeee') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.attributeeeeee.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'integeeeeer') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.integeeeeer.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = TestTestActorRepositoryStoreMapper.createFormsTestOptionalTransferobjecttypesTestOtherAssocTO(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    testFormTORequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> otherAssocTOListResponse = await locator<JudoApiClient>().formsTestTestTestFormTOGetRangeReferenceOneOtherAssocTO(input: testFormTORequest);

    return otherAssocTOListResponse
        .map<TestOtherAssocTOStore>(TestTestActorRepositoryStoreMapper.createTestOtherAssocTOStoreFromFormsTestTestOtherAssocTO)
        .toList();
  }

  /// SET oneOtherAssocTO (Single)
  Future<void> formsTestTestTestFormTOSetOneOtherAssocTO(TestTestFormTOStore target, TestOtherAssocTOStore selected) async {
    return await locator<JudoApiClient>().formsTestTestTestFormTOSetReferenceOneOtherAssocTO(
        target.internal__signedIdentifier, SingleReference().copyWith(internal__signedIdentifier: selected.internal__signedIdentifier));
  }

  /// UNSET oneOtherAssocTO
  Future<void> formsTestTestTestFormTOUnsetOneOtherAssocTO(TestTestFormTOStore target) async {
    return await locator<JudoApiClient>().formsTestTestTestFormTOUnsetReferenceOneOtherAssocTO(target.internal__signedIdentifier);
  }

  /// OPERATION action
  Future<void> formsTestTestTestFormTOAction(TestActionInputStore targetStore, TestTestFormTOStore ownerStore) async {
    final formsTestTestActionInputInput = TestTestActorRepositoryStoreMapper.createFormsTestTestActionInputFromTestActionInputStore(targetStore);
    return await locator<JudoApiClient>().formsTestTestTestFormTOAction(ownerStore.internal__signedIdentifier, formsTestTestActionInputInput);
  }
}
