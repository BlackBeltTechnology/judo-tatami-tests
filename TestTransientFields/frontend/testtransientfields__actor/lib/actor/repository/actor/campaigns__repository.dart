//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestTransientFields::Actor
//
//   Relation: campaigns
//   Relation owner: TestTransientFields::Actor
//   Relation target: TestTransientFields::Campaign
//   Access: true
//
//    Relation: TestTransientFields::Actor.campaigns (TestTransientFields::Campaign) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE
//    TransferObject: TestTransientFields::Campaign behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ActorRepositoryForCampaigns {
  /// GET Collection (Access)
  Future<List<CampaignStore>> testTransientFieldsActorCampaignsList(
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, CampaignStore lastItem, bool reverse}) async {
    var queryCustomizer = TestTransientFieldsExtensionQueryCustomizerCampaign();
    var seek = TestTransientFieldsExtensionSeekCampaign();

    var orderBy = TestTransientFieldsExtensionOrderingTypeCampaign();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestTransientFieldsExtensionOrderingTypeCampaignAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'finishDate') {
          var filter = repository_filters[filter_key.Date](element);
          queryCustomizer.finishDate.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'startDate') {
          var filter = repository_filters[filter_key.Date](element);
          queryCustomizer.startDate.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'title') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.title.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestTransientFieldsOptionalTransferobjecttypesCampaign(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    List<dynamic> campaignListResponse = await locator<JudoApiClient>().testTransientFieldsActorListCampaigns(null, input: queryCustomizer.toJson());
    return campaignListResponse.map<CampaignStore>(ActorRepositoryStoreMapper.createCampaignStoreFromTestTransientFieldsCampaign).toList();
  }

  /// CREATE (Access)
  Future<CampaignStore> testTransientFieldsActorCampaignsCreate(CampaignStore target) async {
    final campaignForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestTransientFieldsCampaignForCreateAndUpdateFromCampaignStore(target);
    final campaignResponse = await locator<JudoApiClient>().testTransientFieldsActorCreateInstanceCampaigns(null, campaignForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createCampaignStoreFromTestTransientFieldsCampaign(campaignResponse);
  }

  /// VALIDATE CREATE (Access)
  Future<CampaignStore> testTransientFieldsActorCampaignsValidateForCreate(CampaignStore target) async {
    final campaignForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestTransientFieldsCampaignForCreateAndUpdateFromCampaignStore(target);
    final campaignResponse = await locator<JudoApiClient>().testTransientFieldsActorValidateCreateInstanceCampaigns(null, campaignForCreateAndUpdateRequest);
    return ActorRepositoryStoreMapper.createCampaignStoreFromTestTransientFieldsCampaign(campaignResponse);
  }

  /// DELETE (Access)
  Future<void> testTransientFieldsActorCampaignsDelete(CampaignStore target) async {
    return await locator<ActorRepository>().testTransientFieldsCampaignDelete(target);
  }

  /// UPDATE  (Access)
  Future<CampaignStore> testTransientFieldsActorCampaignsUpdate(CampaignStore target) async {
    return await locator<ActorRepository>().testTransientFieldsCampaignUpdate(target);
  }

  // Target relations
  /// GET CREATE RANGE FOR confirmationRequests
  Future<List<ConfirmationRequestStore>> testTransientFieldsActorCampaignsRangeOfConfirmationRequestsToCreate(CampaignStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      ConfirmationRequestStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testTransientFieldsCampaignRangeOfConfirmationRequestsToCreate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }

  /// GET UPDATE RANGE FOR confirmationRequests
  Future<List<ConfirmationRequestStore>> testTransientFieldsActorCampaignsRangeOfConfirmationRequestsToUpdate(CampaignStore target,
      {String sortColumn,
      bool sortAscending,
      List<FilterStore> filterStoreList,
      int queryLimit,
      String mask,
      ConfirmationRequestStore lastItem,
      bool reverse}) async {
    return await locator<ActorRepository>().testTransientFieldsCampaignRangeOfConfirmationRequestsToUpdate(target,
        sortColumn: sortColumn,
        sortAscending: sortAscending,
        filterStoreList: filterStoreList,
        queryLimit: queryLimit,
        mask: mask,
        lastItem: lastItem,
        reverse: reverse);
  }
}
