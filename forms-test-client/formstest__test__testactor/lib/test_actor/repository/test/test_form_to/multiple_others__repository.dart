//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: FormsTest::test::TestActor
//
//   Relation: multipleOthers
//   Relation owner: FormsTest::test::TestFormTO
//   Relation target: FormsTest::test::OtherTO
//   Access: false
//
//    Relation: FormsTest::test::TestFormTO.multipleOthers (FormsTest::test::OtherTO) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: FormsTest::test::OtherTO behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of testActor.repository;

class TestTestFormTORepositoryForMultipleOthers {
  /// GET Collection
  Future<List<TestOtherTOStore>> formsTestTestTestFormTOMultipleOthersList(TestTestFormTOStore owner,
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

    List<dynamic> otherTOListResponse =
        await locator<JudoApiClient>().formsTestTestTestFormTOListMultipleOthers(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return otherTOListResponse.map<TestOtherTOStore>(TestTestActorRepositoryStoreMapper.createTestOtherTOStoreFromFormsTestTestOtherTO).toList();
  }

  /// CREATE
  Future<TestOtherTOStore> formsTestTestTestFormTOMultipleOthersCreate(TestTestFormTOStore owner, TestOtherTOStore target) async {
    final otherTOForCreateAndUpdateRequest = TestTestActorRepositoryStoreMapper.createFormsTestTestOtherTOForCreateAndUpdateFromTestOtherTOStore(target);
    final otherTOResponse =
        await locator<JudoApiClient>().formsTestTestTestFormTOCreateInstanceMultipleOthers(owner.internal__signedIdentifier, otherTOForCreateAndUpdateRequest);
    return TestTestActorRepositoryStoreMapper.createTestOtherTOStoreFromFormsTestTestOtherTO(otherTOResponse);
  }

  /// VALIDATE CREATE
  Future<TestOtherTOStore> formsTestTestTestFormTOMultipleOthersValidateForCreate(TestTestFormTOStore owner, TestOtherTOStore target) async {
    final otherTOForCreateAndUpdateRequest = TestTestActorRepositoryStoreMapper.createFormsTestTestOtherTOForCreateAndUpdateFromTestOtherTOStore(target);
    final otherTOResponse = await locator<JudoApiClient>()
        .formsTestTestTestFormTOValidateCreateInstanceMultipleOthers(owner.internal__signedIdentifier, otherTOForCreateAndUpdateRequest);
    return TestTestActorRepositoryStoreMapper.createTestOtherTOStoreFromFormsTestTestOtherTO(otherTOResponse);
  }

  /// DELETE
  Future<void> formsTestTestTestFormTOMultipleOthersDelete(TestTestFormTOStore owner, TestOtherTOStore target) async {
    return await locator<TestTestActorRepository>().formsTestTestOtherTODelete(target);
  }

  /// UPDATE
  Future<TestOtherTOStore> formsTestTestTestFormTOMultipleOthersUpdate(TestTestFormTOStore owner, TestOtherTOStore target) async {
    return await locator<TestTestActorRepository>().formsTestTestOtherTOUpdate(target);
  }

  // Target relations
}
