//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryClassPath(#application.actor,#application.actor)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_access_point.dart.hbs
// Application: TestTemplateRefactor::Actor//
//
//    Relation TestTemplateRefactor::Actor.dentists (TestTemplateRefactor::Dentist) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestTemplateRefactor::Dentist behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//
//    Relation TestTemplateRefactor::Actor.farmers (TestTemplateRefactor::Farmer) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestTemplateRefactor::Farmer behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//
//    Relation TestTemplateRefactor::Actor.hairDressers (TestTemplateRefactor::HairDresser) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestTemplateRefactor::HairDresser behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//
//    Relation TestTemplateRefactor::Actor.owners (TestTemplateRefactor::OwnerInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestTemplateRefactor::OwnerInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//

part of actor.repository;

@lazySingleton
class ActorRepository
    with
        ActorRepositoryForDentists,
        ActorRepositoryForFarmers,
        ActorRepositoryForHairDressers,
        ActorRepositoryForOwners,
        DentistRepositoryForShops,
        DentistRepositoryForShopsStrangeNameRelation,
        FarmerRepositoryForShops,
        HairDresserRepositoryForShops,
        OwnerInfoRepositoryForShops,
        DentistRepository,
        FarmerRepository,
        HairDresserRepository,
        OwnerInfoRepository,
        StrangePackageNameShopsGiftShopRepository,
        StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketRepository,
        StrangePackageNameShopsServicesHairSalonRepository,
        StrangePackageNameShopsServicesMedicalServicesDentalClinicRepository,
        StrangePackageNameShopsServicesMedicalServicesOrganicMarketRepository {}
