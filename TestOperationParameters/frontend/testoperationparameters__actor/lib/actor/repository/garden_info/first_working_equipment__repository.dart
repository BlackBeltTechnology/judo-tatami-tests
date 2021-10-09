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
//   Relation owner: TestOperationParameters::GardenInfo
//   Relation target: TestOperationParameters::Equipment
//   Access: false
//
//    Relation: TestOperationParameters::GardenInfo.firstWorkingEquipment (TestOperationParameters::Equipment) behaviours:  LIST  REFRESH
//    TransferObject: TestOperationParameters::Equipment behaviours:  REFRESH

part of actor.repository;

class GardenInfoRepositoryForFirstWorkingEquipment {
  /// GET SINGLE
  Future<EquipmentStore> testOperationParametersGardenInfoFirstWorkingEquipmentGet(GardenInfoStore owner, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerEquipment();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final equipmentResponse = await locator<JudoApiClient>()
        .testOperationParametersGardenInfoListFirstWorkingEquipment(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createEquipmentStoreFromTestOperationParametersEquipment(equipmentResponse);
  }

  // Target relations
}
