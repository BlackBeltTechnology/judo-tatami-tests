//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Class: TestOperationParameters::Gnome behaviours:  REFRESH

part of actor.repository;

class GnomeRepository {
  /// REFRESH (Reload with Signed ID)
  Future<GnomeStore> testOperationParametersGnomeGetByIdentifier(GnomeStore target, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerGnome();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final gnomeResponse = await locator<JudoApiClient>().testOperationParametersDefaultTransferobjecttypesGnomeRefreshInstanceTestOperationParametersGnome(
        target.internal__signedIdentifier,
        input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createGnomeStoreFromTestOperationParametersGnome(gnomeResponse);
  }
}
