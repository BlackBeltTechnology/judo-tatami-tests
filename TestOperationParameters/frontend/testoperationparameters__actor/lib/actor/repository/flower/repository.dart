//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Class: TestOperationParameters::Flower behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class FlowerRepository {
  /// TEMPLATE (Default)
  Future<FlowerStore> testOperationParametersFlowerDefault() async {
    final response = await locator<JudoApiClient>().testOperationParametersDefaultTransferobjecttypesFlowerGetTemplateFlower();
    return ActorRepositoryStoreMapper.createFlowerStoreFromTestOperationParametersFlower(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<FlowerStore> testOperationParametersFlowerGetByIdentifier(FlowerStore target, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerFlower();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final flowerResponse = await locator<JudoApiClient>().testOperationParametersDefaultTransferobjecttypesFlowerRefreshInstanceTestOperationParametersFlower(
        target.internal__signedIdentifier,
        input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createFlowerStoreFromTestOperationParametersFlower(flowerResponse);
  }

  /// VALIDATE UPDATE
  Future<FlowerStore> testOperationParametersFlowerValidateForUpdate(FlowerStore target) async {
    final flowerRequest = ActorRepositoryStoreMapper.createTestOperationParametersFlowerForCreateAndUpdateFromFlowerStore(target);
    final flowerResponse = await locator<JudoApiClient>()
        .testOperationParametersDefaultTransferobjecttypesFlowerValidateUpdateInstanceTestOperationParametersFlower(
            target.internal__signedIdentifier, flowerRequest);
    return ActorRepositoryStoreMapper.createFlowerStoreFromTestOperationParametersFlower(flowerResponse);
  }

  /// DELETE
  Future<void> testOperationParametersFlowerDelete(FlowerStore target) async {
    return await locator<JudoApiClient>()
        .testOperationParametersDefaultTransferobjecttypesFlowerDeleteInstanceTestOperationParametersFlower(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<FlowerStore> testOperationParametersFlowerUpdate(FlowerStore target) async {
    final flowerRequest = ActorRepositoryStoreMapper.createTestOperationParametersFlowerForCreateAndUpdateFromFlowerStore(target);
    final flowerResponse = await locator<JudoApiClient>()
        .testOperationParametersDefaultTransferobjecttypesFlowerUpdateInstanceTestOperationParametersFlower(target.internal__signedIdentifier, flowerRequest);
    return ActorRepositoryStoreMapper.createFlowerStoreFromTestOperationParametersFlower(flowerResponse);
  }
}
