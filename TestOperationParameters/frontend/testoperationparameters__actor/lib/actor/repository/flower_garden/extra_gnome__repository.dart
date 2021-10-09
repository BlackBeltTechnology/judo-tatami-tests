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
//   Relation owner: TestOperationParameters::FlowerGarden
//   Relation target: TestOperationParameters::Gnome
//   Access: false
//
//    Relation: TestOperationParameters::FlowerGarden.extraGnome (TestOperationParameters::Gnome) behaviours:  LIST  REFRESH
//    TransferObject: TestOperationParameters::Gnome behaviours:  REFRESH

part of actor.repository;

class FlowerGardenRepositoryForExtraGnome {
  /// GET SINGLE
  Future<GnomeStore> testOperationParametersFlowerGardenExtraGnomeGet(FlowerGardenStore owner, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerGnome();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final gnomeResponse =
        await locator<JudoApiClient>().testOperationParametersFlowerGardenListExtraGnome(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createGnomeStoreFromTestOperationParametersGnome(gnomeResponse);
  }

  // Target relations
}
