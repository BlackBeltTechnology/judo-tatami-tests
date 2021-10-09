//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Class: TestOperationParameters::FloristInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class FloristInfoRepository {
  /// TEMPLATE (Default)
  Future<FloristInfoStore> testOperationParametersFloristInfoDefault() async {
    final response = await locator<JudoApiClient>().testOperationParametersFloristInfoGetTemplateFloristInfo();
    return ActorRepositoryStoreMapper.createFloristInfoStoreFromTestOperationParametersFloristInfo(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<FloristInfoStore> testOperationParametersFloristInfoGetByIdentifier(FloristInfoStore target, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerFloristInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final floristInfoResponse = await locator<JudoApiClient>().testOperationParametersFloristInfoRefreshInstanceTestOperationParametersFloristInfo(
        target.internal__signedIdentifier,
        input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createFloristInfoStoreFromTestOperationParametersFloristInfo(floristInfoResponse);
  }

  /// VALIDATE UPDATE
  Future<FloristInfoStore> testOperationParametersFloristInfoValidateForUpdate(FloristInfoStore target) async {
    final floristInfoRequest = ActorRepositoryStoreMapper.createTestOperationParametersFloristInfoForCreateAndUpdateFromFloristInfoStore(target);
    final floristInfoResponse = await locator<JudoApiClient>()
        .testOperationParametersFloristInfoValidateUpdateInstanceTestOperationParametersFloristInfo(target.internal__signedIdentifier, floristInfoRequest);
    return ActorRepositoryStoreMapper.createFloristInfoStoreFromTestOperationParametersFloristInfo(floristInfoResponse);
  }

  /// DELETE
  Future<void> testOperationParametersFloristInfoDelete(FloristInfoStore target) async {
    return await locator<JudoApiClient>().testOperationParametersFloristInfoDeleteInstanceTestOperationParametersFloristInfo(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<FloristInfoStore> testOperationParametersFloristInfoUpdate(FloristInfoStore target) async {
    final floristInfoRequest = ActorRepositoryStoreMapper.createTestOperationParametersFloristInfoForCreateAndUpdateFromFloristInfoStore(target);
    final floristInfoResponse = await locator<JudoApiClient>()
        .testOperationParametersFloristInfoUpdateInstanceTestOperationParametersFloristInfo(target.internal__signedIdentifier, floristInfoRequest);
    return ActorRepositoryStoreMapper.createFloristInfoStoreFromTestOperationParametersFloristInfo(floristInfoResponse);
  }

  /// OPERATION createBouquet
  Future<BouquetStore> testOperationParametersFloristInfoCreateBouquet(FloristInfoStore ownerStore) async {
    final testOperationParametersBouquetOutput =
        await locator<JudoApiClient>().testOperationParametersFloristInfoCreateBouquet(ownerStore.internal__signedIdentifier, null);

    return ActorRepositoryStoreMapper.createBouquetStoreFromTestOperationParametersBouquet(testOperationParametersBouquetOutput);
  }

  /// OPERATION createBouquetPlan
  Future<BouquetPlanStore> testOperationParametersFloristInfoCreateBouquetPlan(FloristInfoStore ownerStore) async {
    final testOperationParametersBouquetPlanOutput =
        await locator<JudoApiClient>().testOperationParametersFloristInfoCreateBouquetPlan(ownerStore.internal__signedIdentifier, null);

    return ActorRepositoryStoreMapper.createBouquetPlanStoreFromTestOperationParametersBouquetPlan(testOperationParametersBouquetPlanOutput);
  }

  /// OPERATION decorateGarden
  Future<FlowerGardenStore> testOperationParametersFloristInfoDecorateGarden(FloristInfoStore ownerStore) async {
    final testOperationParametersFlowerGardenOutput =
        await locator<JudoApiClient>().testOperationParametersFloristInfoDecorateGarden(ownerStore.internal__signedIdentifier, null);

    return ActorRepositoryStoreMapper.createFlowerGardenStoreFromTestOperationParametersFlowerGarden(testOperationParametersFlowerGardenOutput);
  }
}
