//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Class: TestOperationParameters::GnomeInfo behaviours:  REFRESH

part of actor.repository;

class GnomeInfoRepository {
  /// REFRESH (Reload with Signed ID)
  Future<GnomeInfoStore> testOperationParametersGnomeInfoGetByIdentifier(GnomeInfoStore target, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerGnomeInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final gnomeInfoResponse = await locator<JudoApiClient>()
        .testOperationParametersGnomeInfoRefreshInstanceTestOperationParametersGnomeInfo(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createGnomeInfoStoreFromTestOperationParametersGnomeInfo(gnomeInfoResponse);
  }
}
