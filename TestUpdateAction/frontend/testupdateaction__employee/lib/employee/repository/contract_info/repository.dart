//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestUpdateAction::Employee
//
//   Class: TestUpdateAction::ContractInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE 

part of employee.repository;

class ContractInfoRepository {

    /// REFRESH (Reload with Signed ID)
    Future<ContractInfoStore> testUpdateActionContractInfoGetByIdentifier(ContractInfoStore target, {String mask}) async {
        var queryCustomizer = TestUpdateActionExtensionQueryCustomizerContractInfo();
        if (mask != null) {
            queryCustomizer.mask = mask;
        }
        final contractInfoResponse = await locator<JudoApiClient>().testUpdateActionContractInfoRefreshInstanceTestUpdateActionContractInfo(target.internal__signedIdentifier, input: queryCustomizer.toJson());
        return EmployeeRepositoryStoreMapper.createContractInfoStoreFromTestUpdateActionContractInfo(contractInfoResponse);
    }

    /// VALIDATE UPDATE
    Future<ContractInfoStore> testUpdateActionContractInfoValidateForUpdate(ContractInfoStore target) async {
        final contractInfoRequest = EmployeeRepositoryStoreMapper.createTestUpdateActionContractInfoForCreateAndUpdateFromContractInfoStore(target);
        final contractInfoResponse = await locator<JudoApiClient>().testUpdateActionContractInfoValidateUpdateInstanceTestUpdateActionContractInfo(target.internal__signedIdentifier, contractInfoRequest);
        return EmployeeRepositoryStoreMapper.createContractInfoStoreFromTestUpdateActionContractInfo(contractInfoResponse);
    }


    /// UPDATE
    Future<ContractInfoStore> testUpdateActionContractInfoUpdate(ContractInfoStore target) async {
        final contractInfoRequest = EmployeeRepositoryStoreMapper.createTestUpdateActionContractInfoForCreateAndUpdateFromContractInfoStore(target);
        final contractInfoResponse = await locator<JudoApiClient>().testUpdateActionContractInfoUpdateInstanceTestUpdateActionContractInfo(target.internal__signedIdentifier, contractInfoRequest);
        return EmployeeRepositoryStoreMapper.createContractInfoStoreFromTestUpdateActionContractInfo(contractInfoResponse);
    }


}
