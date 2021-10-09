//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Relation: gnome
//   Relation owner: TestOperationParameters::GardenInfo
//   Relation target: TestOperationParameters::GnomeInfo
//   Access: false
//
//    Relation: TestOperationParameters::GardenInfo.gnome (TestOperationParameters::GnomeInfo) behaviours:  LIST  REFRESH
//    TransferObject: TestOperationParameters::GnomeInfo behaviours:  REFRESH

part of actor.repository;

class GardenInfoRepositoryForGnome {
  /// GET SINGLE
  Future<GnomeInfoStore> testOperationParametersGardenInfoGnomeGet(GardenInfoStore owner, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerGnomeInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final gnomeInfoResponse =
        await locator<JudoApiClient>().testOperationParametersGardenInfoListGnome(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createGnomeInfoStoreFromTestOperationParametersGnomeInfo(gnomeInfoResponse);
  }

  // Target relations
}
