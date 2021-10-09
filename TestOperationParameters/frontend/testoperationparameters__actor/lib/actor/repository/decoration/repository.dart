//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Class: TestOperationParameters::Decoration behaviours:  REFRESH

part of actor.repository;

class DecorationRepository {
  /// REFRESH (Reload with Signed ID)
  Future<DecorationStore> testOperationParametersDecorationGetByIdentifier(DecorationStore target, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerDecoration();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final decorationResponse = await locator<JudoApiClient>()
        .testOperationParametersDefaultTransferobjecttypesDecorationRefreshInstanceTestOperationParametersDecoration(target.internal__signedIdentifier,
            input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createDecorationStoreFromTestOperationParametersDecoration(decorationResponse);
  }
}
