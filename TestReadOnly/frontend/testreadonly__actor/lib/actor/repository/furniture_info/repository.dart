//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestReadOnly::Actor
//
//   Class: TestReadOnly::FurnitureInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class FurnitureInfoRepository {
  /// TEMPLATE (Default)
  Future<FurnitureInfoStore> testReadOnlyFurnitureInfoDefault() async {
    final response = await locator<JudoApiClient>().testReadOnlyFurnitureInfoGetTemplateFurnitureInfo();
    return ActorRepositoryStoreMapper.createFurnitureInfoStoreFromTestReadOnlyFurnitureInfo(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<FurnitureInfoStore> testReadOnlyFurnitureInfoGetByIdentifier(FurnitureInfoStore target, {String mask}) async {
    var queryCustomizer = TestReadOnlyExtensionQueryCustomizerFurnitureInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final furnitureInfoResponse = await locator<JudoApiClient>()
        .testReadOnlyFurnitureInfoRefreshInstanceTestReadOnlyFurnitureInfo(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createFurnitureInfoStoreFromTestReadOnlyFurnitureInfo(furnitureInfoResponse);
  }

  /// VALIDATE UPDATE
  Future<FurnitureInfoStore> testReadOnlyFurnitureInfoValidateForUpdate(FurnitureInfoStore target) async {
    final furnitureInfoRequest = ActorRepositoryStoreMapper.createTestReadOnlyFurnitureInfoForCreateAndUpdateFromFurnitureInfoStore(target);
    final furnitureInfoResponse = await locator<JudoApiClient>()
        .testReadOnlyFurnitureInfoValidateUpdateInstanceTestReadOnlyFurnitureInfo(target.internal__signedIdentifier, furnitureInfoRequest);
    return ActorRepositoryStoreMapper.createFurnitureInfoStoreFromTestReadOnlyFurnitureInfo(furnitureInfoResponse);
  }

  /// DELETE
  Future<void> testReadOnlyFurnitureInfoDelete(FurnitureInfoStore target) async {
    return await locator<JudoApiClient>().testReadOnlyFurnitureInfoDeleteInstanceTestReadOnlyFurnitureInfo(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<FurnitureInfoStore> testReadOnlyFurnitureInfoUpdate(FurnitureInfoStore target) async {
    final furnitureInfoRequest = ActorRepositoryStoreMapper.createTestReadOnlyFurnitureInfoForCreateAndUpdateFromFurnitureInfoStore(target);
    final furnitureInfoResponse = await locator<JudoApiClient>()
        .testReadOnlyFurnitureInfoUpdateInstanceTestReadOnlyFurnitureInfo(target.internal__signedIdentifier, furnitureInfoRequest);
    return ActorRepositoryStoreMapper.createFurnitureInfoStoreFromTestReadOnlyFurnitureInfo(furnitureInfoResponse);
  }
}
