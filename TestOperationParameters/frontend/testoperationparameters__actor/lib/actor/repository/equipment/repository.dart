//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Class: TestOperationParameters::Equipment behaviours:  REFRESH

part of actor.repository;

class EquipmentRepository {
  /// REFRESH (Reload with Signed ID)
  Future<EquipmentStore> testOperationParametersEquipmentGetByIdentifier(EquipmentStore target, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerEquipment();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final equipmentResponse = await locator<JudoApiClient>()
        .testOperationParametersDefaultTransferobjecttypesEquipmentRefreshInstanceTestOperationParametersEquipment(target.internal__signedIdentifier,
            input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createEquipmentStoreFromTestOperationParametersEquipment(equipmentResponse);
  }
}
