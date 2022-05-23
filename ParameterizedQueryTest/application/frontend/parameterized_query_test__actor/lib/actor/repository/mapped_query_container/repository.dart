//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: ParameterizedQueryTest::Actor
//
//   Class: ParameterizedQueryTest::MappedQueryContainer behaviours:  REFRESH

part of actor.repository;

class MappedQueryContainerRepository {
  /// REFRESH (Reload with Signed ID)
  Future<MappedQueryContainerStore> parameterizedQueryTestMappedQueryContainerGetByIdentifier(MappedQueryContainerStore target, {String mask}) async {
    var queryCustomizer = ParameterizedQueryTestExtensionQueryCustomizerMappedQueryContainer();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final mappedQueryContainerResponse = await locator<JudoApiClient>()
        .parameterizedQueryTestMappedQueryContainerRefreshInstanceParameterizedQueryTestMappedQueryContainer(target.internal__signedIdentifier,
            input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createMappedQueryContainerStoreFromParameterizedQueryTestMappedQueryContainer(mappedQueryContainerResponse);
  }
}
