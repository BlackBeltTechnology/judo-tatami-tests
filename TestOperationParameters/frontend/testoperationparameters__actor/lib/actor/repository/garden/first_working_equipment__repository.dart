//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Relation: firstWorkingEquipment
//   Relation owner: TestOperationParameters::Garden
//   Relation target: TestOperationParameters::Equipment
//   Access: false
//
//    Relation: TestOperationParameters::Garden.firstWorkingEquipment (TestOperationParameters::Equipment) behaviours:  LIST  REFRESH
//    TransferObject: TestOperationParameters::Equipment behaviours:  REFRESH

part of actor.repository;

class GardenRepositoryForFirstWorkingEquipment {
  /// GET SINGLE
  Future<EquipmentStore> testOperationParametersGardenFirstWorkingEquipmentGet(GardenStore owner, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerEquipment();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final equipmentResponse = await locator<JudoApiClient>()
        .testOperationParametersGardenListFirstWorkingEquipment(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createEquipmentStoreFromTestOperationParametersEquipment(equipmentResponse);
  }

  // Target relations
}
