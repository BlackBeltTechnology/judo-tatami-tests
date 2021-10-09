//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Relation: oneDaisy
//   Relation owner: TestOperationParameters::GardenInfo
//   Relation target: TestOperationParameters::FlowerInfo
//   Access: false
//
//    Relation: TestOperationParameters::GardenInfo.oneDaisy (TestOperationParameters::FlowerInfo) behaviours:  LIST  REFRESH
//    TransferObject: TestOperationParameters::FlowerInfo behaviours:  REFRESH

part of actor.repository;

class GardenInfoRepositoryForOneDaisy {
  /// GET SINGLE
  Future<FlowerInfoStore> testOperationParametersGardenInfoOneDaisyGet(GardenInfoStore owner, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerFlowerInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final flowerInfoResponse =
        await locator<JudoApiClient>().testOperationParametersGardenInfoListOneDaisy(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createFlowerInfoStoreFromTestOperationParametersFlowerInfo(flowerInfoResponse);
  }

  // Target relations
}
