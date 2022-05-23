//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: ParameterizedQueryTest::Actor
//
//   Class: ParameterizedQueryTest::Tester behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class TesterRepository {
  /// TEMPLATE (Default)
  Future<TesterStore> parameterizedQueryTestTesterDefault() async {
    final response = await locator<JudoApiClient>().parameterizedQueryTestDefaultTransferobjecttypesTesterGetTemplateTester();
    return ActorRepositoryStoreMapper.createTesterStoreFromParameterizedQueryTestTester(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<TesterStore> parameterizedQueryTestTesterGetByIdentifier(TesterStore target, {String mask}) async {
    var queryCustomizer = ParameterizedQueryTestExtensionQueryCustomizerTester();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final testerResponse = await locator<JudoApiClient>().parameterizedQueryTestDefaultTransferobjecttypesTesterRefreshInstanceParameterizedQueryTestTester(
        target.internal__signedIdentifier,
        input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createTesterStoreFromParameterizedQueryTestTester(testerResponse);
  }

  /// VALIDATE UPDATE
  Future<TesterStore> parameterizedQueryTestTesterValidateForUpdate(TesterStore target) async {
    final testerRequest = ActorRepositoryStoreMapper.createParameterizedQueryTestTesterForCreateAndUpdateFromTesterStore(target);
    final testerResponse = await locator<JudoApiClient>()
        .parameterizedQueryTestDefaultTransferobjecttypesTesterValidateUpdateInstanceParameterizedQueryTestTester(
            target.internal__signedIdentifier, testerRequest);
    return ActorRepositoryStoreMapper.createTesterStoreFromParameterizedQueryTestTester(testerResponse);
  }

  /// DELETE
  Future<void> parameterizedQueryTestTesterDelete(TesterStore target) async {
    return await locator<JudoApiClient>()
        .parameterizedQueryTestDefaultTransferobjecttypesTesterDeleteInstanceParameterizedQueryTestTester(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<TesterStore> parameterizedQueryTestTesterUpdate(TesterStore target) async {
    final testerRequest = ActorRepositoryStoreMapper.createParameterizedQueryTestTesterForCreateAndUpdateFromTesterStore(target);
    final testerResponse = await locator<JudoApiClient>()
        .parameterizedQueryTestDefaultTransferobjecttypesTesterUpdateInstanceParameterizedQueryTestTester(target.internal__signedIdentifier, testerRequest);
    return ActorRepositoryStoreMapper.createTesterStoreFromParameterizedQueryTestTester(testerResponse);
  }

  /// OPERATION testOp
  Future<QueryResultStore> parameterizedQueryTestTesterTestOp(TesterStore ownerStore) async {
    final parameterizedQueryTestQueryResultOutput =
        await locator<JudoApiClient>().parameterizedQueryTestDefaultTransferobjecttypesTesterTestOp(ownerStore.internal__signedIdentifier, null);

    return ActorRepositoryStoreMapper.createQueryResultStoreFromParameterizedQueryTestQueryResult(parameterizedQueryTestQueryResultOutput);
  }
}
