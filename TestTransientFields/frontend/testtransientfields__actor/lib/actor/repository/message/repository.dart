//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestTransientFields::Actor
//
//   Class: TestTransientFields::Message behaviours:  TEMPLATE

part of actor.repository;

class MessageRepository {
  /// TEMPLATE (Default)
  Future<MessageStore> testTransientFieldsMessageDefault() async {
    final response = await locator<JudoApiClient>().testTransientFieldsMessageGetTemplateMessage();
    return ActorRepositoryStoreMapper.createMessageStoreFromTestTransientFieldsMessage(response);
  }

  /// GET CREATE RANGE FOR assistants
  Future<List<ManagerStore>> testTransientFieldsMessageRangeOfAssistantsToCreate(MessageStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ManagerStore lastItem, bool reverse}) async {
    var messageRequest = ActorRepositoryStoreMapper.createTestTransientFieldsExtensionGetRangeInputMessageAssistantsFromMessageStore(target);
    var queryCustomizer = TestTransientFieldsExtensionQueryCustomizerManager();
    var seek = TestTransientFieldsExtensionSeekManager();

    var orderBy = TestTransientFieldsExtensionOrderingTypeManager();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'email') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.email.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'name') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.name.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestTransientFieldsOptionalTransferobjecttypesManager(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    messageRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> managerListResponse = await locator<JudoApiClient>().testTransientFieldsMessageGetRangeReferenceAssistants(input: messageRequest);

    return managerListResponse.map<ManagerStore>(ActorRepositoryStoreMapper.createManagerStoreFromTestTransientFieldsManager).toList();
  }

  /// GET UPDATE RANGE FOR assistants
  Future<List<ManagerStore>> testTransientFieldsMessageRangeOfAssistantsToUpdate(MessageStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ManagerStore lastItem, bool reverse}) async {
    var messageRequest = ActorRepositoryStoreMapper.createTestTransientFieldsExtensionGetRangeInputMessageAssistantsFromMessageStore(target);
    var queryCustomizer = TestTransientFieldsExtensionQueryCustomizerManager();
    var seek = TestTransientFieldsExtensionSeekManager();

    var orderBy = TestTransientFieldsExtensionOrderingTypeManager();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'email') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.email.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'name') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.name.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestTransientFieldsOptionalTransferobjecttypesManager(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    messageRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> managerListResponse = await locator<JudoApiClient>().testTransientFieldsMessageGetRangeReferenceAssistants(input: messageRequest);

    return managerListResponse.map<ManagerStore>(ActorRepositoryStoreMapper.createManagerStoreFromTestTransientFieldsManager).toList();
  }

  /// GET CREATE RANGE FOR manager
  Future<List<ManagerStore>> testTransientFieldsMessageRangeOfManagerToCreate(MessageStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ManagerStore lastItem, bool reverse}) async {
    var messageRequest = ActorRepositoryStoreMapper.createTestTransientFieldsExtensionGetRangeInputMessageManagerFromMessageStore(target);
    var queryCustomizer = TestTransientFieldsExtensionQueryCustomizerManager();
    var seek = TestTransientFieldsExtensionSeekManager();

    var orderBy = TestTransientFieldsExtensionOrderingTypeManager();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'email') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.email.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'name') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.name.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestTransientFieldsOptionalTransferobjecttypesManager(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    messageRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> managerListResponse = await locator<JudoApiClient>().testTransientFieldsMessageGetRangeReferenceManager(input: messageRequest);

    return managerListResponse.map<ManagerStore>(ActorRepositoryStoreMapper.createManagerStoreFromTestTransientFieldsManager).toList();
  }

  /// GET UPDATE RANGE FOR manager
  Future<List<ManagerStore>> testTransientFieldsMessageRangeOfManagerToUpdate(MessageStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ManagerStore lastItem, bool reverse}) async {
    var messageRequest = ActorRepositoryStoreMapper.createTestTransientFieldsExtensionGetRangeInputMessageManagerFromMessageStore(target);
    var queryCustomizer = TestTransientFieldsExtensionQueryCustomizerManager();
    var seek = TestTransientFieldsExtensionSeekManager();

    var orderBy = TestTransientFieldsExtensionOrderingTypeManager();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTransientFieldsExtensionOrderingTypeManagerAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'email') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.email.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'name') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.name.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestTransientFieldsOptionalTransferobjecttypesManager(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    messageRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> managerListResponse = await locator<JudoApiClient>().testTransientFieldsMessageGetRangeReferenceManager(input: messageRequest);

    return managerListResponse.map<ManagerStore>(ActorRepositoryStoreMapper.createManagerStoreFromTestTransientFieldsManager).toList();
  }
}
