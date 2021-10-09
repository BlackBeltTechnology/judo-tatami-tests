//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestUpdateAction::Employee
//
//   Relation: partners
//   Relation owner: TestUpdateAction::ContractForAction
//   Relation target: TestUpdateAction::PartnerInfo
//   Access: false
//
//    Relation: TestUpdateAction::ContractForAction.partners (TestUpdateAction::PartnerInfo) behaviours:  LIST  REFRESH  UPDATE  VALIDATE_UPDATE 
//    TransferObject: TestUpdateAction::PartnerInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE 

part of employee.repository;

class ContractForActionRepositoryForPartners {
            /// GET Collection
            Future<List<PartnerInfoStore>> testUpdateActionContractForActionPartnersList(ContractForActionStore owner, { String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, PartnerInfoStore lastItem, bool reverse }) async {
                var queryCustomizer = TestUpdateActionExtensionQueryCustomizerPartnerInfo();
                var seek = TestUpdateActionExtensionSeekPartnerInfo();
            
                    var orderBy = TestUpdateActionExtensionOrderingTypePartnerInfo();
            
                    // Sort Attributes
                    if (sortColumn != null) {
                        orderBy.attribute = TestUpdateActionExtensionOrderingTypePartnerInfoAttributeEnum.values.firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);
            
                        if (orderBy.attribute != null) {
                            orderBy.descending = sortAscending == null ? false : !sortAscending;
                            queryCustomizer.orderBy = [orderBy];
                        }
                    }
            
                    if (filterStoreList != null && filterStoreList.isNotEmpty) {
                        filterStoreList.forEach((element) {
                            if (element.filterValue == null ) return;
            
                                    if (element.attributeName.uncapitalize() == 'name') {
                                        var filter = repository_filters[filter_key.String](element);
                                        queryCustomizer.name.add(filter);
                                    }
                        });
                    }
            
                if (reverse != null && lastItem != null) {
                    seek.lastItem = EmployeeRepositoryStoreMapper.createTestUpdateActionOptionalTransferobjecttypesPartnerInfo(lastItem);
                    seek.reverse = reverse;
                }
            
                seek.limit = queryLimit ?? 5;
                queryCustomizer.seek = seek;
            
                if (mask != null) {
                    queryCustomizer.mask = mask;
                }
            
                List<dynamic> partnerInfoListResponse = await locator<JudoApiClient>().testUpdateActionContractForActionListPartners(owner.internal__signedIdentifier, input : queryCustomizer.toJson());
                return partnerInfoListResponse
                    .map<PartnerInfoStore>(EmployeeRepositoryStoreMapper.createPartnerInfoStoreFromTestUpdateActionPartnerInfo)
                    .toList();
            }




          /// UPDATE
          Future<PartnerInfoStore> testUpdateActionContractForActionPartnersUpdate(ContractForActionStore owner, PartnerInfoStore target) async {
              return await locator<EmployeeRepository>().testUpdateActionPartnerInfoUpdate(target);
          }

  // Target relations
}
