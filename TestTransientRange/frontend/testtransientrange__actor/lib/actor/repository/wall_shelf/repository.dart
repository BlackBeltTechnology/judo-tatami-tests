//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.dataElements.?[!isActor]
// Path expression: #repositoryClassPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_class.dart.hbs
// Application: TestTransientRange::Actor
//
//   Class: TestTransientRange::WallShelf behaviours:  TEMPLATE 

part of actor.repository;

class WallShelfRepository {
    /// TEMPLATE (Default)
    Future<WallShelfStore> testTransientRangeWallShelfDefault() async {
        final response = await locator<JudoApiClient>().testTransientRangeWallShelfGetTemplateWallShelf();
        return ActorRepositoryStoreMapper.createWallShelfStoreFromTestTransientRangeWallShelf(response);
    }





          /// GET CREATE RANGE FOR fruits
          Future<List<FruitInfoStore>> testTransientRangeWallShelfRangeOfFruitsToCreate(WallShelfStore target, { String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, FruitInfoStore lastItem, bool reverse }) async {
              var wallShelfRequest = ActorRepositoryStoreMapper.createTestTransientRangeExtensionGetRangeInputWallShelfFruitsFromWallShelfStore(target);
              var queryCustomizer = TestTransientRangeExtensionQueryCustomizerFruitInfo();
              var seek = TestTransientRangeExtensionSeekFruitInfo();
          
                  var orderBy = TestTransientRangeExtensionOrderingTypeFruitInfo();
          
                  // Sort Attributes
                  if (sortColumn != null) {
                      orderBy.attribute = TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnum.values.firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);
          
                      if (orderBy.attribute != null) {
                          orderBy.descending = sortAscending == null ? false : !sortAscending;
                          queryCustomizer.orderBy = [orderBy];
                      }
                  }
          
                  if (filterStoreList != null && filterStoreList.isNotEmpty) {
                      filterStoreList.forEach((element) {
          
                      if (element.filterValue == null ) return;
                                  if (element.attributeName.uncapitalize() == 'quantity') {
                                      var filter = repository_filters[filter_key.Integer](element);
                                      queryCustomizer.quantity.add(filter);
                                  }
                                  if (element.attributeName.uncapitalize() == 'type') {
                                      var filter = repository_filters[filter_key.String](element);
                                      queryCustomizer.type.add(filter);
                                  }
                      });
                  }
          
              if (reverse != null && lastItem != null) {
                  seek.lastItem = ActorRepositoryStoreMapper.createTestTransientRangeOptionalTransferobjecttypesFruitInfo(lastItem);
                  seek.reverse = reverse;
              }
          
              seek.limit = queryLimit ?? 5;
              queryCustomizer.seek = seek;
          
              if (mask != null) {
                  queryCustomizer.mask = mask;
              }
          
              wallShelfRequest['queryCustomizer'] = queryCustomizer.toJson();
          
              List<dynamic> fruitInfoListResponse = await locator<JudoApiClient>().testTransientRangeWallShelfGetRangeReferenceFruits(input: wallShelfRequest);
          
              return fruitInfoListResponse
                          .map<FruitInfoStore>(ActorRepositoryStoreMapper.createFruitInfoStoreFromTestTransientRangeFruitInfo)
                          .toList();
          }
          /// GET UPDATE RANGE FOR fruits
          Future<List<FruitInfoStore>> testTransientRangeWallShelfRangeOfFruitsToUpdate(WallShelfStore target, { String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, FruitInfoStore lastItem, bool reverse }) async {
              var wallShelfRequest = ActorRepositoryStoreMapper.createTestTransientRangeExtensionGetRangeInputWallShelfFruitsFromWallShelfStore(target);
              var queryCustomizer = TestTransientRangeExtensionQueryCustomizerFruitInfo();
              var seek = TestTransientRangeExtensionSeekFruitInfo();
          
                  var orderBy = TestTransientRangeExtensionOrderingTypeFruitInfo();
          
                  // Sort Attributes
                  if (sortColumn != null) {
                      orderBy.attribute = TestTransientRangeExtensionOrderingTypeFruitInfoAttributeEnum.values.firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);
          
                      if (orderBy.attribute != null) {
                          orderBy.descending = sortAscending == null ? false : !sortAscending;
                          queryCustomizer.orderBy = [orderBy];
                      }
                  }
          
                  if (filterStoreList != null && filterStoreList.isNotEmpty) {
                      filterStoreList.forEach((element) {
          
                      if (element.filterValue == null ) return;
                                  if (element.attributeName.uncapitalize() == 'quantity') {
                                      var filter = repository_filters[filter_key.Integer](element);
                                      queryCustomizer.quantity.add(filter);
                                  }
                                  if (element.attributeName.uncapitalize() == 'type') {
                                      var filter = repository_filters[filter_key.String](element);
                                      queryCustomizer.type.add(filter);
                                  }
                      });
                  }
          
              if (reverse != null && lastItem != null) {
                  seek.lastItem = ActorRepositoryStoreMapper.createTestTransientRangeOptionalTransferobjecttypesFruitInfo(lastItem);
                  seek.reverse = reverse;
              }
          
              seek.limit = queryLimit ?? 5;
              queryCustomizer.seek = seek;
          
              if (mask != null) {
                  queryCustomizer.mask = mask;
              }
          
              wallShelfRequest['queryCustomizer'] = queryCustomizer.toJson();
          
              List<dynamic> fruitInfoListResponse = await locator<JudoApiClient>().testTransientRangeWallShelfGetRangeReferenceFruits(input: wallShelfRequest);
          
              return fruitInfoListResponse
                          .map<FruitInfoStore>(ActorRepositoryStoreMapper.createFruitInfoStoreFromTestTransientRangeFruitInfo)
                          .toList();
          }





}
