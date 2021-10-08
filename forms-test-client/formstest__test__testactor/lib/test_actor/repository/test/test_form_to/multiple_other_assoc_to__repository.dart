//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: FormsTest::test::TestActor
//
//   Relation: multipleOtherAssocTO
//   Relation owner: FormsTest::test::TestFormTO
//   Relation target: FormsTest::test::OtherAssocTO
//   Access: false
//
//    Relation: FormsTest::test::TestFormTO.multipleOtherAssocTO (FormsTest::test::OtherAssocTO) behaviours:  LIST  CREATE  SET  ADD  REMOVE  RANGE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: FormsTest::test::OtherAssocTO behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of testActor.repository;

class TestTestFormTORepositoryForMultipleOtherAssocTO {
  /// GET Collection
  Future<List<TestOtherAssocTOStore>> formsTestTestTestFormTOMultipleOtherAssocTOList(TestTestFormTOStore owner,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      TestOtherAssocTOStore lastItem,
      bool reverse}) async {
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

    List<dynamic> otherAssocTOListResponse =
        await locator<JudoApiClient>().formsTestTestTestFormTOListMultipleOtherAssocTO(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return otherAssocTOListResponse
        .map<TestOtherAssocTOStore>(TestTestActorRepositoryStoreMapper.createTestOtherAssocTOStoreFromFormsTestTestOtherAssocTO)
        .toList();
  }

  /// CREATE
  Future<TestOtherAssocTOStore> formsTestTestTestFormTOMultipleOtherAssocTOCreate(TestTestFormTOStore owner, TestOtherAssocTOStore target) async {
    final otherAssocTOForCreateAndUpdateRequest =
        TestTestActorRepositoryStoreMapper.createFormsTestTestOtherAssocTOForCreateAndUpdateFromTestOtherAssocTOStore(target);
    final otherAssocTOResponse = await locator<JudoApiClient>()
        .formsTestTestTestFormTOCreateInstanceMultipleOtherAssocTO(owner.internal__signedIdentifier, otherAssocTOForCreateAndUpdateRequest);
    return TestTestActorRepositoryStoreMapper.createTestOtherAssocTOStoreFromFormsTestTestOtherAssocTO(otherAssocTOResponse);
  }

  /// VALIDATE CREATE
  Future<TestOtherAssocTOStore> formsTestTestTestFormTOMultipleOtherAssocTOValidateForCreate(TestTestFormTOStore owner, TestOtherAssocTOStore target) async {
    final otherAssocTOForCreateAndUpdateRequest =
        TestTestActorRepositoryStoreMapper.createFormsTestTestOtherAssocTOForCreateAndUpdateFromTestOtherAssocTOStore(target);
    final otherAssocTOResponse = await locator<JudoApiClient>()
        .formsTestTestTestFormTOValidateCreateInstanceMultipleOtherAssocTO(owner.internal__signedIdentifier, otherAssocTOForCreateAndUpdateRequest);
    return TestTestActorRepositoryStoreMapper.createTestOtherAssocTOStoreFromFormsTestTestOtherAssocTO(otherAssocTOResponse);
  }

  /// DELETE
  Future<void> formsTestTestTestFormTOMultipleOtherAssocTODelete(TestTestFormTOStore owner, TestOtherAssocTOStore target) async {
    return await locator<TestTestActorRepository>().formsTestTestOtherAssocTODelete(target);
  }

  /// UPDATE
  Future<TestOtherAssocTOStore> formsTestTestTestFormTOMultipleOtherAssocTOUpdate(TestTestFormTOStore owner, TestOtherAssocTOStore target) async {
    return await locator<TestTestActorRepository>().formsTestTestOtherAssocTOUpdate(target);
  }

  // Target relations
}
