//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestOperationParameters::Actor
//
//   Class: TestOperationParameters::GardenInfo behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE

part of actor.repository;

class GardenInfoRepository {
  /// TEMPLATE (Default)
  Future<GardenInfoStore> testOperationParametersGardenInfoDefault() async {
    final response = await locator<JudoApiClient>().testOperationParametersGardenInfoGetTemplateGardenInfo();
    return ActorRepositoryStoreMapper.createGardenInfoStoreFromTestOperationParametersGardenInfo(response);
  }

  /// REFRESH (Reload with Signed ID)
  Future<GardenInfoStore> testOperationParametersGardenInfoGetByIdentifier(GardenInfoStore target, {String mask}) async {
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerGardenInfo();
    if (mask != null) {
      queryCustomizer.mask = mask;
    }
    final gardenInfoResponse = await locator<JudoApiClient>()
        .testOperationParametersGardenInfoRefreshInstanceTestOperationParametersGardenInfo(target.internal__signedIdentifier, input: queryCustomizer.toJson());
    return ActorRepositoryStoreMapper.createGardenInfoStoreFromTestOperationParametersGardenInfo(gardenInfoResponse);
  }

  /// VALIDATE UPDATE
  Future<GardenInfoStore> testOperationParametersGardenInfoValidateForUpdate(GardenInfoStore target) async {
    final gardenInfoRequest = ActorRepositoryStoreMapper.createTestOperationParametersGardenInfoForCreateAndUpdateFromGardenInfoStore(target);
    final gardenInfoResponse = await locator<JudoApiClient>()
        .testOperationParametersGardenInfoValidateUpdateInstanceTestOperationParametersGardenInfo(target.internal__signedIdentifier, gardenInfoRequest);
    return ActorRepositoryStoreMapper.createGardenInfoStoreFromTestOperationParametersGardenInfo(gardenInfoResponse);
  }

  /// DELETE
  Future<void> testOperationParametersGardenInfoDelete(GardenInfoStore target) async {
    return await locator<JudoApiClient>().testOperationParametersGardenInfoDeleteInstanceTestOperationParametersGardenInfo(target.internal__signedIdentifier);
  }

  /// UPDATE
  Future<GardenInfoStore> testOperationParametersGardenInfoUpdate(GardenInfoStore target) async {
    final gardenInfoRequest = ActorRepositoryStoreMapper.createTestOperationParametersGardenInfoForCreateAndUpdateFromGardenInfoStore(target);
    final gardenInfoResponse = await locator<JudoApiClient>()
        .testOperationParametersGardenInfoUpdateInstanceTestOperationParametersGardenInfo(target.internal__signedIdentifier, gardenInfoRequest);
    return ActorRepositoryStoreMapper.createGardenInfoStoreFromTestOperationParametersGardenInfo(gardenInfoResponse);
  }

  /// GET CREATE RANGE FOR delicateFlowers
  Future<List<FlowerInfoStore>> testOperationParametersGardenInfoRangeOfDelicateFlowersToCreate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, FlowerInfoStore lastItem, bool reverse}) async {
    var gardenInfoRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputGardenInfoDelicateFlowersFromGardenInfoStore(target);
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerFlowerInfo();
    var seek = TestOperationParametersExtensionSeekFlowerInfo();

    var orderBy = TestOperationParametersExtensionOrderingTypeFlowerInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'colour') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.colour.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'type') {
          var filter = repository_filters[filter_key.FlowerType](element);
          queryCustomizer.type.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesFlowerInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    gardenInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> flowerInfoListResponse =
        await locator<JudoApiClient>().testOperationParametersGardenInfoGetRangeReferenceDelicateFlowers(input: gardenInfoRequest);

    return flowerInfoListResponse.map<FlowerInfoStore>(ActorRepositoryStoreMapper.createFlowerInfoStoreFromTestOperationParametersFlowerInfo).toList();
  }

  /// GET UPDATE RANGE FOR delicateFlowers
  Future<List<FlowerInfoStore>> testOperationParametersGardenInfoRangeOfDelicateFlowersToUpdate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, FlowerInfoStore lastItem, bool reverse}) async {
    var gardenInfoRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputGardenInfoDelicateFlowersFromGardenInfoStore(target);
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerFlowerInfo();
    var seek = TestOperationParametersExtensionSeekFlowerInfo();

    var orderBy = TestOperationParametersExtensionOrderingTypeFlowerInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'colour') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.colour.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'type') {
          var filter = repository_filters[filter_key.FlowerType](element);
          queryCustomizer.type.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesFlowerInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    gardenInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> flowerInfoListResponse =
        await locator<JudoApiClient>().testOperationParametersGardenInfoGetRangeReferenceDelicateFlowers(input: gardenInfoRequest);

    return flowerInfoListResponse.map<FlowerInfoStore>(ActorRepositoryStoreMapper.createFlowerInfoStoreFromTestOperationParametersFlowerInfo).toList();
  }

  /// GET CREATE RANGE FOR equipment
  Future<List<EquipmentStore>> testOperationParametersGardenInfoRangeOfEquipmentToCreate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, EquipmentStore lastItem, bool reverse}) async {
    var gardenInfoRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputGardenInfoEquipmentFromGardenInfoStore(target);
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerEquipment();
    var seek = TestOperationParametersExtensionSeekEquipment();

    var orderBy = TestOperationParametersExtensionOrderingTypeEquipment();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'damaged') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.damaged.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'idNumber') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.idNumber.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'name') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.name.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesEquipment(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    gardenInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> equipmentListResponse = await locator<JudoApiClient>().testOperationParametersGardenInfoGetRangeReferenceEquipment(input: gardenInfoRequest);

    return equipmentListResponse.map<EquipmentStore>(ActorRepositoryStoreMapper.createEquipmentStoreFromTestOperationParametersEquipment).toList();
  }

  /// GET UPDATE RANGE FOR equipment
  Future<List<EquipmentStore>> testOperationParametersGardenInfoRangeOfEquipmentToUpdate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, EquipmentStore lastItem, bool reverse}) async {
    var gardenInfoRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputGardenInfoEquipmentFromGardenInfoStore(target);
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerEquipment();
    var seek = TestOperationParametersExtensionSeekEquipment();

    var orderBy = TestOperationParametersExtensionOrderingTypeEquipment();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'damaged') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.damaged.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'idNumber') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.idNumber.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'name') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.name.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesEquipment(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    gardenInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> equipmentListResponse = await locator<JudoApiClient>().testOperationParametersGardenInfoGetRangeReferenceEquipment(input: gardenInfoRequest);

    return equipmentListResponse.map<EquipmentStore>(ActorRepositoryStoreMapper.createEquipmentStoreFromTestOperationParametersEquipment).toList();
  }

  /// SET equipment (Collection)
  Future<void> testOperationParametersGardenInfoSetEquipment(GardenInfoStore target, List<EquipmentStore> selected) async {
    List<dynamic> itemsToSet = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testOperationParametersGardenInfoSetReferenceEquipment(target.internal__signedIdentifier, itemsToSet);
  }

  /// ADD equipment
  Future<void> testOperationParametersGardenInfoAddEquipment(GardenInfoStore target, List<EquipmentStore> selected) async {
    List<dynamic> itemsToAdd = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testOperationParametersGardenInfoAddReferenceEquipment(target.internal__signedIdentifier, itemsToAdd);
  }

  /// REMOVE equipment
  Future<void> testOperationParametersGardenInfoRemoveEquipment(GardenInfoStore target, List<EquipmentStore> selected) async {
    List<dynamic> itemsToRemove = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testOperationParametersGardenInfoRemoveReferenceEquipment(target.internal__signedIdentifier, itemsToRemove);
  }

  /// GET CREATE RANGE FOR extraGnome
  Future<List<GnomeInfoStore>> testOperationParametersGardenInfoRangeOfExtraGnomeToCreate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, GnomeInfoStore lastItem, bool reverse}) async {
    var gardenInfoRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputGardenInfoExtraGnomeFromGardenInfoStore(target);
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerGnomeInfo();
    var seek = TestOperationParametersExtensionSeekGnomeInfo();

    var orderBy = TestOperationParametersExtensionOrderingTypeGnomeInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'hatColour') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.hatColour.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesGnomeInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    gardenInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> gnomeInfoListResponse = await locator<JudoApiClient>().testOperationParametersGardenInfoGetRangeReferenceExtraGnome(input: gardenInfoRequest);

    return gnomeInfoListResponse.map<GnomeInfoStore>(ActorRepositoryStoreMapper.createGnomeInfoStoreFromTestOperationParametersGnomeInfo).toList();
  }

  /// GET UPDATE RANGE FOR extraGnome
  Future<List<GnomeInfoStore>> testOperationParametersGardenInfoRangeOfExtraGnomeToUpdate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, GnomeInfoStore lastItem, bool reverse}) async {
    var gardenInfoRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputGardenInfoExtraGnomeFromGardenInfoStore(target);
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerGnomeInfo();
    var seek = TestOperationParametersExtensionSeekGnomeInfo();

    var orderBy = TestOperationParametersExtensionOrderingTypeGnomeInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeGnomeInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'hatColour') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.hatColour.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesGnomeInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    gardenInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> gnomeInfoListResponse = await locator<JudoApiClient>().testOperationParametersGardenInfoGetRangeReferenceExtraGnome(input: gardenInfoRequest);

    return gnomeInfoListResponse.map<GnomeInfoStore>(ActorRepositoryStoreMapper.createGnomeInfoStoreFromTestOperationParametersGnomeInfo).toList();
  }

  /// SET extraGnome (Single)
  Future<void> testOperationParametersGardenInfoSetExtraGnome(GardenInfoStore target, GnomeInfoStore selected) async {
    return await locator<JudoApiClient>().testOperationParametersGardenInfoSetReferenceExtraGnome(
        target.internal__signedIdentifier, SingleReference().copyWith(internal__signedIdentifier: selected.internal__signedIdentifier));
  }

  /// UNSET extraGnome
  Future<void> testOperationParametersGardenInfoUnsetExtraGnome(GardenInfoStore target) async {
    return await locator<JudoApiClient>().testOperationParametersGardenInfoUnsetReferenceExtraGnome(target.internal__signedIdentifier);
  }

  /// GET CREATE RANGE FOR lawn
  Future<List<LawnStore>> testOperationParametersGardenInfoRangeOfLawnToCreate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, LawnStore lastItem, bool reverse}) async {
    var gardenInfoRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputGardenInfoLawnFromGardenInfoStore(target);
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerLawn();
    var seek = TestOperationParametersExtensionSeekLawn();

    var orderBy = TestOperationParametersExtensionOrderingTypeLawn();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeLawnAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'address') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.address.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'id') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.id.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'lastMowingDate') {
          var filter = repository_filters[filter_key.Date](element);
          queryCustomizer.lastMowingDate.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'purpose') {
          var filter = repository_filters[filter_key.Purpose](element);
          queryCustomizer.purpose.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesLawn(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    gardenInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> lawnListResponse = await locator<JudoApiClient>().testOperationParametersGardenInfoGetRangeReferenceLawn(input: gardenInfoRequest);

    return lawnListResponse.map<LawnStore>(ActorRepositoryStoreMapper.createLawnStoreFromTestOperationParametersLawn).toList();
  }

  /// GET UPDATE RANGE FOR lawn
  Future<List<LawnStore>> testOperationParametersGardenInfoRangeOfLawnToUpdate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, LawnStore lastItem, bool reverse}) async {
    var gardenInfoRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputGardenInfoLawnFromGardenInfoStore(target);
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerLawn();
    var seek = TestOperationParametersExtensionSeekLawn();

    var orderBy = TestOperationParametersExtensionOrderingTypeLawn();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeLawnAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'address') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.address.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'id') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.id.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'lastMowingDate') {
          var filter = repository_filters[filter_key.Date](element);
          queryCustomizer.lastMowingDate.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'purpose') {
          var filter = repository_filters[filter_key.Purpose](element);
          queryCustomizer.purpose.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesLawn(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    gardenInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> lawnListResponse = await locator<JudoApiClient>().testOperationParametersGardenInfoGetRangeReferenceLawn(input: gardenInfoRequest);

    return lawnListResponse.map<LawnStore>(ActorRepositoryStoreMapper.createLawnStoreFromTestOperationParametersLawn).toList();
  }

  /// SET lawn (Single)
  Future<void> testOperationParametersGardenInfoSetLawn(GardenInfoStore target, LawnStore selected) async {
    return await locator<JudoApiClient>().testOperationParametersGardenInfoSetReferenceLawn(
        target.internal__signedIdentifier, SingleReference().copyWith(internal__signedIdentifier: selected.internal__signedIdentifier));
  }

  /// UNSET lawn
  Future<void> testOperationParametersGardenInfoUnsetLawn(GardenInfoStore target) async {
    return await locator<JudoApiClient>().testOperationParametersGardenInfoUnsetReferenceLawn(target.internal__signedIdentifier);
  }

  /// GET CREATE RANGE FOR welcomeFlower
  Future<List<FlowerInfoStore>> testOperationParametersGardenInfoRangeOfWelcomeFlowerToCreate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, FlowerInfoStore lastItem, bool reverse}) async {
    var gardenInfoRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputGardenInfoWelcomeFlowerFromGardenInfoStore(target);
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerFlowerInfo();
    var seek = TestOperationParametersExtensionSeekFlowerInfo();

    var orderBy = TestOperationParametersExtensionOrderingTypeFlowerInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'colour') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.colour.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'type') {
          var filter = repository_filters[filter_key.FlowerType](element);
          queryCustomizer.type.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesFlowerInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    gardenInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> flowerInfoListResponse =
        await locator<JudoApiClient>().testOperationParametersGardenInfoGetRangeReferenceWelcomeFlower(input: gardenInfoRequest);

    return flowerInfoListResponse.map<FlowerInfoStore>(ActorRepositoryStoreMapper.createFlowerInfoStoreFromTestOperationParametersFlowerInfo).toList();
  }

  /// GET UPDATE RANGE FOR welcomeFlower
  Future<List<FlowerInfoStore>> testOperationParametersGardenInfoRangeOfWelcomeFlowerToUpdate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, FlowerInfoStore lastItem, bool reverse}) async {
    var gardenInfoRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputGardenInfoWelcomeFlowerFromGardenInfoStore(target);
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerFlowerInfo();
    var seek = TestOperationParametersExtensionSeekFlowerInfo();

    var orderBy = TestOperationParametersExtensionOrderingTypeFlowerInfo();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeFlowerInfoAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'colour') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.colour.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'type') {
          var filter = repository_filters[filter_key.FlowerType](element);
          queryCustomizer.type.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesFlowerInfo(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    gardenInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> flowerInfoListResponse =
        await locator<JudoApiClient>().testOperationParametersGardenInfoGetRangeReferenceWelcomeFlower(input: gardenInfoRequest);

    return flowerInfoListResponse.map<FlowerInfoStore>(ActorRepositoryStoreMapper.createFlowerInfoStoreFromTestOperationParametersFlowerInfo).toList();
  }

  /// GET CREATE RANGE FOR workingEquipment
  Future<List<EquipmentStore>> testOperationParametersGardenInfoRangeOfWorkingEquipmentToCreate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, EquipmentStore lastItem, bool reverse}) async {
    var gardenInfoRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputGardenInfoWorkingEquipmentFromGardenInfoStore(target);
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerEquipment();
    var seek = TestOperationParametersExtensionSeekEquipment();

    var orderBy = TestOperationParametersExtensionOrderingTypeEquipment();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'damaged') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.damaged.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'idNumber') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.idNumber.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'name') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.name.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesEquipment(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    gardenInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> equipmentListResponse =
        await locator<JudoApiClient>().testOperationParametersGardenInfoGetRangeReferenceWorkingEquipment(input: gardenInfoRequest);

    return equipmentListResponse.map<EquipmentStore>(ActorRepositoryStoreMapper.createEquipmentStoreFromTestOperationParametersEquipment).toList();
  }

  /// GET UPDATE RANGE FOR workingEquipment
  Future<List<EquipmentStore>> testOperationParametersGardenInfoRangeOfWorkingEquipmentToUpdate(GardenInfoStore target,
      {String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, EquipmentStore lastItem, bool reverse}) async {
    var gardenInfoRequest = ActorRepositoryStoreMapper.createTestOperationParametersExtensionGetRangeInputGardenInfoWorkingEquipmentFromGardenInfoStore(target);
    var queryCustomizer = TestOperationParametersExtensionQueryCustomizerEquipment();
    var seek = TestOperationParametersExtensionSeekEquipment();

    var orderBy = TestOperationParametersExtensionOrderingTypeEquipment();

    // Sort Attributes
    if (sortColumn != null) {
      orderBy.attribute = TestOperationParametersExtensionOrderingTypeEquipmentAttributeEnum.values
          .firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);

      if (orderBy.attribute != null) {
        orderBy.descending = sortAscending == null ? false : !sortAscending;
        queryCustomizer.orderBy = [orderBy];
      }
    }

    if (filterStoreList != null && filterStoreList.isNotEmpty) {
      filterStoreList.forEach((element) {
        if (element.filterValue == null) return;
        if (element.attributeName.uncapitalize() == 'damaged') {
          var filter = repository_filters[filter_key.Boolean](element);
          queryCustomizer.damaged.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'idNumber') {
          var filter = repository_filters[filter_key.Integer](element);
          queryCustomizer.idNumber.add(filter);
        }
        if (element.attributeName.uncapitalize() == 'name') {
          var filter = repository_filters[filter_key.String](element);
          queryCustomizer.name.add(filter);
        }
      });
    }

    if (reverse != null && lastItem != null) {
      seek.lastItem = ActorRepositoryStoreMapper.createTestOperationParametersOptionalTransferobjecttypesEquipment(lastItem);
      seek.reverse = reverse;
    }

    seek.limit = queryLimit ?? 5;
    queryCustomizer.seek = seek;

    if (mask != null) {
      queryCustomizer.mask = mask;
    }

    gardenInfoRequest['queryCustomizer'] = queryCustomizer.toJson();

    List<dynamic> equipmentListResponse =
        await locator<JudoApiClient>().testOperationParametersGardenInfoGetRangeReferenceWorkingEquipment(input: gardenInfoRequest);

    return equipmentListResponse.map<EquipmentStore>(ActorRepositoryStoreMapper.createEquipmentStoreFromTestOperationParametersEquipment).toList();
  }

  /// SET workingEquipment (Collection)
  Future<void> testOperationParametersGardenInfoSetWorkingEquipment(GardenInfoStore target, List<EquipmentStore> selected) async {
    List<dynamic> itemsToSet = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testOperationParametersGardenInfoSetReferenceWorkingEquipment(target.internal__signedIdentifier, itemsToSet);
  }

  /// ADD workingEquipment
  Future<void> testOperationParametersGardenInfoAddWorkingEquipment(GardenInfoStore target, List<EquipmentStore> selected) async {
    List<dynamic> itemsToAdd = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testOperationParametersGardenInfoAddReferenceWorkingEquipment(target.internal__signedIdentifier, itemsToAdd);
  }

  /// REMOVE workingEquipment
  Future<void> testOperationParametersGardenInfoRemoveWorkingEquipment(GardenInfoStore target, List<EquipmentStore> selected) async {
    List<dynamic> itemsToRemove = selected.map<dynamic>((s) => {"__signedIdentifier": s.internal__signedIdentifier}).toList();
    return await locator<JudoApiClient>().testOperationParametersGardenInfoRemoveReferenceWorkingEquipment(target.internal__signedIdentifier, itemsToRemove);
  }
}
