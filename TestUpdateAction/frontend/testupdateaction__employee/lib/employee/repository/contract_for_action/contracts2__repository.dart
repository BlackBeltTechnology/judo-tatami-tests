//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestUpdateAction::Employee
//
//   Relation: contracts2
//   Relation owner: TestUpdateAction::ContractForAction
//   Relation target: TestUpdateAction::ContractInfo
//   Access: false
//
//    Relation: TestUpdateAction::ContractForAction.contracts2 (TestUpdateAction::ContractInfo) behaviours:  LIST  REFRESH  UPDATE  VALIDATE_UPDATE 
//    TransferObject: TestUpdateAction::ContractInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE 

part of employee.repository;

class ContractForActionRepositoryForContracts2 {
            /// GET Collection
            Future<List<ContractInfoStore>> testUpdateActionContractForActionContracts2List(ContractForActionStore owner, { String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ContractInfoStore lastItem, bool reverse }) async {
                var queryCustomizer = TestUpdateActionExtensionQueryCustomizerContractInfo();
                var seek = TestUpdateActionExtensionSeekContractInfo();
            
                    var orderBy = TestUpdateActionExtensionOrderingTypeContractInfo();
            
                    // Sort Attributes
                    if (sortColumn != null) {
                        orderBy.attribute = TestUpdateActionExtensionOrderingTypeContractInfoAttributeEnum.values.firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);
            
                        if (orderBy.attribute != null) {
                            orderBy.descending = sortAscending == null ? false : !sortAscending;
                            queryCustomizer.orderBy = [orderBy];
                        }
                    }
            
                    if (filterStoreList != null && filterStoreList.isNotEmpty) {
                        filterStoreList.forEach((element) {
                            if (element.filterValue == null ) return;
            
                                    if (element.attributeName.uncapitalize() == 'topic') {
                                        var filter = repository_filters[filter_key.String](element);
                                        queryCustomizer.topic.add(filter);
                                    }
                        });
                    }
            
                if (reverse != null && lastItem != null) {
                    seek.lastItem = EmployeeRepositoryStoreMapper.createTestUpdateActionOptionalTransferobjecttypesContractInfo(lastItem);
                    seek.reverse = reverse;
                }
            
                seek.limit = queryLimit ?? 5;
                queryCustomizer.seek = seek;
            
                if (mask != null) {
                    queryCustomizer.mask = mask;
                }
            
                List<dynamic> contractInfoListResponse = await locator<JudoApiClient>().testUpdateActionContractForActionListContracts2(owner.internal__signedIdentifier, input : queryCustomizer.toJson());
                return contractInfoListResponse
                    .map<ContractInfoStore>(EmployeeRepositoryStoreMapper.createContractInfoStoreFromTestUpdateActionContractInfo)
                    .toList();
            }




          /// UPDATE
          Future<ContractInfoStore> testUpdateActionContractForActionContracts2Update(ContractForActionStore owner, ContractInfoStore target) async {
              return await locator<EmployeeRepository>().testUpdateActionContractInfoUpdate(target);
          }

  // Target relations
}
