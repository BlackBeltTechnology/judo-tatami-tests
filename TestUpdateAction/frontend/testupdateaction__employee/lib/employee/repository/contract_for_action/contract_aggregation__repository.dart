//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestUpdateAction::Employee
//
//   Relation: contractAggregation
//   Relation owner: TestUpdateAction::ContractForAction
//   Relation target: TestUpdateAction::ContractInfo
//   Access: false
//
//    Relation: TestUpdateAction::ContractForAction.contractAggregation (TestUpdateAction::ContractInfo) behaviours:  LIST  REFRESH  UPDATE  VALIDATE_UPDATE 
//    TransferObject: TestUpdateAction::ContractInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE 

part of employee.repository;

class ContractForActionRepositoryForContractAggregation {
              /// GET SINGLE
              Future<ContractInfoStore> testUpdateActionContractForActionContractAggregationGet(ContractForActionStore owner, { String mask }) async {
                  var queryCustomizer = TestUpdateActionExtensionQueryCustomizerContractInfo();
                  if (mask != null) {
                      queryCustomizer.mask = mask;
                  }
              
                  final contractInfoResponse = await locator<JudoApiClient>().testUpdateActionContractForActionListContractAggregation(owner.internal__signedIdentifier, input: queryCustomizer.toJson());
                  return EmployeeRepositoryStoreMapper.createContractInfoStoreFromTestUpdateActionContractInfo(contractInfoResponse);
              }




          /// UPDATE
          Future<ContractInfoStore> testUpdateActionContractForActionContractAggregationUpdate(ContractForActionStore owner, ContractInfoStore target) async {
              return await locator<EmployeeRepository>().testUpdateActionContractInfoUpdate(target);
          }

  // Target relations
}
