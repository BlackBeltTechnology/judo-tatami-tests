//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Class: TestOperationParameters::FlowerGarden behaviours:  REFRESH

part of actor.repository;

class FlowerGardenRepository {
  /// REFRESH (Reload with Signed ID)
  Future<FlowerGardenStore> testOperationParametersFlowerGardenGetByIdentifier(FlowerGardenStore target, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerFlowerGarden();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final flowerGardenResponse = await locator<JudoApiClient>().testOperationParametersFlowerGardenRefreshInstanceTestOperationParametersFlowerGarden(
        target.internal__signedIdentifier,
        input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createFlowerGardenStoreFromTestOperationParametersFlowerGarden(flowerGardenResponse);
  }
}
