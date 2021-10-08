//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: FormsTest::test::TestActor
//
//   Class: FormsTest::test::OtherTO behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of testActor.repository;

class TestOtherTORepository {
  /// TEMPLATE (Default)
  Future<TestOtherTOStore> formsTestTestOtherTODefault() async {
    final response = await locator<JudoApiClient>().formsTestTestOtherTOGetTemplateOtherTO();
    return TestTestActorRepositoryStoreMapper.createTestOtherTOStoreFromFormsTestTestOtherTO(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<TestOtherTOStore> formsTestTestOtherTOGetByIdentifier(TestOtherTOStore target, {String mask}) async {
    var queryCustomizer = FormsTestExtensionTestQueryCustomizerOtherTO();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final otherTOResponse = await locator<JudoApiClient>()
        .formsTestTestOtherTORefreshInstanceFormsTestTestOtherTO(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return TestTestActorRepositoryStoreMapper.createTestOtherTOStoreFromFormsTestTestOtherTO(otherTOResponse);
  }

  /// VALIDATE UPDATE
  Future<TestOtherTOStore> formsTestTestOtherTOValidateForUpdate(TestOtherTOStore target) async {
    final otherTORequest = TestTestActorRepositoryStoreMapper.createFormsTestTestOtherTOForCreateAndUpdateFromTestOtherTOStore(target);
    final otherTOResponse =
        await locator<JudoApiClient>().formsTestTestOtherTOValidateUpdateInstanceFormsTestTestOtherTO(target.internal__signedIdentifier, otherTORequest);
    return TestTestActorRepositoryStoreMapper.createTestOtherTOStoreFromFormsTestTestOtherTO(otherTOResponse);
  }

  /// DELETE
  Future<void> formsTestTestOtherTODelete(TestOtherTOStore target) async {
    return await locator<JudoApiClient>().formsTestTestOtherTODeleteInstanceFormsTestTestOtherTO(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<TestOtherTOStore> formsTestTestOtherTOUpdate(TestOtherTOStore target) async {
    final otherTORequest = TestTestActorRepositoryStoreMapper.createFormsTestTestOtherTOForCreateAndUpdateFromTestOtherTOStore(target);
    final otherTOResponse =
        await locator<JudoApiClient>().formsTestTestOtherTOUpdateInstanceFormsTestTestOtherTO(target.internal__signedIdentifier, otherTORequest);
    return TestTestActorRepositoryStoreMapper.createTestOtherTOStoreFromFormsTestTestOtherTO(otherTOResponse);
  }
}
