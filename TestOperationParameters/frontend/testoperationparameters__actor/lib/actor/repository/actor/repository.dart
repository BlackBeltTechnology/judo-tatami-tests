//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryClassPath(#application.actor,#application.actor)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_access_point.dart.hbs
// Application: TestOperationParameters::Actor//
//
//    Relation TestOperationParameters::Actor.florists (TestOperationParameters::FloristInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOperationParameters::FloristInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//
//    Relation TestOperationParameters::Actor.gardeners (TestOperationParameters::GardenerInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOperationParameters::GardenerInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//
//    Relation TestOperationParameters::Actor.gardens (TestOperationParameters::GardenInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOperationParameters::GardenInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//

part of actor.repository;

@lazySingleton
class ActorRepository
    with
        ActorRepositoryForFlorists,
        ActorRepositoryForGardeners,
        ActorRepositoryForGardens,
        BouquetRepositoryForDecoration,
        BouquetRepositoryForFlowers,
        BouquetRepositoryForOrigin,
        BouquetRepositoryForRedFlowers,
        BouquetPlanRepositoryForFlowers,
        BouquetPlanRepositoryForRoses,
        FlowerGardenRepositoryForEquipment,
        FlowerGardenRepositoryForExtraGnome,
        FlowerGardenRepositoryForFlowers,
        FlowerGardenRepositoryForGnome,
        FlowerGardenRepositoryForLawn,
        FlowerGardenRepositoryForRedFlowers,
        GardenRepositoryForEquipment,
        GardenRepositoryForExtraGnome,
        GardenRepositoryForFirstWorkingEquipment,
        GardenRepositoryForFlowers,
        GardenRepositoryForGnome,
        GardenRepositoryForLawn,
        GardenRepositoryForRedFlowers,
        GardenRepositoryForWorkingEquipment,
        GardenInfoRepositoryForDaisies,
        GardenInfoRepositoryForDelicateFlowers,
        GardenInfoRepositoryForEquipment,
        GardenInfoRepositoryForExtraGnome,
        GardenInfoRepositoryForFirstWorkingEquipment,
        GardenInfoRepositoryForFlowers,
        GardenInfoRepositoryForGnome,
        GardenInfoRepositoryForLawn,
        GardenInfoRepositoryForOneDaisy,
        GardenInfoRepositoryForRedFlowers,
        GardenInfoRepositoryForWelcomeFlower,
        GardenInfoRepositoryForWorkingEquipment,
        GardenPlanRepositoryForAllFlowers,
        GardenPlanRepositoryForAnyGnome,
        GardenPlanRepositoryForFlowers,
        GardenPlanRepositoryForGnome,
        LawnRepositoryForExtraGnome,
        LawnRepositoryForFlowers,
        LawnRepositoryForGnome,
        LawnRepositoryForNeighbours,
        LawnRepositoryForRedFlowers,
        BouquetRepository,
        BouquetPlanRepository,
        DecorationRepository,
        EquipmentRepository,
        FloristInfoRepository,
        FlowerRepository,
        FlowerGardenRepository,
        FlowerInfoRepository,
        GardenRepository,
        GardenInfoRepository,
        GardenPlanRepository,
        GardenerInfoRepository,
        GnomeRepository,
        GnomeInfoRepository,
        LawnRepository {}
