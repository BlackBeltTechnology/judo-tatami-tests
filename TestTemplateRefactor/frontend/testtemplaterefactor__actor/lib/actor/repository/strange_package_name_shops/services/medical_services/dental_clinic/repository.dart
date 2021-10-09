//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestTemplateRefactor::Actor
//
//   Class: TestTemplateRefactor::strange_packageName_shops::services::medicalServices::DentalClinic behaviours:  REFRESH

part of actor.repository;

class StrangePackageNameShopsServicesMedicalServicesDentalClinicRepository {
  /// REFRESH (Reload with Signed ID)
  Future<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore>
      testTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinicGetByIdentifier(
          StrangePackageNameShopsServicesMedicalServicesDentalClinicStore target,
          {String mask}) async {
    var queryCustomizer = TestTemplateRefactorExtensionStrangePackageNameShopsServicesMedicalServicesQueryCustomizerDentalClinic();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final dentalClinicResponse = await locator<JudoApiClient>()
        .testTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinicRefreshInstanceTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinic(
            target.internal__signedIdentifier,
            input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper
        .createStrangePackageNameShopsServicesMedicalServicesDentalClinicStoreFromTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinic(
            dentalClinicResponse);
  }
}
