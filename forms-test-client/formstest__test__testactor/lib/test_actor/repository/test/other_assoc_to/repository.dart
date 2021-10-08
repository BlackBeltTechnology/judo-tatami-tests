//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: FormsTest::test::TestActor
//
//   Class: FormsTest::test::OtherAssocTO behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of testActor.repository;

class TestOtherAssocTORepository {
  /// TEMPLATE (Default)
  Future<TestOtherAssocTOStore> formsTestTestOtherAssocTODefault() async {
    final response = await locator<JudoApiClient>().formsTestTestOtherAssocTOGetTemplateOtherAssocTO();
    return TestTestActorRepositoryStoreMapper.createTestOtherAssocTOStoreFromFormsTestTestOtherAssocTO(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<TestOtherAssocTOStore> formsTestTestOtherAssocTOGetByIdentifier(TestOtherAssocTOStore target, {String mask}) async {
    var queryCustomizer = FormsTestExtensionTestQueryCustomizerOtherAssocTO();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final otherAssocTOResponse = await locator<JudoApiClient>()
        .formsTestTestOtherAssocTORefreshInstanceFormsTestTestOtherAssocTO(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return TestTestActorRepositoryStoreMapper.createTestOtherAssocTOStoreFromFormsTestTestOtherAssocTO(otherAssocTOResponse);
  }

  /// VALIDATE UPDATE
  Future<TestOtherAssocTOStore> formsTestTestOtherAssocTOValidateForUpdate(TestOtherAssocTOStore target) async {
    final otherAssocTORequest = TestTestActorRepositoryStoreMapper.createFormsTestTestOtherAssocTOForCreateAndUpdateFromTestOtherAssocTOStore(target);
    final otherAssocTOResponse = await locator<JudoApiClient>()
        .formsTestTestOtherAssocTOValidateUpdateInstanceFormsTestTestOtherAssocTO(target.internal__signedIdentifier, otherAssocTORequest);
    return TestTestActorRepositoryStoreMapper.createTestOtherAssocTOStoreFromFormsTestTestOtherAssocTO(otherAssocTOResponse);
  }

  /// DELETE
  Future<void> formsTestTestOtherAssocTODelete(TestOtherAssocTOStore target) async {
    return await locator<JudoApiClient>().formsTestTestOtherAssocTODeleteInstanceFormsTestTestOtherAssocTO(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<TestOtherAssocTOStore> formsTestTestOtherAssocTOUpdate(TestOtherAssocTOStore target) async {
    final otherAssocTORequest = TestTestActorRepositoryStoreMapper.createFormsTestTestOtherAssocTOForCreateAndUpdateFromTestOtherAssocTOStore(target);
    final otherAssocTOResponse =
        await locator<JudoApiClient>().formsTestTestOtherAssocTOUpdateInstanceFormsTestTestOtherAssocTO(target.internal__signedIdentifier, otherAssocTORequest);
    return TestTestActorRepositoryStoreMapper.createTestOtherAssocTOStoreFromFormsTestTestOtherAssocTO(otherAssocTOResponse);
  }
}
