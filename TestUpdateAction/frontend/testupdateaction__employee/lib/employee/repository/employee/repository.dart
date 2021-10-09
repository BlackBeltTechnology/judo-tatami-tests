//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryClassPath(#application.actor,#application.actor)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_access_point.dart.hbs
// Application: TestUpdateAction::Employee//
// 
//    Relation TestUpdateAction::Employee.contractForAction (TestUpdateAction::ContractForAction) behaviours:  LIST  REFRESH 
//    TransferObject: TestUpdateAction::ContractForAction behaviours:  REFRESH 
// 

part of employee.repository;

@lazySingleton
class EmployeeRepository with 
ContractForActionRepositoryForContractAggregation, 
ContractForActionRepositoryForContractReference, 
ContractForActionRepositoryForContracts2, 
ContractForActionRepositoryForPartners, 
EmployeeRepositoryForContractForAction ,  
ContractForActionRepository,
ContractInfoRepository,
PartnerInfoRepository
 {

}
