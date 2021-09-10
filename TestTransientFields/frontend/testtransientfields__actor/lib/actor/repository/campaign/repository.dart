//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestTransientFields::Actor
//
//   Class: TestTransientFields::Campaign behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class CampaignRepository {
  /// TEMPLATE (Default)
  Future<CampaignStore> testTransientFieldsCampaignDefault() async {
    final response = await locator<JudoApiClient>().testTransientFieldsCampaignGetTemplateCampaign();
    return ActorRepositoryStoreMapper.createCampaignStoreFromTestTransientFieldsCampaign(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<CampaignStore> testTransientFieldsCampaignGetByIdentifier(CampaignStore target, {String mask}) async {
    var queryCustomizer = TestTransientFieldsExtensionQueryCustomizerCampaign();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final campaignResponse = await locator<JudoApiClient>()
        .testTransientFieldsCampaignRefreshInstanceTestTransientFieldsCampaign(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createCampaignStoreFromTestTransientFieldsCampaign(campaignResponse);
  }

  /// VALIDATE UPDATE
  Future<CampaignStore> testTransientFieldsCampaignValidateForUpdate(CampaignStore target) async {
    final campaignRequest = ActorRepositoryStoreMapper.createTestTransientFieldsCampaignForCreateAndUpdateFromCampaignStore(target);
    final campaignResponse = await locator<JudoApiClient>()
        .testTransientFieldsCampaignValidateUpdateInstanceTestTransientFieldsCampaign(target.internal__signedIdentifier, campaignRequest);
    return ActorRepositoryStoreMapper.createCampaignStoreFromTestTransientFieldsCampaign(campaignResponse);
  }

  /// DELETE
  Future<void> testTransientFieldsCampaignDelete(CampaignStore target) async {
    return await locator<JudoApiClient>().testTransientFieldsCampaignDeleteInstanceTestTransientFieldsCampaign(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<CampaignStore> testTransientFieldsCampaignUpdate(CampaignStore target) async {
    final campaignRequest = ActorRepositoryStoreMapper.createTestTransientFieldsCampaignForCreateAndUpdateFromCampaignStore(target);
    final campaignResponse =
        await locator<JudoApiClient>().testTransientFieldsCampaignUpdateInstanceTestTransientFieldsCampaign(target.internal__signedIdentifier, campaignRequest);
    return ActorRepositoryStoreMapper.createCampaignStoreFromTestTransientFieldsCampaign(campaignResponse);
  }

  /// GET CREATE RANGE FOR confirmationRequests
  Future<List<ConfirmationRequestStore>> testTransientFieldsCampaignRangeOfConfirmationRequestsToCreate(CampaignStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      ConfirmationRequestStore lastItem,
      bool reverse}) async {
    var campaignRequest = ActorRepositoryStoreMapper.createTestTransientFieldsExtensionGetRangeInputCampaignConfirmationRequestsFromCampaignStore(target);
    var queryCustomizer = TestTransientFieldsExtensionQueryCustomizerConfirmationRequest();
    var seek = TestTransientFieldsExtensionSeekConfirmationRequest();

    var orderBy = TestTransientFieldsExtensionOrderingTypeConfirmationRequest();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'effectiveDate') {
          var filter = repository_filters[filter_key.Date](element);
          queryCustomizer.effectiveDate.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestTransientFieldsOptionalTransferobjecttypesConfirmationRequest(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    campaignRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> confirmationRequestListResponse =
        await locator<JudoApiClient>().testTransientFieldsCampaignGetRangeReferenceConfirmationRequests(input: campaignRequest);

    return confirmationRequestListResponse
        .map<ConfirmationRequestStore>(ActorRepositoryStoreMapper.createConfirmationRequestStoreFromTestTransientFieldsConfirmationRequest)
        .toList();
  }

  /// GET UPDATE RANGE FOR confirmationRequests
  Future<List<ConfirmationRequestStore>> testTransientFieldsCampaignRangeOfConfirmationRequestsToUpdate(CampaignStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      ConfirmationRequestStore lastItem,
      bool reverse}) async {
    var campaignRequest = ActorRepositoryStoreMapper.createTestTransientFieldsExtensionGetRangeInputCampaignConfirmationRequestsFromCampaignStore(target);
    var queryCustomizer = TestTransientFieldsExtensionQueryCustomizerConfirmationRequest();
    var seek = TestTransientFieldsExtensionSeekConfirmationRequest();

    var orderBy = TestTransientFieldsExtensionOrderingTypeConfirmationRequest();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTransientFieldsExtensionOrderingTypeConfirmationRequestAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'effectiveDate') {
          var filter = repository_filters[filter_key.Date](element);
          queryCustomizer.effectiveDate.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestTransientFieldsOptionalTransferobjecttypesConfirmationRequest(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    campaignRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> confirmationRequestListResponse =
        await locator<JudoApiClient>().testTransientFieldsCampaignGetRangeReferenceConfirmationRequests(input: campaignRequest);

    return confirmationRequestListResponse
        .map<ConfirmationRequestStore>(ActorRepositoryStoreMapper.createConfirmationRequestStoreFromTestTransientFieldsConfirmationRequest)
        .toList();
  }

  /// OPERATION calculateMessage
  Future<MessageStore> testTransientFieldsCampaignCalculateMessage(ConfirmationRequestStore targetStore, CampaignStore ownerStore) async {
    final testTransientFieldsConfirmationRequestInput =
        ActorRepositoryStoreMapper.createTestTransientFieldsConfirmationRequestFromConfirmationRequestStore(targetStore);
    final testTransientFieldsMessageOutput = await locator<JudoApiClient>()
        .testTransientFieldsCampaignCalculateMessage(ownerStore.internal__signedIdentifier, testTransientFieldsConfirmationRequestInput);

    return ActorRepositoryStoreMapper.createMessageStoreFromTestTransientFieldsMessage(testTransientFieldsMessageOutput);
  }

  /// OPERATION submitRequest
  Future<ConfirmationRequestStore> testTransientFieldsCampaignSubmitRequest(MessageStore targetStore, CampaignStore ownerStore) async {
    final testTransientFieldsMessageInput = ActorRepositoryStoreMapper.createTestTransientFieldsMessageFromMessageStore(targetStore);
    final testTransientFieldsConfirmationRequestOutput =
        await locator<JudoApiClient>().testTransientFieldsCampaignSubmitRequest(ownerStore.internal__signedIdentifier, testTransientFieldsMessageInput);

    return ActorRepositoryStoreMapper.createConfirmationRequestStoreFromTestTransientFieldsConfirmationRequest(testTransientFieldsConfirmationRequestOutput);
  }
}
