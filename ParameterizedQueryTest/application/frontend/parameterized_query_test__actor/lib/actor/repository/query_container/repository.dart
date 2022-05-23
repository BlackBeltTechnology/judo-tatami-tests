//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: ParameterizedQueryTest::Actor
//
//   Class: ParameterizedQueryTest::QueryContainer behaviours:  REFRESH

part of actor.repository;

class QueryContainerRepository {
  /// REFRESH (Reload with Signed ID)
  Future<QueryContainerStore> parameterizedQueryTestQueryContainerGetByIdentifier(QueryContainerStore target, {String mask}) async {
    var queryCustomizer = ParameterizedQueryTestExtensionQueryCustomizerQueryContainer();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final queryContainerResponse = await locator<JudoApiClient>()
        .parameterizedQueryTestDefaultTransferobjecttypesQueryContainerRefreshInstanceParameterizedQueryTestQueryContainer(target.internal__signedIdentifier,
            input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createQueryContainerStoreFromParameterizedQueryTestQueryContainer(queryContainerResponse);
  }
}
