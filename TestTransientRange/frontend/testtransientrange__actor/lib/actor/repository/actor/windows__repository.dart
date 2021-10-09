//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: #application.relationTypes
// Path expression: #repositoryRelationPath(#application.actor,#self)
// Overwrite: true
// Template name: flutter/lib/repositories/repository_relation.dart.hbs
// Application: TestTransientRange::Actor
//
//   Relation: windows
//   Relation owner: TestTransientRange::Actor
//   Relation target: TestTransientRange::Window
//   Access: true
//
//    Relation: TestTransientRange::Actor.windows (TestTransientRange::Window) behaviours:  LIST  CREATE  VALIDATE_CREATE  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE 
//    TransferObject: TestTransientRange::Window behaviours:  REFRESH  UPDATE  VALIDATE_UPDATE  DELETE  TEMPLATE 

part of actor.repository;

class ActorRepositoryForWindows {
            /// GET Collection (Access)
            Future<List<WindowStore>> testTransientRangeActorWindowsList({ String sortColumn, bool sortAscending, List<FilterStore> filterStoreList, int queryLimit, String mask, WindowStore lastItem, bool reverse }) async {
                var queryCustomizer = TestTransientRangeExtensionQueryCustomizerWindow();
                var seek = TestTransientRangeExtensionSeekWindow();
            
                    var orderBy = TestTransientRangeExtensionOrderingTypeWindow();
            
                    // Sort Attributes
                    if (sortColumn != null) {
                        orderBy.attribute = TestTransientRangeExtensionOrderingTypeWindowAttributeEnum.values.firstWhere((element) => element.toString().split('.').last == sortColumn, orElse: () => null);
            
                        if (orderBy.attribute != null) {
                            orderBy.descending = sortAscending == null ? false : !sortAscending;
                            queryCustomizer.orderBy = [orderBy];
                        }
                    }
            
                    if (filterStoreList != null && filterStoreList.isNotEmpty) {
                        filterStoreList.forEach((element) {
            
                        if (element.filterValue == null ) return;
                                    if (element.attributeName.uncapitalize() == 'city') {
                                        var filter = repository_filters[filter_key.String](element);
                                        queryCustomizer.city.add(filter);
                                    }
                                    if (element.attributeName.uncapitalize() == 'sum') {
                                        var filter = repository_filters[filter_key.Integer](element);
                                        queryCustomizer.sum.add(filter);
                                    }
                        });
                    }
            
                if (reverse != null && lastItem != null) {
                    seek.lastItem = ActorRepositoryStoreMapper.createTestTransientRangeOptionalTransferobjecttypesWindow(lastItem);
                    seek.reverse = reverse;
                }
            
                seek.limit = queryLimit ?? 5;
                queryCustomizer.seek = seek;
            
                if (mask != null) {
                    queryCustomizer.mask = mask;
                }
            
                List<dynamic> windowListResponse = await locator<JudoApiClient>().testTransientRangeActorListWindows(null, input: queryCustomizer.toJson());
                return windowListResponse
                    .map<WindowStore>(ActorRepositoryStoreMapper.createWindowStoreFromTestTransientRangeWindow)
                    .toList();
            }

        /// CREATE (Access)
        Future<WindowStore> testTransientRangeActorWindowsCreate(WindowStore target) async {
            final windowForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestTransientRangeWindowForCreateAndUpdateFromWindowStore(target);
            final windowResponse = await locator<JudoApiClient>().testTransientRangeActorCreateInstanceWindows(null, windowForCreateAndUpdateRequest);
            return ActorRepositoryStoreMapper.createWindowStoreFromTestTransientRangeWindow(windowResponse);
        }

      /// VALIDATE CREATE (Access)
      Future<WindowStore> testTransientRangeActorWindowsValidateForCreate(WindowStore target) async {
          final windowForCreateAndUpdateRequest = ActorRepositoryStoreMapper.createTestTransientRangeWindowForCreateAndUpdateFromWindowStore(target);
          final windowResponse = await locator<JudoApiClient>().testTransientRangeActorValidateCreateInstanceWindows(null, windowForCreateAndUpdateRequest);
          return ActorRepositoryStoreMapper.createWindowStoreFromTestTransientRangeWindow(windowResponse);
      }

          /// DELETE (Access)
          Future<void> testTransientRangeActorWindowsDelete(WindowStore target) async {
              return await locator<ActorRepository>().testTransientRangeWindowDelete(target);
          }

          /// UPDATE  (Access)
          Future<WindowStore> testTransientRangeActorWindowsUpdate(WindowStore target) async {
              return await locator<ActorRepository>().testTransientRangeWindowUpdate(target);
          }

  // Target relations
}
