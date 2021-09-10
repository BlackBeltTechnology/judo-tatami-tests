//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestTransientFields::Actor
//
//   Relation: manager
//   Relation owner: TestTransientFields::ConfirmationRequest
//   Relation target: TestTransientFields::Manager
//   Access: false
//
//    Relation: TestTransientFields::ConfirmationRequest.manager (TestTransientFields::Manager) behaviours:  LIST  CREATE  SET  UNSET  RANGE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestTransientFields::Manager behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ConfirmationRequestRepositoryForManager {
  /// GET SINGLE
  Future<ManagerStore> testTransientFieldsConfirmationRequestManagerGet(ConfirmationRequestStore owner, {String mask}) async {
    var queryCustomizer = TestTransientFieldsExtensionQueryCustomizerManager();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final managerResponse =
        await locator<JudoApiClient>().testTransientFieldsConfirmationRequestListManager(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createManagerStoreFromTestTransientFieldsManager(managerResponse);
  }

  /// CREATE
  Future<ManagerStore> testTransientFieldsConfirmationRequestManagerCreate(ConfirmationRequestStore owner, ManagerStore target) async {
    final managerForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestTransientFieldsManagerForCreateAndUpdateFromManagerStore(target);
    final managerResponse = await locator<JudoApiClient>()
        .testTransientFieldsConfirmationRequestCreateInstanceManager(owner.internal__signedIdentifier, managerForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createManagerStoreFromTestTransientFieldsManager(managerResponse);
  }

  /// VALIDATE CREATE
  Future<ManagerStore> testTransientFieldsConfirmationRequestManagerValidateForCreate(ConfirmationRequestStore owner, ManagerStore target) async {
    final managerForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestTransientFieldsManagerForCreateAndUpdateFromManagerStore(target);
    final managerResponse = await locator<JudoApiClient>()
        .testTransientFieldsConfirmationRequestValidateCreateInstanceManager(owner.internal__signedIdentifier, managerForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createManagerStoreFromTestTransientFieldsManager(managerResponse);
  }

  /// DELETE
  Future<void> testTransientFieldsConfirmationRequestManagerDelete(ConfirmationRequestStore owner, ManagerStore target) async {
    return await locator<ActorRepository>().testTransientFieldsManagerDelete(target);
  }

  /// UPDATE
  Future<ManagerStore> testTransientFieldsConfirmationRequestManagerUpdate(ConfirmationRequestStore owner, ManagerStore target) async {
    return await locator<ActorRepository>().testTransientFieldsManagerUpdate(target);
  }

  // Target relations
}
