//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: FormsTest::test::TestActor
//
//   Relation: otherAssocTOs
//   Relation owner: FormsTest::test::TestActor
//   Relation target: FormsTest::test::OtherAssocTO
//   Access: true
//
//    Relation: FormsTest::test::TestActor.otherAssocTOs (FormsTest::test::OtherAssocTO) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: FormsTest::test::OtherAssocTO behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of testActor.repository;

class TestTestActorRepositoryForOtherAssocTOs {
  /// GET Collection (Access)
  Future<List<TestOtherAssocTOStore>> formsTestTestTestActorOtherAssocTOsList(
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

    List<dynamic> otherAssocTOListResponse = await locator<JudoApiClient>().formsTestTestTestActorListOtherAssocTOs(null, input: queryCustomizer.toJson());
    return otherAssocTOListResponse
        .map<TestOtherAssocTOStore>(TestTestActorRepositoryStoreMapper.createTestOtherAssocTOStoreFromFormsTestTestOtherAssocTO)
        .toList();
  }

  /// CREATE (Access)
  Future<TestOtherAssocTOStore> formsTestTestTestActorOtherAssocTOsCreate(TestOtherAssocTOStore target) async {
    final otherAssocTOForCreateAndUpdateRequest =
        TestTestActorRepositoryStoreMapper.createFormsTestTestOtherAssocTOForCreateAndUpdateFromTestOtherAssocTOStore(target);
    final otherAssocTOResponse = await locator<JudoApiClient>().formsTestTestTestActorCreateInstanceOtherAssocTOs(null, otherAssocTOForCreateAndUpdateRequest);
    return TestTestActorRepositoryStoreMapper.createTestOtherAssocTOStoreFromFormsTestTestOtherAssocTO(otherAssocTOResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<TestOtherAssocTOStore> formsTestTestTestActorOtherAssocTOsValidateForCreate(TestOtherAssocTOStore target) async {
    final otherAssocTOForCreateAndUpdateRequest =
        TestTestActorRepositoryStoreMapper.createFormsTestTestOtherAssocTOForCreateAndUpdateFromTestOtherAssocTOStore(target);
    final otherAssocTOResponse =
        await locator<JudoApiClient>().formsTestTestTestActorValidateCreateInstanceOtherAssocTOs(null, otherAssocTOForCreateAndUpdateRequest);
    return TestTestActorRepositoryStoreMapper.createTestOtherAssocTOStoreFromFormsTestTestOtherAssocTO(otherAssocTOResponse);
  }

  /// DELETE (Access)
  Future<void> formsTestTestTestActorOtherAssocTOsDelete(TestOtherAssocTOStore target) async {
    return await locator<TestTestActorRepository>().formsTestTestOtherAssocTODelete(target);
  }

  /// UPDATE  (Access)
  Future<TestOtherAssocTOStore> formsTestTestTestActorOtherAssocTOsUpdate(TestOtherAssocTOStore target) async {
    return await locator<TestTestActorRepository>().formsTestTestOtherAssocTOUpdate(target);
  }

  // Target relations
}
