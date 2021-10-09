//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryClassPath(#application.actor,#application.actor)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_access_point.dart.hbs
// Application: TestReadOnly::Actor//
//
//    Relation TestReadOnly::Actor.colours (TestReadOnly::ColourInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestReadOnly::ColourInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//
//    Relation TestReadOnly::Actor.doors (TestReadOnly::DoorInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestReadOnly::DoorInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//
//    Relation TestReadOnly::Actor.rooms (TestReadOnly::RoomInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestReadOnly::RoomInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//

part of actor.repository;

@lazySingleton
class ActorRepository
    with
        ActorRepositoryForColours,
        ActorRepositoryForDoors,
        ActorRepositoryForRooms,
        ColourInfoRepositoryForDoorInfo,
        RoomInfoRepositoryForBackDoor,
        RoomInfoRepositoryForColours,
        RoomInfoRepositoryForFrontDoor,
        RoomInfoRepositoryForFurnitures,
        ColourInfoRepository,
        DoorInfoRepository,
        FurnitureInfoRepository,
        RoomInfoRepository {}
