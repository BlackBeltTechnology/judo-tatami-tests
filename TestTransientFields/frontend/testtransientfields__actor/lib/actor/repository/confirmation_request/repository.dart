//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestTransientFields::Actor
//
//   Class: TestTransientFields::ConfirmationRequest behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ConfirmationRequestRepository {
  /// TEMPLATE (Default)
  Future<ConfirmationRequestStore> testTransientFieldsConfirmationRequestDefault() async {
    final response = await locator<JudoApiClient>().testTransientFieldsConfirmationRequestGetTemplateConfirmationRequest();
    return ActorRepositoryStoreMapper.createConfirmationRequestStoreFromTestTransientFieldsConfirmationRequest(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<ConfirmationRequestStore> testTransientFieldsConfirmationRequestGetByIdentifier(ConfirmationRequestStore target, {String mask}) async {
    var queryCustomizer = TestTransientFieldsExtensionQueryCustomizerConfirmationRequest();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final confirmationRequestResponse = await locator<JudoApiClient>()
        .testTransientFieldsConfirmationRequestRefreshInstanceTestTransientFieldsConfirmationRequest(target.internal__signedIdentifier,
            input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createConfirmationRequestStoreFromTestTransientFieldsConfirmationRequest(confirmationRequestResponse);
  }

  /// VALIDATE UPDATE
  Future<ConfirmationRequestStore> testTransientFieldsConfirmationRequestValidateForUpdate(ConfirmationRequestStore target) async {
    final confirmationRequestRequest =
        ActorRepositoryStoreMapper.createTestTransientFieldsConfirmationRequestForCreateAndUpdateFromConfirmationRequestStore(target);
    final confirmationRequestResponse = await locator<JudoApiClient>()
        .testTransientFieldsConfirmationRequestValidateUpdateInstanceTestTransientFieldsConfirmationRequest(
            target.internal__signedIdentifier, confirmationRequestRequest);
    return ActorRepositoryStoreMapper.createConfirmationRequestStoreFromTestTransientFieldsConfirmationRequest(confirmationRequestResponse);
  }

  /// DELETE
  Future<void> testTransientFieldsConfirmationRequestDelete(ConfirmationRequestStore target) async {
    return await locator<JudoApiClient>()
        .testTransientFieldsConfirmationRequestDeleteInstanceTestTransientFieldsConfirmationRequest(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<ConfirmationRequestStore> testTransientFieldsConfirmationRequestUpdate(ConfirmationRequestStore target) async {
    final confirmationRequestRequest =
        ActorRepositoryStoreMapper.createTestTransientFieldsConfirmationRequestForCreateAndUpdateFromConfirmationRequestStore(target);
    final confirmationRequestResponse = await locator<JudoApiClient>()
        .testTransientFieldsConfirmationRequestUpdateInstanceTestTransientFieldsConfirmationRequest(
            target.internal__signedIdentifier, confirmationRequestRequest);
    return ActorRepositoryStoreMapper.createConfirmationRequestStoreFromTestTransientFieldsConfirmationRequest(confirmationRequestResponse);
  }

  /// GET CREATE RANGE FOR manager
  Future<List<ManagerStore>> testTransientFieldsConfirmationRequestRangeOfManagerToCreate(ConfirmationRequestStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ManagerStore lastItem, bool reverse}) async {
    var confirmationRequestRequest =
        ActorRepositoryStoreMapper.createTestTransientFieldsExtensionGetRangeInputConfirmationRequestManagerFromConfirmationRequestStore(target);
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

    confirmationRequestRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> managerListResponse =
        await locator<JudoApiClient>().testTransientFieldsConfirmationRequestGetRangeReferenceManager(input: confirmationRequestRequest);

    return managerListResponse.map<ManagerStore>(ActorRepositoryStoreMapper.createManagerStoreFromTestTransientFieldsManager).toList();
  }

  /// GET UPDATE RANGE FOR manager
  Future<List<ManagerStore>> testTransientFieldsConfirmationRequestRangeOfManagerToUpdate(ConfirmationRequestStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, ManagerStore lastItem, bool reverse}) async {
    var confirmationRequestRequest =
        ActorRepositoryStoreMapper.createTestTransientFieldsExtensionGetRangeInputConfirmationRequestManagerFromConfirmationRequestStore(target);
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

    confirmationRequestRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> managerListResponse =
        await locator<JudoApiClient>().testTransientFieldsConfirmationRequestGetRangeReferenceManager(input: confirmationRequestRequest);

    return managerListResponse.map<ManagerStore>(ActorRepositoryStoreMapper.createManagerStoreFromTestTransientFieldsManager).toList();
  }

  /// SET manager (Single)
  Future<void> testTransientFieldsConfirmationRequestSetManager(ConfirmationRequestStore target, ManagerStore selected) async {
    return await locator<JudoApiClient>().testTransientFieldsConfirmationRequestSetReferenceManager(
        target.internal__signedIdentifier, SingleReference().copyWith(internal__signedIdentifier: selected.internal__signedIdentifier));
  }

  /// UNSET manager
  Future<void> testTransientFieldsConfirmationRequestUnsetManager(ConfirmationRequestStore target) async {
    return await locator<JudoApiClient>().testTransientFieldsConfirmationRequestUnsetReferenceManager(target.internal__signedIdentifier);
  }
}
