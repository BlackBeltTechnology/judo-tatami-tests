//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestTemplateRefactor::Actor
//
//   Class: TestTemplateRefactor::strange_packageName_shops::services::HairSalon behaviours:  REFRESH

part of actor.repository;

class StrangePackageNameShopsServicesHairSalonRepository {
  /// REFRESH (Reload with Signed ID)
  Future<StrangePackageNameShopsServicesHairSalonStore> testTemplateRefactorStrangePackageNameShopsServicesHairSalonGetByIdentifier(
      StrangePackageNameShopsServicesHairSalonStore target,
      {String mask}) async {
    var queryCustomizer = TestTemplateRefactorExtensionStrangePackageNameShopsServicesQueryCustomizerHairSalon();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final hairSalonResponse = await locator<JudoApiClient>()
        .testTemplateRefactorStrangePackageNameShopsServicesHairSalonRefreshInstanceTestTemplateRefactorStrangePackageNameShopsServicesHairSalon(
            target.internal__signedIdentifier,
            input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createStrangePackageNameShopsServicesHairSalonStoreFromTestTemplateRefactorStrangePackageNameShopsServicesHairSalon(
        hairSalonResponse);
  }
}
