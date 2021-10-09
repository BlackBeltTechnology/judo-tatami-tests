//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestReadOnly::Actor
//
//   Class: TestReadOnly::ColourInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class ColourInfoRepository {
  /// TEMPLATE (Default)
  Future<ColourInfoStore> testReadOnlyColourInfoDefault() async {
    final response = await locator<JudoApiClient>().testReadOnlyColourInfoGetTemplateColourInfo();
    return ActorRepositoryStoreMapper.createColourInfoStoreFromTestReadOnlyColourInfo(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<ColourInfoStore> testReadOnlyColourInfoGetByIdentifier(ColourInfoStore target, {String mask}) async {
    var queryCustomizer = TestReadOnlyExtensionQueryCustomizerColourInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final colourInfoResponse = await locator<JudoApiClient>()
        .testReadOnlyColourInfoRefreshInstanceTestReadOnlyColourInfo(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createColourInfoStoreFromTestReadOnlyColourInfo(colourInfoResponse);
  }

  /// VALIDATE UPDATE
  Future<ColourInfoStore> testReadOnlyColourInfoValidateForUpdate(ColourInfoStore target) async {
    final colourInfoRequest = ActorRepositoryStoreMapper.createTestReadOnlyColourInfoForCreateAndUpdateFromColourInfoStore(target);
    final colourInfoResponse =
        await locator<JudoApiClient>().testReadOnlyColourInfoValidateUpdateInstanceTestReadOnlyColourInfo(target.internal__signedIdentifier, colourInfoRequest);
    return ActorRepositoryStoreMapper.createColourInfoStoreFromTestReadOnlyColourInfo(colourInfoResponse);
  }

  /// DELETE
  Future<void> testReadOnlyColourInfoDelete(ColourInfoStore target) async {
    return await locator<JudoApiClient>().testReadOnlyColourInfoDeleteInstanceTestReadOnlyColourInfo(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<ColourInfoStore> testReadOnlyColourInfoUpdate(ColourInfoStore target) async {
    final colourInfoRequest = ActorRepositoryStoreMapper.createTestReadOnlyColourInfoForCreateAndUpdateFromColourInfoStore(target);
    final colourInfoResponse =
        await locator<JudoApiClient>().testReadOnlyColourInfoUpdateInstanceTestReadOnlyColourInfo(target.internal__signedIdentifier, colourInfoRequest);
    return ActorRepositoryStoreMapper.createColourInfoStoreFromTestReadOnlyColourInfo(colourInfoResponse);
  }

  /// GET CREATE RANGE FOR doorInfo
  Future<List<DoorInfoStore>> testReadOnlyColourInfoRangeOfDoorInfoToCreate(ColourInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, DoorInfoStore lastItem, bool reverse}) async {
    var colourInfoRequest = ActorRepositoryStoreMapper.createTestReadOnlyExtensionGetRangeInputColourInfoDoorInfoFromColourInfoStore(target);
    var queryCustomizer = TestReadOnlyExtensionQueryCustomizerDoorInfo();
    var seek = TestReadOnlyExtensionSeekDoorInfo();

    var orderBy = TestReadOnlyExtensionOrderingTypeDoorInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'material') {
          var filter = repository_filters[filter_key.Material](element);
          queryCustomizer.material.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'selectMaterial') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.selectMaterial.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'sign') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.sign.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestReadOnlyOptionalTransferobjecttypesDoorInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    colourInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> doorInfoListResponse = await locator<JudoApiClient>().testReadOnlyColourInfoGetRangeReferenceDoorInfo(input: colourInfoRequest);

    return doorInfoListResponse.map<DoorInfoStore>(ActorRepositoryStoreMapper.createDoorInfoStoreFromTestReadOnlyDoorInfo).toList();
  }

  /// GET UPDATE RANGE FOR doorInfo
  Future<List<DoorInfoStore>> testReadOnlyColourInfoRangeOfDoorInfoToUpdate(ColourInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, DoorInfoStore lastItem, bool reverse}) async {
    var colourInfoRequest = ActorRepositoryStoreMapper.createTestReadOnlyExtensionGetRangeInputColourInfoDoorInfoFromColourInfoStore(target);
    var queryCustomizer = TestReadOnlyExtensionQueryCustomizerDoorInfo();
    var seek = TestReadOnlyExtensionSeekDoorInfo();

    var orderBy = TestReadOnlyExtensionOrderingTypeDoorInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestReadOnlyExtensionOrderingTypeDoorInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'material') {
          var filter = repository_filters[filter_key.Material](element);
          queryCustomizer.material.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'selectMaterial') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.selectMaterial.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'sign') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.sign.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestReadOnlyOptionalTransferobjecttypesDoorInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    colourInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> doorInfoListResponse = await locator<JudoApiClient>().testReadOnlyColourInfoGetRangeReferenceDoorInfo(input: colourInfoRequest);

    return doorInfoListResponse.map<DoorInfoStore>(ActorRepositoryStoreMapper.createDoorInfoStoreFromTestReadOnlyDoorInfo).toList();
  }
}
