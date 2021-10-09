//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestReadOnly::Actor
//
//   Relation: backDoor
//   Relation owner: TestReadOnly::RoomInfo
//   Relation target: TestReadOnly::DoorInfo
//   Access: false
//
//    Relation: TestReadOnly::RoomInfo.backDoor (TestReadOnly::DoorInfo) behaviours:  LIST  CREATE  SET  UNSET  RANGE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestReadOnly::DoorInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class RoomInfoRepositoryForBackDoor {
  /// GET SINGLE
  Future<DoorInfoStore> testReadOnlyRoomInfoBackDoorGet(RoomInfoStore owner, {String mask}) async {
    var queryCustomizer = TestReadOnlyExtensionQueryCustomizerDoorInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final doorInfoResponse = await locator<JudoApiClient>().testReadOnlyRoomInfoListBackDoor(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createDoorInfoStoreFromTestReadOnlyDoorInfo(doorInfoResponse);
  }

  /// CREATE
  Future<DoorInfoStore> testReadOnlyRoomInfoBackDoorCreate(RoomInfoStore owner, DoorInfoStore target) async {
    final doorInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestReadOnlyDoorInfoForCreateAndUpdateFromDoorInfoStore(target);
    final doorInfoResponse =
        await locator<JudoApiClient>().testReadOnlyRoomInfoCreateInstanceBackDoor(owner.internal__signedIdentifier, doorInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createDoorInfoStoreFromTestReadOnlyDoorInfo(doorInfoResponse);
  }

  /// VALIDATE CREATE
  Future<DoorInfoStore> testReadOnlyRoomInfoBackDoorValidateForCreate(RoomInfoStore owner, DoorInfoStore target) async {
    final doorInfoForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestReadOnlyDoorInfoForCreateAndUpdateFromDoorInfoStore(target);
    final doorInfoResponse =
        await locator<JudoApiClient>().testReadOnlyRoomInfoValidateCreateInstanceBackDoor(owner.internal__signedIdentifier, doorInfoForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createDoorInfoStoreFromTestReadOnlyDoorInfo(doorInfoResponse);
  }

  /// DELETE
  Future<void> testReadOnlyRoomInfoBackDoorDelete(RoomInfoStore owner, DoorInfoStore target) async {
    return await locator<ActorRepository>().testReadOnlyDoorInfoDelete(target);
  }

  /// UPDATE
  Future<DoorInfoStore> testReadOnlyRoomInfoBackDoorUpdate(RoomInfoStore owner, DoorInfoStore target) async {
    return await locator<ActorRepository>().testReadOnlyDoorInfoUpdate(target);
  }

  // Target relations
}
