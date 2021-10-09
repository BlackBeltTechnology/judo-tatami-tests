//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestUpdateAction::Employee
//
//   Class: TestUpdateAction::PartnerInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE 

part of employee.repository;

class PartnerInfoRepository {

    /// REFRESH (Reload with Signed ID)
    Future<PartnerInfoStore> testUpdateActionPartnerInfoGetByIdentifier(PartnerInfoStore target, {String mask}) async {
        var queryCustomizer = TestUpdateActionExtensionQueryCustomizerPartnerInfo();
        if (mask != null) {
            queryCustomizer.mask = mask;
        }
        final partnerInfoResponse = await locator<JudoApiClient>().testUpdateActionPartnerInfoRefreshInstanceTestUpdateActionPartnerInfo(target.internal__signedIdentifier, input: queryCustomizer.toJson());
        return EmployeeRepositoryStoreMapper.createPartnerInfoStoreFromTestUpdateActionPartnerInfo(partnerInfoResponse);
    }

    /// VALIDATE UPDATE
    Future<PartnerInfoStore> testUpdateActionPartnerInfoValidateForUpdate(PartnerInfoStore target) async {
        final partnerInfoRequest = EmployeeRepositoryStoreMapper.createTestUpdateActionPartnerInfoForCreateAndUpdateFromPartnerInfoStore(target);
        final partnerInfoResponse = await locator<JudoApiClient>().testUpdateActionPartnerInfoValidateUpdateInstanceTestUpdateActionPartnerInfo(target.internal__signedIdentifier, partnerInfoRequest);
        return EmployeeRepositoryStoreMapper.createPartnerInfoStoreFromTestUpdateActionPartnerInfo(partnerInfoResponse);
    }


    /// UPDATE
    Future<PartnerInfoStore> testUpdateActionPartnerInfoUpdate(PartnerInfoStore target) async {
        final partnerInfoRequest = EmployeeRepositoryStoreMapper.createTestUpdateActionPartnerInfoForCreateAndUpdateFromPartnerInfoStore(target);
        final partnerInfoResponse = await locator<JudoApiClient>().testUpdateActionPartnerInfoUpdateInstanceTestUpdateActionPartnerInfo(target.internal__signedIdentifier, partnerInfoRequest);
        return EmployeeRepositoryStoreMapper.createPartnerInfoStoreFromTestUpdateActionPartnerInfo(partnerInfoResponse);
    }


}
