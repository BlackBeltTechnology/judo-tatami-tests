//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Class: TestOperationParameters::GardenerInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class GardenerInfoRepository {
  /// TEMPLATE (Default)
  Future<GardenerInfoStore> testOperationParametersGardenerInfoDefault() async {
    final response = await locator<JudoApiClient>().testOperationParametersGardenerInfoGetTemplateGardenerInfo();
    return ActorRepositoryStoreMapper.createGardenerInfoStoreFromTestOperationParametersGardenerInfo(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<GardenerInfoStore> testOperationParametersGardenerInfoGetByIdentifier(GardenerInfoStore target, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerGardenerInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final gardenerInfoResponse = await locator<JudoApiClient>().testOperationParametersGardenerInfoRefreshInstanceTestOperationParametersGardenerInfo(
        target.internal__signedIdentifier,
        input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createGardenerInfoStoreFromTestOperationParametersGardenerInfo(gardenerInfoResponse);
  }

  /// VALIDATE UPDATE
  Future<GardenerInfoStore> testOperationParametersGardenerInfoValidateForUpdate(GardenerInfoStore target) async {
    final gardenerInfoRequest = ActorRepositoryStoreMapper.createTestOperationParametersGardenerInfoForCreateAndUpdateFromGardenerInfoStore(target);
    final gardenerInfoResponse = await locator<JudoApiClient>()
        .testOperationParametersGardenerInfoValidateUpdateInstanceTestOperationParametersGardenerInfo(target.internal__signedIdentifier, gardenerInfoRequest);
    return ActorRepositoryStoreMapper.createGardenerInfoStoreFromTestOperationParametersGardenerInfo(gardenerInfoResponse);
  }

  /// DELETE
  Future<void> testOperationParametersGardenerInfoDelete(GardenerInfoStore target) async {
    return await locator<JudoApiClient>()
        .testOperationParametersGardenerInfoDeleteInstanceTestOperationParametersGardenerInfo(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<GardenerInfoStore> testOperationParametersGardenerInfoUpdate(GardenerInfoStore target) async {
    final gardenerInfoRequest = ActorRepositoryStoreMapper.createTestOperationParametersGardenerInfoForCreateAndUpdateFromGardenerInfoStore(target);
    final gardenerInfoResponse = await locator<JudoApiClient>()
        .testOperationParametersGardenerInfoUpdateInstanceTestOperationParametersGardenerInfo(target.internal__signedIdentifier, gardenerInfoRequest);
    return ActorRepositoryStoreMapper.createGardenerInfoStoreFromTestOperationParametersGardenerInfo(gardenerInfoResponse);
  }

  /// OPERATION createGarden
  Future<void> testOperationParametersGardenerInfoCreateGarden(GardenPlanStore targetStore, GardenerInfoStore ownerStore) async {
    final testOperationParametersGardenPlanInput = ActorRepositoryStoreMapper.createTestOperationParametersGardenPlanFromGardenPlanStore(targetStore);
    return await locator<JudoApiClient>()
        .testOperationParametersGardenerInfoCreateGarden(ownerStore.internal__signedIdentifier, testOperationParametersGardenPlanInput);
  }

  /// OPERATION growFlowers
  Future<void> testOperationParametersGardenerInfoGrowFlowers(GardenInfoStore targetStore, GardenerInfoStore ownerStore) async {
    final testOperationParametersGardenInfoInput = ActorRepositoryStoreMapper.createTestOperationParametersGardenInfoFromGardenInfoStore(targetStore);
    return await locator<JudoApiClient>()
        .testOperationParametersGardenerInfoGrowFlowers(ownerStore.internal__signedIdentifier, testOperationParametersGardenInfoInput);
  }

  /// OPERATION mownTheLawn
  Future<void> testOperationParametersGardenerInfoMownTheLawn(LawnStore targetStore, GardenerInfoStore ownerStore) async {
    final testOperationParametersLawnInput = ActorRepositoryStoreMapper.createTestOperationParametersLawnFromLawnStore(targetStore);
    return await locator<JudoApiClient>()
        .testOperationParametersGardenerInfoMownTheLawn(ownerStore.internal__signedIdentifier, testOperationParametersLawnInput);
  }

  /// OPERATION pickFlowers
  Future<BouquetStore> testOperationParametersGardenerInfoPickFlowers(GardenInfoStore targetStore, GardenerInfoStore ownerStore) async {
    final testOperationParametersGardenInfoInput = ActorRepositoryStoreMapper.createTestOperationParametersGardenInfoFromGardenInfoStore(targetStore);
    final testOperationParametersBouquetOutput = await locator<JudoApiClient>()
        .testOperationParametersGardenerInfoPickFlowers(ownerStore.internal__signedIdentifier, testOperationParametersGardenInfoInput);

    return ActorRepositoryStoreMapper.createBouquetStoreFromTestOperationParametersBouquet(testOperationParametersBouquetOutput);
  }
}
