//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Class: TestOperationParameters::Garden behaviours:  REFRESH

part of actor.repository;

class GardenRepository {
  /// REFRESH (Reload with Signed ID)
  Future<GardenStore> testOperationParametersGardenGetByIdentifier(GardenStore target, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerGarden();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final gardenResponse = await locator<JudoApiClient>().testOperationParametersDefaultTransferobjecttypesGardenRefreshInstanceTestOperationParametersGarden(
        target.internal__signedIdentifier,
        input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createGardenStoreFromTestOperationParametersGarden(gardenResponse);
  }
}
