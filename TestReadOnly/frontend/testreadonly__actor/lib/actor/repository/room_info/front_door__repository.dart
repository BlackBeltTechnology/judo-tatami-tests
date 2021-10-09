//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestReadOnly::Actor
//
//   Relation: frontDoor
//   Relation owner: TestReadOnly::RoomInfo
//   Relation target: TestReadOnly::DoorInfo
//   Access: false
//
//    Relation: TestReadOnly::RoomInfo.frontDoor (TestReadOnly::DoorInfo) behaviours:  LIST  SET  RANGE  REFRESH  UPDATE  VALIDATE_UPDATE
//    TransferObject: TestReadOnly::DoorInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class RoomInfoRepositoryForFrontDoor {
  /// GET SINGLE
  Future<DoorInfoStore> testReadOnlyRoomInfoFrontDoorGet(RoomInfoStore owner, {String mask}) async {
    var queryCustomizer = TestReadOnlyExtensionQueryCustomizerDoorInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final doorInfoResponse =
        await locator<JudoApiClient>().testReadOnlyRoomInfoListFrontDoor(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createDoorInfoStoreFromTestReadOnlyDoorInfo(doorInfoResponse);
  }

  /// UPDATE
  Future<DoorInfoStore> testReadOnlyRoomInfoFrontDoorUpdate(RoomInfoStore owner, DoorInfoStore target) async {
    return await locator<ActorRepository>().testReadOnlyDoorInfoUpdate(target);
  }

  // Target relations
}
