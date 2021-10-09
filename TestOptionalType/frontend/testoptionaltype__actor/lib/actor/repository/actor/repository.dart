//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryClassPath(#application.actor,#application.actor)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_access_point.dart.hbs
// Application: TestOptionalType::Actor//
//
//    Relation TestOptionalType::Actor.bankAccounts (TestOptionalType::BankAccountInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOptionalType::BankAccountInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//
//    Relation TestOptionalType::Actor.banks (TestOptionalType::BankInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOptionalType::BankInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//
//    Relation TestOptionalType::Actor.companies (TestOptionalType::CompanyInfo) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOptionalType::CompanyInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//
//    Relation TestOptionalType::Actor.eAccounts (TestOptionalType::BankAccount) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOptionalType::BankAccount behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//
//    Relation TestOptionalType::Actor.eBanks (TestOptionalType::Bank) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOptionalType::Bank behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//
//    Relation TestOptionalType::Actor.eCompanies (TestOptionalType::Company) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestOptionalType::Company behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE
//

part of actor.repository;

@lazySingleton
class ActorRepository
    with
        ActorRepositoryForBankAccounts,
        ActorRepositoryForBanks,
        ActorRepositoryForCompanies,
        ActorRepositoryForEAccounts,
        ActorRepositoryForEBanks,
        ActorRepositoryForECompanies,
        BankRepositoryForBankAccounts,
        BankAccountRepositoryForBank,
        BankAccountInfoRepositoryForBank,
        BankInfoRepositoryForBankAccounts,
        CompanyRepositoryForBankAccounts,
        CompanyRepositoryForMainBankAccount,
        CompanyInfoRepositoryForBankAccounts,
        CompanyInfoRepositoryForMainAccount,
        BankRepository,
        BankAccountRepository,
        BankAccountInfoRepository,
        BankInfoRepository,
        CompanyRepository,
        CompanyInfoRepository {}
