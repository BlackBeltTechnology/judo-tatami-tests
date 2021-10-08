//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: FormsTest::test::TestActor
//
//   Relation: oneOther
//   Relation owner: FormsTest::test::TestFormTO
//   Relation target: FormsTest::test::OtherTO
//   Access: false
//
//    Relation: FormsTest::test::TestFormTO.oneOther (FormsTest::test::OtherTO) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: FormsTest::test::OtherTO behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of testActor.repository;

class TestTestFormTORepositoryForOneOther {
  /// GET SINGLE
  Future<TestOtherTOStore> formsTestTestTestFormTOOneOtherGet(TestTestFormTOStore owner, {String mask}) async {
    var queryCustomizer = FormsTestExtensionTestQueryCustomizerOtherTO();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final otherTOResponse =
        await locator<JudoApiClient>().formsTestTestTestFormTOListOneOther(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return TestTestActorRepositoryStoreMapper.createTestOtherTOStoreFromFormsTestTestOtherTO(otherTOResponse);
  }

  /// CREATE
  Future<TestOtherTOStore> formsTestTestTestFormTOOneOtherCreate(TestTestFormTOStore owner, TestOtherTOStore target) async {
    final otherTOForCreateAndUpdateRequest = TestTestActorRepositoryStoreMapper.createFormsTestTestOtherTOForCreateAndUpdateFromTestOtherTOStore(target);
    final otherTOResponse =
        await locator<JudoApiClient>().formsTestTestTestFormTOCreateInstanceOneOther(owner.internal__signedIdentifier, otherTOForCreateAndUpdateRequest);
    return TestTestActorRepositoryStoreMapper.createTestOtherTOStoreFromFormsTestTestOtherTO(otherTOResponse);
  }

  /// VALIDATE CREATE
  Future<TestOtherTOStore> formsTestTestTestFormTOOneOtherValidateForCreate(TestTestFormTOStore owner, TestOtherTOStore target) async {
    final otherTOForCreateAndUpdateRequest = TestTestActorRepositoryStoreMapper.createFormsTestTestOtherTOForCreateAndUpdateFromTestOtherTOStore(target);
    final otherTOResponse = await locator<JudoApiClient>()
        .formsTestTestTestFormTOValidateCreateInstanceOneOther(owner.internal__signedIdentifier, otherTOForCreateAndUpdateRequest);
    return TestTestActorRepositoryStoreMapper.createTestOtherTOStoreFromFormsTestTestOtherTO(otherTOResponse);
  }

  /// DELETE
  Future<void> formsTestTestTestFormTOOneOtherDelete(TestTestFormTOStore owner, TestOtherTOStore target) async {
    return await locator<TestTestActorRepository>().formsTestTestOtherTODelete(target);
  }

  /// UPDATE
  Future<TestOtherTOStore> formsTestTestTestFormTOOneOtherUpdate(TestTestFormTOStore owner, TestOtherTOStore target) async {
    return await locator<TestTestActorRepository>().formsTestTestOtherTOUpdate(target);
  }

  // Target relations
}
