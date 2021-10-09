//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Relation: extraGnome
//   Relation owner: TestOperationParameters::GardenInfo
//   Relation target: TestOperationParameters::GnomeInfo
//   Access: false
//
//    Relation: TestOperationParameters::GardenInfo.extraGnome (TestOperationParameters::GnomeInfo) behaviours:  LIST  SET  UNSET  RANGE  REFRESH
//    TransferObject: TestOperationParameters::GnomeInfo behaviours:  REFRESH

part of actor.repository;

class GardenInfoRepositoryForExtraGnome {
  /// GET SINGLE
  Future<GnomeInfoStore> testOperationParametersGardenInfoExtraGnomeGet(GardenInfoStore owner, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerGnomeInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final gnomeInfoResponse =
        await locator<JudoApiClient>().testOperationParametersGardenInfoListExtraGnome(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createGnomeInfoStoreFromTestOperationParametersGnomeInfo(gnomeInfoResponse);
  }

  // Target relations
}
