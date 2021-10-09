//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestUpdateAction::Employee
//
//   Class: TestUpdateAction::ContractForAction behaviours:  REFRESH 

part of employee.repository;

class ContractForActionRepository {

    /// REFRESH (Reload with Signed ID)
    Future<ContractForActionStore> testUpdateActionContractForActionGetByIdentifier(ContractForActionStore target, {String mask}) async {
        var queryCustomizer = TestUpdateActionExtensionQueryCustomizerContractForAction();
        if (mask != null) {
            queryCustomizer.mask = mask;
        }
        final contractForActionResponse = await locator<JudoApiClient>().testUpdateActionContractForActionRefreshInstanceTestUpdateActionContractForAction(target.internal__signedIdentifier, input: queryCustomizer.toJson());
        return EmployeeRepositoryStoreMapper.createContractForActionStoreFromTestUpdateActionContractForAction(contractForActionResponse);
    }





















      /// OPERATION action
      Future<void> testUpdateActionContractForActionAction() async {
          
              return await locator<JudoApiClient>().testUpdateActionContractForActionAction(
              null, 
                  null
              );
      }

}
