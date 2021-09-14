//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'mapper.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/repository_store_mapper.dart.hbs
// Application: TestTransientFields::Actor

part of actor.repository;

class ActorRepositoryStoreMapper {
  // MAPPERS FOR Campaign
  static CampaignStore createCampaignStoreFromTestTransientFieldsCampaign(dynamic campaign) {
    if (campaign == null) {
      return null;
    }
    var store = CampaignStore();
    mapTestTransientFieldsCampaignToCampaignStore(campaign, store);
    return store;
  }

  static void mapTestTransientFieldsCampaignToCampaignStore(dynamic campaign, CampaignStore store) {
    // Identifier
    store.internal__identifier = campaign['__identifier'];
    store.internal__signedIdentifier = campaign['__signedIdentifier'];
    store.internal__referenceIdentifier = campaign['__referenceId'];
    store.internal__updatable = campaign['__updateable'];
    store.internal__deletable = campaign['__deleteable'];

    // Attributes
    store.description = campaign['description'];
    store.finishDate = campaign['finishDate'] != null ? DateTime.tryParse(campaign['finishDate']) : null;
    store.startDate = campaign['startDate'] != null ? DateTime.tryParse(campaign['startDate']) : null;
    store.title = campaign['title'];
    // Relations
    if (campaign['confirmationRequests'] != null) {
      store.confirmationRequests.addAll(campaign['confirmationRequests'].map<ConfirmationRequestStore>((confirmationRequest) {
        var store = ConfirmationRequestStore();
        mapTestTransientFieldsConfirmationRequestToConfirmationRequestStore(confirmationRequest, store);
        return store;
      }).toList());
    }
    if (campaign['futureRequests'] != null) {
      store.futureRequests.addAll(campaign['futureRequests'].map<ConfirmationRequestStore>((confirmationRequest) {
        var store = ConfirmationRequestStore();
        mapTestTransientFieldsConfirmationRequestToConfirmationRequestStore(confirmationRequest, store);
        return store;
      }).toList());
    }
    if (campaign['message'] != null) {
      var message = MessageStore();
      mapTestTransientFieldsMessageToMessageStore(campaign['message'], message);
      store.setMessage(message);
    }
    if (campaign['messages'] != null) {
      store.messages.addAll(campaign['messages'].map<MessageStore>((message) {
        var store = MessageStore();
        mapTestTransientFieldsMessageToMessageStore(message, store);
        return store;
      }).toList());
    }
  }

  static dynamic createTestTransientFieldsCampaignFromCampaignStore(CampaignStore store) {
    if (store == null) {
      return null;
    }
    var campaign = {};
    mapCampaignStoreToTestTransientFieldsCampaign(store, campaign);
    return campaign;
  }

  static void mapCampaignStoreToTestTransientFieldsCampaign(CampaignStore store, dynamic campaign) {
    campaign['__identifier'] = store.internal__identifier;
    campaign['__signedIdentifier'] = store.internal__signedIdentifier;
    campaign['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    campaign['description'] = store.description;
    if (store.finishDate != null) {
      campaign['finishDate'] = store.finishDate.toIso8601String().substring(0, 10);
    }
    if (store.startDate != null) {
      campaign['startDate'] = store.startDate.toIso8601String().substring(0, 10);
    }
    campaign['title'] = store.title;
    // Relations
    if (store.confirmationRequests != null) {
      campaign['confirmationRequests'] =
          store.confirmationRequests.map<dynamic>(createTestTransientFieldsConfirmationRequestFromConfirmationRequestStore).toList();
    }
    if (store.message != null) {
      campaign['message'] = createTestTransientFieldsMessageFromMessageStore(store.message);
    }
    if (store.messages != null) {
      campaign['messages'] = store.messages.map<dynamic>(createTestTransientFieldsMessageFromMessageStore).toList();
    }
  }

  static dynamic createTestTransientFieldsCampaignForCreateAndUpdateFromCampaignStore(CampaignStore store) {
    var campaign = {};
    mapCampaignStoreToTestTransientFieldsCampaignForCreateAndUpdate(store, campaign);
    return campaign;
  }

  static void mapCampaignStoreToTestTransientFieldsCampaignForCreateAndUpdate(CampaignStore store, dynamic campaign) {
    // Identifier
    campaign['__referenceId'] = store.internal__referenceIdentifier;
    campaign['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    if (store.finishDate != null) {
      campaign['finishDate'] = store.finishDate.toIso8601String().substring(0, 10);
    }
    if (store.startDate != null) {
      campaign['startDate'] = store.startDate.toIso8601String().substring(0, 10);
    }
    campaign['title'] = store.title;
    // Relations
  }

  // For rangeable handling
  static dynamic createTestTransientFieldsExtensionGetRangeInputCampaignConfirmationRequestsFromCampaignStore(CampaignStore store) {
    if (store == null) {
      return null;
    }
    var campaign = {};
    mapCampaignStoreToTestTransientFieldsExtensionGetRangeInputCampaignConfirmationRequests(campaign, store);
    return campaign;
  }

  static void mapCampaignStoreToTestTransientFieldsExtensionGetRangeInputCampaignConfirmationRequests(dynamic campaign, CampaignStore store) {
    var optionalCampaign = createTestTransientFieldsOptionalTransferobjecttypesCampaign(store);

    campaign['owner'] = optionalCampaign;
  }

  static dynamic createTestTransientFieldsOptionalTransferobjecttypesCampaign(CampaignStore store) {
    if (store == null) {
      return null;
    }
    var optionalCampaign = {};
    optionalCampaign['__identifier'] = store.internal__identifier;
    optionalCampaign['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalCampaign['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalCampaign['description'] = store.description;
    if (store.finishDate != null) {
      optionalCampaign['finishDate'] = store.finishDate.toIso8601String().substring(0, 10);
    }
    if (store.startDate != null) {
      optionalCampaign['startDate'] = store.startDate.toIso8601String().substring(0, 10);
    }
    optionalCampaign['title'] = store.title;

    // Relations
    if (store.confirmationRequests != null) {
      optionalCampaign['confirmationRequests'] =
          store.confirmationRequests.map<dynamic>(createTestTransientFieldsOptionalTransferobjecttypesConfirmationRequest).toList();
    }
    if (store.message != null) {
      optionalCampaign['message'] = createTestTransientFieldsOptionalTransferobjecttypesMessage(store.message);
    }
    if (store.messages != null) {
      optionalCampaign['messages'] = store.messages.map<dynamic>(createTestTransientFieldsOptionalTransferobjecttypesMessage).toList();
    }
    return optionalCampaign;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR ConfirmationRequest
  static ConfirmationRequestStore createConfirmationRequestStoreFromTestTransientFieldsConfirmationRequest(dynamic confirmationRequest) {
    if (confirmationRequest == null) {
      return null;
    }
    var store = ConfirmationRequestStore();
    mapTestTransientFieldsConfirmationRequestToConfirmationRequestStore(confirmationRequest, store);
    return store;
  }

  static void mapTestTransientFieldsConfirmationRequestToConfirmationRequestStore(dynamic confirmationRequest, ConfirmationRequestStore store) {
    // Identifier
    store.internal__identifier = confirmationRequest['__identifier'];
    store.internal__signedIdentifier = confirmationRequest['__signedIdentifier'];
    store.internal__referenceIdentifier = confirmationRequest['__referenceId'];
    store.internal__updatable = confirmationRequest['__updateable'];
    store.internal__deletable = confirmationRequest['__deleteable'];

    // Attributes
    store.comment = confirmationRequest['comment'];
    store.effectiveDate = confirmationRequest['effectiveDate'] != null ? DateTime.tryParse(confirmationRequest['effectiveDate']) : null;
    // Relations
    if (confirmationRequest['funding'] != null) {
      var funding = FundingStore();
      mapTestTransientFieldsFundingToFundingStore(confirmationRequest['funding'], funding);
      store.setFunding(funding);
    }
    if (confirmationRequest['manager'] != null) {
      var manager = ManagerStore();
      mapTestTransientFieldsManagerToManagerStore(confirmationRequest['manager'], manager);
      store.setManager(manager);
    }
  }

  static dynamic createTestTransientFieldsConfirmationRequestFromConfirmationRequestStore(ConfirmationRequestStore store) {
    if (store == null) {
      return null;
    }
    var confirmationRequest = {};
    mapConfirmationRequestStoreToTestTransientFieldsConfirmationRequest(store, confirmationRequest);
    return confirmationRequest;
  }

  static void mapConfirmationRequestStoreToTestTransientFieldsConfirmationRequest(ConfirmationRequestStore store, dynamic confirmationRequest) {
    confirmationRequest['__identifier'] = store.internal__identifier;
    confirmationRequest['__signedIdentifier'] = store.internal__signedIdentifier;
    confirmationRequest['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    confirmationRequest['comment'] = store.comment;
    if (store.effectiveDate != null) {
      confirmationRequest['effectiveDate'] = store.effectiveDate.toIso8601String().substring(0, 10);
    }
    // Relations
    if (store.funding != null) {
      confirmationRequest['funding'] = createTestTransientFieldsFundingFromFundingStore(store.funding);
    }
    if (store.manager != null) {
      confirmationRequest['manager'] = createTestTransientFieldsManagerFromManagerStore(store.manager);
    }
  }

  static dynamic createTestTransientFieldsConfirmationRequestForCreateAndUpdateFromConfirmationRequestStore(ConfirmationRequestStore store) {
    var confirmationRequest = {};
    mapConfirmationRequestStoreToTestTransientFieldsConfirmationRequestForCreateAndUpdate(store, confirmationRequest);
    return confirmationRequest;
  }

  static void mapConfirmationRequestStoreToTestTransientFieldsConfirmationRequestForCreateAndUpdate(
      ConfirmationRequestStore store, dynamic confirmationRequest) {
    // Identifier
    confirmationRequest['__referenceId'] = store.internal__referenceIdentifier;
    confirmationRequest['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    if (store.effectiveDate != null) {
      confirmationRequest['effectiveDate'] = store.effectiveDate.toIso8601String().substring(0, 10);
    }
    // Relations
    if (store.manager != null) {
      confirmationRequest['manager'] = createTestTransientFieldsOptionalTransferobjecttypesManager(store.manager);
    }
  }

  // For rangeable handling
  static dynamic createTestTransientFieldsExtensionGetRangeInputConfirmationRequestManagerFromConfirmationRequestStore(ConfirmationRequestStore store) {
    if (store == null) {
      return null;
    }
    var confirmationRequest = {};
    mapConfirmationRequestStoreToTestTransientFieldsExtensionGetRangeInputConfirmationRequestManager(confirmationRequest, store);
    return confirmationRequest;
  }

  static void mapConfirmationRequestStoreToTestTransientFieldsExtensionGetRangeInputConfirmationRequestManager(
      dynamic confirmationRequest, ConfirmationRequestStore store) {
    var optionalConfirmationRequest = createTestTransientFieldsOptionalTransferobjecttypesConfirmationRequest(store);

    confirmationRequest['owner'] = optionalConfirmationRequest;
  }

  static dynamic createTestTransientFieldsOptionalTransferobjecttypesConfirmationRequest(ConfirmationRequestStore store) {
    if (store == null) {
      return null;
    }
    var optionalConfirmationRequest = {};
    optionalConfirmationRequest['__identifier'] = store.internal__identifier;
    optionalConfirmationRequest['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalConfirmationRequest['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalConfirmationRequest['comment'] = store.comment;
    if (store.effectiveDate != null) {
      optionalConfirmationRequest['effectiveDate'] = store.effectiveDate.toIso8601String().substring(0, 10);
    }

    // Relations
    if (store.funding != null) {
      optionalConfirmationRequest['funding'] = createTestTransientFieldsOptionalTransferobjecttypesFunding(store.funding);
    }
    if (store.manager != null) {
      optionalConfirmationRequest['manager'] = createTestTransientFieldsOptionalTransferobjecttypesManager(store.manager);
    }
    return optionalConfirmationRequest;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR Funding
  static FundingStore createFundingStoreFromTestTransientFieldsFunding(dynamic funding) {
    if (funding == null) {
      return null;
    }
    var store = FundingStore();
    mapTestTransientFieldsFundingToFundingStore(funding, store);
    return store;
  }

  static void mapTestTransientFieldsFundingToFundingStore(dynamic funding, FundingStore store) {
    // Identifier
    // Attributes
    store.amount = funding['amount'];
    store.source_ = funding['source_'];
    // Relations
  }

  static dynamic createTestTransientFieldsFundingFromFundingStore(FundingStore store) {
    if (store == null) {
      return null;
    }
    var funding = {};
    mapFundingStoreToTestTransientFieldsFunding(store, funding);
    return funding;
  }

  static void mapFundingStoreToTestTransientFieldsFunding(FundingStore store, dynamic funding) {
    // Attributes
    funding['amount'] = store.amount;
    funding['source_'] = store.source_;
    // Relations
  }

  // For rangeable handling

  static dynamic createTestTransientFieldsOptionalTransferobjecttypesFunding(FundingStore store) {
    if (store == null) {
      return null;
    }
    var optionalFunding = {};
    // Attributes
    optionalFunding['amount'] = store.amount;
    optionalFunding['source_'] = store.source_;

    // Relations
    return optionalFunding;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR Manager
  static ManagerStore createManagerStoreFromTestTransientFieldsManager(dynamic manager) {
    if (manager == null) {
      return null;
    }
    var store = ManagerStore();
    mapTestTransientFieldsManagerToManagerStore(manager, store);
    return store;
  }

  static void mapTestTransientFieldsManagerToManagerStore(dynamic manager, ManagerStore store) {
    // Identifier
    store.internal__identifier = manager['__identifier'];
    store.internal__signedIdentifier = manager['__signedIdentifier'];
    store.internal__referenceIdentifier = manager['__referenceId'];
    store.internal__updatable = manager['__updateable'];
    store.internal__deletable = manager['__deleteable'];

    // Attributes
    store.email = manager['email'];
    store.name = manager['name'];
    // Relations
  }

  static dynamic createTestTransientFieldsManagerFromManagerStore(ManagerStore store) {
    if (store == null) {
      return null;
    }
    var manager = {};
    mapManagerStoreToTestTransientFieldsManager(store, manager);
    return manager;
  }

  static void mapManagerStoreToTestTransientFieldsManager(ManagerStore store, dynamic manager) {
    manager['__identifier'] = store.internal__identifier;
    manager['__signedIdentifier'] = store.internal__signedIdentifier;
    manager['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    manager['email'] = store.email;
    manager['name'] = store.name;
    // Relations
  }

  static dynamic createTestTransientFieldsManagerForCreateAndUpdateFromManagerStore(ManagerStore store) {
    var manager = {};
    mapManagerStoreToTestTransientFieldsManagerForCreateAndUpdate(store, manager);
    return manager;
  }

  static void mapManagerStoreToTestTransientFieldsManagerForCreateAndUpdate(ManagerStore store, dynamic manager) {
    // Identifier
    manager['__referenceId'] = store.internal__referenceIdentifier;
    manager['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    manager['email'] = store.email;
    manager['name'] = store.name;
    // Relations
  }

  // For rangeable handling

  static dynamic createTestTransientFieldsOptionalTransferobjecttypesManager(ManagerStore store) {
    if (store == null) {
      return null;
    }
    var optionalManager = {};
    optionalManager['__identifier'] = store.internal__identifier;
    optionalManager['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalManager['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalManager['email'] = store.email;
    optionalManager['name'] = store.name;

    // Relations
    return optionalManager;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR Message
  static MessageStore createMessageStoreFromTestTransientFieldsMessage(dynamic message) {
    if (message == null) {
      return null;
    }
    var store = MessageStore();
    mapTestTransientFieldsMessageToMessageStore(message, store);
    return store;
  }

  static void mapTestTransientFieldsMessageToMessageStore(dynamic message, MessageStore store) {
    // Identifier
    // Attributes
    store.costs = message['costs'];
    store.effectiveDate = message['effectiveDate'] != null ? DateTime.tryParse(message['effectiveDate']) : null;
    store.message = message['message'];
    store.numberOfUsers = message['numberOfUsers'];
    // Relations
    if (message['allManagers'] != null) {
      store.allManagers.addAll(message['allManagers'].map<ManagerStore>((manager) {
        var store = ManagerStore();
        mapTestTransientFieldsManagerToManagerStore(manager, store);
        return store;
      }).toList());
    }
    if (message['assistants'] != null) {
      store.assistants.addAll(message['assistants'].map<ManagerStore>((manager) {
        var store = ManagerStore();
        mapTestTransientFieldsManagerToManagerStore(manager, store);
        return store;
      }).toList());
    }
    if (message['manager'] != null) {
      var manager = ManagerStore();
      mapTestTransientFieldsManagerToManagerStore(message['manager'], manager);
      store.setManager(manager);
    }
  }

  static dynamic createTestTransientFieldsMessageFromMessageStore(MessageStore store) {
    if (store == null) {
      return null;
    }
    var message = {};
    mapMessageStoreToTestTransientFieldsMessage(store, message);
    return message;
  }

  static void mapMessageStoreToTestTransientFieldsMessage(MessageStore store, dynamic message) {
    // Attributes
    message['costs'] = store.costs;
    if (store.effectiveDate != null) {
      message['effectiveDate'] = store.effectiveDate.toIso8601String().substring(0, 10);
    }
    message['message'] = store.message;
    message['numberOfUsers'] = store.numberOfUsers;
    // Relations
    if (store.assistants != null) {
      message['assistants'] = store.assistants.map<dynamic>(createTestTransientFieldsManagerFromManagerStore).toList();
    }
    if (store.manager != null) {
      message['manager'] = createTestTransientFieldsManagerFromManagerStore(store.manager);
    }
  }

  // For rangeable handling
  static dynamic createTestTransientFieldsExtensionGetRangeInputMessageAssistantsFromMessageStore(MessageStore store) {
    if (store == null) {
      return null;
    }
    var message = {};
    mapMessageStoreToTestTransientFieldsExtensionGetRangeInputMessageAssistants(message, store);
    return message;
  }

  static void mapMessageStoreToTestTransientFieldsExtensionGetRangeInputMessageAssistants(dynamic message, MessageStore store) {
    var optionalMessage = createTestTransientFieldsOptionalTransferobjecttypesMessage(store);

    message['owner'] = optionalMessage;
  }

  static dynamic createTestTransientFieldsExtensionGetRangeInputMessageManagerFromMessageStore(MessageStore store) {
    if (store == null) {
      return null;
    }
    var message = {};
    mapMessageStoreToTestTransientFieldsExtensionGetRangeInputMessageManager(message, store);
    return message;
  }

  static void mapMessageStoreToTestTransientFieldsExtensionGetRangeInputMessageManager(dynamic message, MessageStore store) {
    var optionalMessage = createTestTransientFieldsOptionalTransferobjecttypesMessage(store);

    message['owner'] = optionalMessage;
  }

  static dynamic createTestTransientFieldsOptionalTransferobjecttypesMessage(MessageStore store) {
    if (store == null) {
      return null;
    }
    var optionalMessage = {};
    // Attributes
    optionalMessage['costs'] = store.costs;
    if (store.effectiveDate != null) {
      optionalMessage['effectiveDate'] = store.effectiveDate.toIso8601String().substring(0, 10);
    }
    optionalMessage['message'] = store.message;
    optionalMessage['numberOfUsers'] = store.numberOfUsers;

    // Relations
    if (store.assistants != null) {
      optionalMessage['assistants'] = store.assistants.map<dynamic>(createTestTransientFieldsOptionalTransferobjecttypesManager).toList();
    }
    if (store.manager != null) {
      optionalMessage['manager'] = createTestTransientFieldsOptionalTransferobjecttypesManager(store.manager);
    }
    return optionalMessage;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

}
