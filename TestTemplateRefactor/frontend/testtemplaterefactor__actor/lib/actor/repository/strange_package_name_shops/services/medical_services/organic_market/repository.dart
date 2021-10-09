//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestTemplateRefactor::Actor
//
//   Class: TestTemplateRefactor::strange_packageName_shops::services::medicalServices::OrganicMarket behaviours:  REFRESH

part of actor.repository;

class StrangePackageNameShopsServicesMedicalServicesOrganicMarketRepository {
  /// REFRESH (Reload with Signed ID)
  Future<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore>
      testTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarketGetByIdentifier(
          StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore target,
          {String mask}) async {
    var queryCustomizer = TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerOrganicMarket();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final organicMarketResponse = await locator<JudoApiClient>()
        .testTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarketRefreshInstanceTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarket(
            target.internal__signedIdentifier,
            input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper
        .createStrangePackageNameShopsServicesMedicalServicesOrganicMarketStoreFromTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarket(
            organicMarketResponse);
  }
}
