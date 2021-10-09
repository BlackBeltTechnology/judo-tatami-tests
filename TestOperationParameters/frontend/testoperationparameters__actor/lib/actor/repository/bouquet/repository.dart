//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Class: TestOperationParameters::Bouquet behaviours:  REFRESH

part of actor.repository;

class BouquetRepository {
  /// REFRESH (Reload with Signed ID)
  Future<BouquetStore> testOperationParametersBouquetGetByIdentifier(BouquetStore target, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerBouquet();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final bouquetResponse = await locator<JudoApiClient>()
        .testOperationParametersDefaultTransferobjecttypesBouquetRefreshInstanceTestOperationParametersBouquet(target.internal__signedIdentifier,
            input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createBouquetStoreFromTestOperationParametersBouquet(bouquetResponse);
  }
}
