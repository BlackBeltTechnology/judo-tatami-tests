//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestTransientFields::Actor
//
//   Class: TestTransientFields::Manager behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ManagerRepository {
  /// TEMPLATE (Default)
  Future<ManagerStore> testTransientFieldsManagerDefault() async {
    final response = await locator<JudoApiClient>().testTransientFieldsManagerGetTemplateManager();
    return ActorRepositoryStoreMapper.createManagerStoreFromTestTransientFieldsManager(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<ManagerStore> testTransientFieldsManagerGetByIdentifier(ManagerStore target, {String mask}) async {
    var queryCustomizer = TestTransientFieldsExtensionQueryCustomizerManager();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final managerResponse = await locator<JudoApiClient>()
        .testTransientFieldsManagerRefreshInstanceTestTransientFieldsManager(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createManagerStoreFromTestTransientFieldsManager(managerResponse);
  }

  /// VALIDATE UPDATE
  Future<ManagerStore> testTransientFieldsManagerValidateForUpdate(ManagerStore target) async {
    final managerRequest = ActorRepositoryStoreMapper.createTestTransientFieldsManagerForCreateAndUpdateFromManagerStore(target);
    final managerResponse = await locator<JudoApiClient>()
        .testTransientFieldsManagerValidateUpdateInstanceTestTransientFieldsManager(target.internal__signedIdentifier, managerRequest);
    return ActorRepositoryStoreMapper.createManagerStoreFromTestTransientFieldsManager(managerResponse);
  }

  /// DELETE
  Future<void> testTransientFieldsManagerDelete(ManagerStore target) async {
    return await locator<JudoApiClient>().testTransientFieldsManagerDeleteInstanceTestTransientFieldsManager(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<ManagerStore> testTransientFieldsManagerUpdate(ManagerStore target) async {
    final managerRequest = ActorRepositoryStoreMapper.createTestTransientFieldsManagerForCreateAndUpdateFromManagerStore(target);
    final managerResponse =
        await locator<JudoApiClient>().testTransientFieldsManagerUpdateInstanceTestTransientFieldsManager(target.internal__signedIdentifier, managerRequest);
    return ActorRepositoryStoreMapper.createManagerStoreFromTestTransientFieldsManager(managerResponse);
  }
}
