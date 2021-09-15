//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryClassPath(#application.actor,#application.actor)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_access_point.dart.hbs
// Application: TestTransientFields::Actor//
//
//    Relation TestTransientFields::Actor.campaigns (TestTransientFields::Campaign) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestTransientFields::Campaign behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//
//    Relation TestTransientFields::Actor.managers (TestTransientFields::Manager) behaviours:  LIST  REFRESH  DELETE
//    TransferObject: TestTransientFields::Manager behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//

part of actor.repository;

@lazySingleton
class ActorRepository
    with
        ActorRepositoryForCampaigns,
        ActorRepositoryForManagers,
        CampaignRepositoryForConfirmationRequests,
        CampaignRepositoryForFutureRequests,
        CampaignRepositoryForMessage,
        CampaignRepositoryForMessages,
        ConfirmationRequestRepositoryForFunding,
        ConfirmationRequestRepositoryForManager,
        MessageRepositoryForAllManagers,
        MessageRepositoryForAssistants,
        MessageRepositoryForManager,
        CampaignRepository,
        ConfirmationRequestRepository,
        FundingRepository,
        ManagerRepository,
        MessageRepository {}
