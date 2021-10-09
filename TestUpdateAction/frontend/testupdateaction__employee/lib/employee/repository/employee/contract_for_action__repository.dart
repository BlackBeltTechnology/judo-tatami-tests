//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestUpdateAction::Employee
//
//   Relation: contractForAction
//   Relation owner: TestUpdateAction::Employee
//   Relation target: TestUpdateAction::ContractForAction
//   Access: true
//
//    Relation: TestUpdateAction::Employee.contractForAction (TestUpdateAction::ContractForAction) behaviours:  LIST  REFRESH 
//    TransferObject: TestUpdateAction::ContractForAction behaviours:  REFRESH 

part of employee.repository;

class EmployeeRepositoryForContractForAction {
            /// GET Collection (Access)
            Future<List<ContractForActionStore>> testUpdateActionEmployeeContractForActionList({ String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ContractForActionStore lastItem, bool reverse }) async {
                var queryCustomizer = TestUpdateActionExtensionQueryCustomizerContractForAction();
                var seek = TestUpdateActionExtensionSeekContractForAction();
            
                    var orderBy = TestUpdateActionExtensionOrderingTypeContractForAction();
            
                    // Sort Attributes
                    if (sortColumn != null) {
                        orderBy.attribute = TestUpdateActionExtensionOrderingTypeContractForActionAttributeEnum.values.firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);
            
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
                    seek.lastItem = EmployeeRepositoryStoreMapper.createTestUpdateActionOptionalTransferobjecttypesContractForAction(lastItem);
                    seek.reverse = reverse;
                }
            
                seek.limit = queryLimit ?? 5;
                queryCustomizer.seek = seek;
            
                if (mask != null) {
                    queryCustomizer.mask = mask;
                }
            
                List<dynamic> contractForActionListResponse = await locator<JudoApiClient>().testUpdateActionEmployeeListContractForAction(null, input: queryCustomizer.toJson());
                return contractForActionListResponse
                    .map<ContractForActionStore>(EmployeeRepositoryStoreMapper.createContractForActionStoreFromTestUpdateActionContractForAction)
                    .toList();
            }





  // Target relations
















}
