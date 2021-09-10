//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestTransientFields::Actor
//
//   Relation: allManagers
//   Relation owner: TestTransientFields::Message
//   Relation target: TestTransientFields::Manager
//   Access: false
//
//    Relation: TestTransientFields::Message.allManagers (TestTransientFields::Manager) behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestTransientFields::Manager behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class MessageRepositoryForAllManagers {
  /// DELETE
  Future<void> testTransientFieldsMessageAllManagersDelete(MessageStore owner, ManagerStore target) async {
    return await locator<ActorRepository>().testTransientFieldsManagerDelete(target);
  }

  /// UPDATE
  Future<ManagerStore> testTransientFieldsMessageAllManagersUpdate(MessageStore owner, ManagerStore target) async {
    return await locator<ActorRepository>().testTransientFieldsManagerUpdate(target);
  }

  // Target relations
}
