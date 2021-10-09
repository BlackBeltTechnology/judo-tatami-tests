//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryClassPath(#application.actor,#application.actor)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_access_point.dart.hbs
// Application: TestTransientRange::Actor//
// 
//    Relation TestTransientRange::Actor.windows (TestTransientRange::Window) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE 
//    TransferObject: TestTransientRange::Window behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE 
// 

part of actor.repository;

@lazySingleton
class ActorRepository with 
ActorRepositoryForWindows, 
WallShelfRepositoryForFruits ,  
FruitInfoRepository,
WallShelfRepository,
WindowRepository
 {

}
