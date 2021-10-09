//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'mapper.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/repository_store_mapper.dart.hbs
// Application: TestUpdateAction::Employee

part of employee.repository;

class EmployeeRepositoryStoreMapper {

  // MAPPERS FOR ContractForAction
  static ContractForActionStore createContractForActionStoreFromTestUpdateActionContractForAction(dynamic contractForAction) {
    if (contractForAction == null) {
      return null;
    }
    var store = ContractForActionStore();
    mapTestUpdateActionContractForActionToContractForActionStore(contractForAction, store);
    return store;
  }

  static void mapTestUpdateActionContractForActionToContractForActionStore(dynamic contractForAction, ContractForActionStore store) {
    // Identifier
    store.internal__identifier = contractForAction['__identifier'];
    store.internal__signedIdentifier = contractForAction['__signedIdentifier'];
    store.internal__referenceIdentifier = contractForAction['__referenceId'];
    store.internal__updatable = contractForAction['__updateable'];
    store.internal__deletable = contractForAction['__deleteable'];

    // Attributes
            store.topic = contractForAction['topic'];
    // Relations
            if (contractForAction['contractAggregation'] != null) {
                    var contractAggregation = ContractInfoStore();
                    mapTestUpdateActionContractInfoToContractInfoStore(contractForAction['contractAggregation'], contractAggregation);
                    store.setContractAggregation(contractAggregation);
            }
            if (contractForAction['partners'] != null) {
                      store.partners.addAll(contractForAction['partners'].map<PartnerInfoStore>((partnerInfo) {
                        var store = PartnerInfoStore();
                        mapTestUpdateActionPartnerInfoToPartnerInfoStore(partnerInfo, store);
                        return store;
                      }).toList());
            }
  }

  static dynamic createTestUpdateActionContractForActionFromContractForActionStore(ContractForActionStore store) {
    if (store == null) {
      return null;
    }
    var contractForAction = {};
    mapContractForActionStoreToTestUpdateActionContractForAction(store, contractForAction);
    return contractForAction;
  }

  static void mapContractForActionStoreToTestUpdateActionContractForAction(ContractForActionStore store, dynamic contractForAction) {
        contractForAction['__identifier'] = store.internal__identifier;
        contractForAction['__signedIdentifier'] = store.internal__signedIdentifier;
        contractForAction['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
            contractForAction['topic'] = store.topic;
    // Relations

  }


  // For rangeable handling

  static dynamic createTestUpdateActionOptionalTransferobjecttypesContractForAction(ContractForActionStore store) {
    if (store == null) {
      return null;
    }
    var optionalContractForAction = {};
    optionalContractForAction['__identifier'] = store.internal__identifier;
    optionalContractForAction['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalContractForAction['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
                optionalContractForAction['topic'] = store.topic;

    // Relations
    return optionalContractForAction;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR ContractInfo
  static ContractInfoStore createContractInfoStoreFromTestUpdateActionContractInfo(dynamic contractInfo) {
    if (contractInfo == null) {
      return null;
    }
    var store = ContractInfoStore();
    mapTestUpdateActionContractInfoToContractInfoStore(contractInfo, store);
    return store;
  }

  static void mapTestUpdateActionContractInfoToContractInfoStore(dynamic contractInfo, ContractInfoStore store) {
    // Identifier
    store.internal__identifier = contractInfo['__identifier'];
    store.internal__signedIdentifier = contractInfo['__signedIdentifier'];
    store.internal__referenceIdentifier = contractInfo['__referenceId'];
    store.internal__updatable = contractInfo['__updateable'];
    store.internal__deletable = contractInfo['__deleteable'];

    // Attributes
            store.topic = contractInfo['topic'];
    // Relations
  }

  static dynamic createTestUpdateActionContractInfoFromContractInfoStore(ContractInfoStore store) {
    if (store == null) {
      return null;
    }
    var contractInfo = {};
    mapContractInfoStoreToTestUpdateActionContractInfo(store, contractInfo);
    return contractInfo;
  }

  static void mapContractInfoStoreToTestUpdateActionContractInfo(ContractInfoStore store, dynamic contractInfo) {
        contractInfo['__identifier'] = store.internal__identifier;
        contractInfo['__signedIdentifier'] = store.internal__signedIdentifier;
        contractInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
            contractInfo['topic'] = store.topic;
    // Relations

  }

          static dynamic createTestUpdateActionContractInfoForCreateAndUpdateFromContractInfoStore(ContractInfoStore store) {
            var contractInfo = {};
            mapContractInfoStoreToTestUpdateActionContractInfoForCreateAndUpdate(store, contractInfo);
            return contractInfo;
          }

          static void mapContractInfoStoreToTestUpdateActionContractInfoForCreateAndUpdate(ContractInfoStore store, dynamic contractInfo) {
            // Identifier
            contractInfo['__referenceId'] = store.internal__referenceIdentifier;
            contractInfo['__signedIdentifier'] = store.internal__signedIdentifier;

            // Attributes
                            contractInfo['topic'] = store.topic;
            // Relations
          }

  // For rangeable handling

  static dynamic createTestUpdateActionOptionalTransferobjecttypesContractInfo(ContractInfoStore store) {
    if (store == null) {
      return null;
    }
    var optionalContractInfo = {};
    optionalContractInfo['__identifier'] = store.internal__identifier;
    optionalContractInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalContractInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
                optionalContractInfo['topic'] = store.topic;

    // Relations
    return optionalContractInfo;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR PartnerInfo
  static PartnerInfoStore createPartnerInfoStoreFromTestUpdateActionPartnerInfo(dynamic partnerInfo) {
    if (partnerInfo == null) {
      return null;
    }
    var store = PartnerInfoStore();
    mapTestUpdateActionPartnerInfoToPartnerInfoStore(partnerInfo, store);
    return store;
  }

  static void mapTestUpdateActionPartnerInfoToPartnerInfoStore(dynamic partnerInfo, PartnerInfoStore store) {
    // Identifier
    store.internal__identifier = partnerInfo['__identifier'];
    store.internal__signedIdentifier = partnerInfo['__signedIdentifier'];
    store.internal__referenceIdentifier = partnerInfo['__referenceId'];
    store.internal__updatable = partnerInfo['__updateable'];
    store.internal__deletable = partnerInfo['__deleteable'];

    // Attributes
            store.name = partnerInfo['name'];
    // Relations
  }

  static dynamic createTestUpdateActionPartnerInfoFromPartnerInfoStore(PartnerInfoStore store) {
    if (store == null) {
      return null;
    }
    var partnerInfo = {};
    mapPartnerInfoStoreToTestUpdateActionPartnerInfo(store, partnerInfo);
    return partnerInfo;
  }

  static void mapPartnerInfoStoreToTestUpdateActionPartnerInfo(PartnerInfoStore store, dynamic partnerInfo) {
        partnerInfo['__identifier'] = store.internal__identifier;
        partnerInfo['__signedIdentifier'] = store.internal__signedIdentifier;
        partnerInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
            partnerInfo['name'] = store.name;
    // Relations

  }

          static dynamic createTestUpdateActionPartnerInfoForCreateAndUpdateFromPartnerInfoStore(PartnerInfoStore store) {
            var partnerInfo = {};
            mapPartnerInfoStoreToTestUpdateActionPartnerInfoForCreateAndUpdate(store, partnerInfo);
            return partnerInfo;
          }

          static void mapPartnerInfoStoreToTestUpdateActionPartnerInfoForCreateAndUpdate(PartnerInfoStore store, dynamic partnerInfo) {
            // Identifier
            partnerInfo['__referenceId'] = store.internal__referenceIdentifier;
            partnerInfo['__signedIdentifier'] = store.internal__signedIdentifier;

            // Attributes
                            partnerInfo['name'] = store.name;
            // Relations
          }

  // For rangeable handling

  static dynamic createTestUpdateActionOptionalTransferobjecttypesPartnerInfo(PartnerInfoStore store) {
    if (store == null) {
      return null;
    }
    var optionalPartnerInfo = {};
    optionalPartnerInfo['__identifier'] = store.internal__identifier;
    optionalPartnerInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalPartnerInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
                optionalPartnerInfo['name'] = store.name;

    // Relations
    return optionalPartnerInfo;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

}
