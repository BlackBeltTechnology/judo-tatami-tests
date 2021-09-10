//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestTransientFields::Actor
//
//   Relation: assistants
//   Relation owner: TestTransientFields::Message
//   Relation target: TestTransientFields::Manager
//   Access: false
//
//    Relation: TestTransientFields::Message.assistants (TestTransientFields::Manager) behaviours:  RANGE  REFRESH
//    TransferObject: TestTransientFields::Manager behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class MessageRepositoryForAssistants {
  // Target relations
}
