//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Class: TestOperationParameters::FlowerInfo behaviours:  REFRESH

part of actor.repository;

class FlowerInfoRepository {
  /// REFRESH (Reload with Signed ID)
  Future<FlowerInfoStore> testOperationParametersFlowerInfoGetByIdentifier(FlowerInfoStore target, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerFlowerInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final flowerInfoResponse = await locator<JudoApiClient>()
        .testOperationParametersFlowerInfoRefreshInstanceTestOperationParametersFlowerInfo(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createFlowerInfoStoreFromTestOperationParametersFlowerInfo(flowerInfoResponse);
  }
}
