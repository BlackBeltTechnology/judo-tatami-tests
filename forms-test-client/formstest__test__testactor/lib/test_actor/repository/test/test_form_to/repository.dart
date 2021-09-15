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
}
