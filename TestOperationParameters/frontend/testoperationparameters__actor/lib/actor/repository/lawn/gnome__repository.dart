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
//   Relation owner: TestOperationParameters::Lawn
//   Relation target: TestOperationParameters::Gnome
//   Access: false
//
//    Relation: TestOperationParameters::Lawn.gnome (TestOperationParameters::Gnome) behaviours:  LIST  REFRESH
//    TransferObject: TestOperationParameters::Gnome behaviours:  REFRESH

part of actor.repository;

class LawnRepositoryForGnome {
  /// GET SINGLE
  Future<GnomeStore> testOperationParametersLawnGnomeGet(LawnStore owner, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerGnome();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    final gnomeResponse =
        await locator<JudoApiClient>().testOperationParametersLawnListGnome(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createGnomeStoreFromTestOperationParametersGnome(gnomeResponse);
  }

  // Target relations
}
