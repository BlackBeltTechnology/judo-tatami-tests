//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: FormsTest::test::TestActor
//
//   Class: FormsTest::test::ActionInput behaviours:  TEMPLATE

part of testActor.repository;

class TestActionInputRepository {
  /// TEMPLATE (Default)
  Future<TestActionInputStore> formsTestTestActionInputDefault() async {
    final response = await locator<JudoApiClient>().formsTestTestActionInputGetTemplateActionInput();
    return TestTestActorRepositoryStoreMapper.createTestActionInputStoreFromFormsTestTestActionInput(response);
  }
}
