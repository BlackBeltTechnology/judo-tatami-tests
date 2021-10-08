//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: FormsTest::test::TestActor
//
//   Relation: oneOtherAssocTO
//   Relation owner: FormsTest::test::TestFormTO
//   Relation target: FormsTest::test::OtherAssocTO
//   Access: false
//
//    Relation: FormsTest::test::TestFormTO.oneOtherAssocTO (FormsTest::test::OtherAssocTO) behaviours:  LIST  CREATE  SET  UNSET  RANGE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: FormsTest::test::OtherAssocTO behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of testActor.repository;

class TestTestFormTORepositoryForOneOtherAssocTO {
  /// GET SINGLE
  Future<TestOtherAssocTOStore> formsTestTestTestFormTOOneOtherAssocTOGet(TestTestFormTOStore owner, {String mask}) async {
    var queryCustomizer = FormsTestExtensionTestQueryCustomizerOtherAssocTO();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final otherAssocTOResponse =
        await locator<JudoApiClient>().formsTestTestTestFormTOListOneOtherAssocTO(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return TestTestActorRepositoryStoreMapper.createTestOtherAssocTOStoreFromFormsTestTestOtherAssocTO(otherAssocTOResponse);
  }

  /// CREATE
  Future<TestOtherAssocTOStore> formsTestTestTestFormTOOneOtherAssocTOCreate(TestTestFormTOStore owner, TestOtherAssocTOStore target) async {
    final otherAssocTOForCreateAndUpdateRequest =
        TestTestActorRepositoryStoreMapper.createFormsTestTestOtherAssocTOForCreateAndUpdateFromTestOtherAssocTOStore(target);
    final otherAssocTOResponse = await locator<JudoApiClient>()
        .formsTestTestTestFormTOCreateInstanceOneOtherAssocTO(owner.internal__signedIdentifier, otherAssocTOForCreateAndUpdateRequest);
    return TestTestActorRepositoryStoreMapper.createTestOtherAssocTOStoreFromFormsTestTestOtherAssocTO(otherAssocTOResponse);
  }

  /// VALIDATE CREATE
  Future<TestOtherAssocTOStore> formsTestTestTestFormTOOneOtherAssocTOValidateForCreate(TestTestFormTOStore owner, TestOtherAssocTOStore target) async {
    final otherAssocTOForCreateAndUpdateRequest =
        TestTestActorRepositoryStoreMapper.createFormsTestTestOtherAssocTOForCreateAndUpdateFromTestOtherAssocTOStore(target);
    final otherAssocTOResponse = await locator<JudoApiClient>()
        .formsTestTestTestFormTOValidateCreateInstanceOneOtherAssocTO(owner.internal__signedIdentifier, otherAssocTOForCreateAndUpdateRequest);
    return TestTestActorRepositoryStoreMapper.createTestOtherAssocTOStoreFromFormsTestTestOtherAssocTO(otherAssocTOResponse);
  }

  /// DELETE
  Future<void> formsTestTestTestFormTOOneOtherAssocTODelete(TestTestFormTOStore owner, TestOtherAssocTOStore target) async {
    return await locator<TestTestActorRepository>().formsTestTestOtherAssocTODelete(target);
  }

  /// UPDATE
  Future<TestOtherAssocTOStore> formsTestTestTestFormTOOneOtherAssocTOUpdate(TestTestFormTOStore owner, TestOtherAssocTOStore target) async {
    return await locator<TestTestActorRepository>().formsTestTestOtherAssocTOUpdate(target);
  }

  // Target relations
}
