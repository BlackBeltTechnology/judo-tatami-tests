//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestReadOnly::Actor
//
//   Class: TestReadOnly::DoorInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class DoorInfoRepository {
  /// TEMPLATE (Default)
  Future<DoorInfoStore> testReadOnlyDoorInfoDefault() async {
    final response = await locator<JudoApiClient>().testReadOnlyDoorInfoGetTemplateDoorInfo();
    return ActorRepositoryStoreMapper.createDoorInfoStoreFromTestReadOnlyDoorInfo(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<DoorInfoStore> testReadOnlyDoorInfoGetByIdentifier(DoorInfoStore target, {String mask}) async {
    var queryCustomizer = TestReadOnlyExtensionQueryCustomizerDoorInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final doorInfoResponse = await locator<JudoApiClient>()
        .testReadOnlyDoorInfoRefreshInstanceTestReadOnlyDoorInfo(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createDoorInfoStoreFromTestReadOnlyDoorInfo(doorInfoResponse);
  }

  /// VALIDATE UPDATE
  Future<DoorInfoStore> testReadOnlyDoorInfoValidateForUpdate(DoorInfoStore target) async {
    final doorInfoRequest = ActorRepositoryStoreMapper.createTestReadOnlyDoorInfoForCreateAndUpdateFromDoorInfoStore(target);
    final doorInfoResponse =
        await locator<JudoApiClient>().testReadOnlyDoorInfoValidateUpdateInstanceTestReadOnlyDoorInfo(target.internal__signedIdentifier, doorInfoRequest);
    return ActorRepositoryStoreMapper.createDoorInfoStoreFromTestReadOnlyDoorInfo(doorInfoResponse);
  }

  /// DELETE
  Future<void> testReadOnlyDoorInfoDelete(DoorInfoStore target) async {
    return await locator<JudoApiClient>().testReadOnlyDoorInfoDeleteInstanceTestReadOnlyDoorInfo(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<DoorInfoStore> testReadOnlyDoorInfoUpdate(DoorInfoStore target) async {
    final doorInfoRequest = ActorRepositoryStoreMapper.createTestReadOnlyDoorInfoForCreateAndUpdateFromDoorInfoStore(target);
    final doorInfoResponse =
        await locator<JudoApiClient>().testReadOnlyDoorInfoUpdateInstanceTestReadOnlyDoorInfo(target.internal__signedIdentifier, doorInfoRequest);
    return ActorRepositoryStoreMapper.createDoorInfoStoreFromTestReadOnlyDoorInfo(doorInfoResponse);
  }
}
