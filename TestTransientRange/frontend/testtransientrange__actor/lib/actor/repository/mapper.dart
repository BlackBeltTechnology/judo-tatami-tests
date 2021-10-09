//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'mapper.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/repository_store_mapper.dart.hbs
// Application: TestTransientRange::Actor

part of actor.repository;

class ActorRepositoryStoreMapper {

  // MAPPERS FOR FruitInfo
  static FruitInfoStore createFruitInfoStoreFromTestTransientRangeFruitInfo(dynamic fruitInfo) {
    if (fruitInfo == null) {
      return null;
    }
    var store = FruitInfoStore();
    mapTestTransientRangeFruitInfoToFruitInfoStore(fruitInfo, store);
    return store;
  }

  static void mapTestTransientRangeFruitInfoToFruitInfoStore(dynamic fruitInfo, FruitInfoStore store) {
    // Identifier
    store.internal__identifier = fruitInfo['__identifier'];
    store.internal__signedIdentifier = fruitInfo['__signedIdentifier'];
    store.internal__referenceIdentifier = fruitInfo['__referenceId'];
    store.internal__updatable = fruitInfo['__updateable'];
    store.internal__deletable = fruitInfo['__deleteable'];

    // Attributes
            store.quantity = fruitInfo['quantity'];
            store.type = fruitInfo['type'];
    // Relations
  }

  static dynamic createTestTransientRangeFruitInfoFromFruitInfoStore(FruitInfoStore store) {
    if (store == null) {
      return null;
    }
    var fruitInfo = {};
    mapFruitInfoStoreToTestTransientRangeFruitInfo(store, fruitInfo);
    return fruitInfo;
  }

  static void mapFruitInfoStoreToTestTransientRangeFruitInfo(FruitInfoStore store, dynamic fruitInfo) {
        fruitInfo['__identifier'] = store.internal__identifier;
        fruitInfo['__signedIdentifier'] = store.internal__signedIdentifier;
        fruitInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
            fruitInfo['quantity'] = store.quantity;
            fruitInfo['type'] = store.type;
    // Relations

  }


  // For rangeable handling

  static dynamic createTestTransientRangeOptionalTransferobjecttypesFruitInfo(FruitInfoStore store) {
    if (store == null) {
      return null;
    }
    var optionalFruitInfo = {};
    optionalFruitInfo['__identifier'] = store.internal__identifier;
    optionalFruitInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalFruitInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
                optionalFruitInfo['quantity'] = store.quantity;
                optionalFruitInfo['type'] = store.type;

    // Relations
    return optionalFruitInfo;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR WallShelf
  static WallShelfStore createWallShelfStoreFromTestTransientRangeWallShelf(dynamic wallShelf) {
    if (wallShelf == null) {
      return null;
    }
    var store = WallShelfStore();
    mapTestTransientRangeWallShelfToWallShelfStore(wallShelf, store);
    return store;
  }

  static void mapTestTransientRangeWallShelfToWallShelfStore(dynamic wallShelf, WallShelfStore store) {
    // Identifier
    // Attributes
            if (wallShelf['size'] != null) {
                store.size = enumFromString<TypesSize>(TypesSize.values, wallShelf['size']);
            }
    // Relations
            if (wallShelf['fruits'] != null) {
                      store.fruits.addAll(wallShelf['fruits'].map<FruitInfoStore>((fruitInfo) {
                        var store = FruitInfoStore();
                        mapTestTransientRangeFruitInfoToFruitInfoStore(fruitInfo, store);
                        return store;
                      }).toList());
            }
  }

  static dynamic createTestTransientRangeWallShelfFromWallShelfStore(WallShelfStore store) {
    if (store == null) {
      return null;
    }
    var wallShelf = {};
    mapWallShelfStoreToTestTransientRangeWallShelf(store, wallShelf);
    return wallShelf;
  }

  static void mapWallShelfStoreToTestTransientRangeWallShelf(WallShelfStore store, dynamic wallShelf) {
    // Attributes
            if (store.size != null) {
                wallShelf['size'] = store.size.toString().split('.').last;
            }
    // Relations
                if (store.fruits != null) {
                          wallShelf['fruits'] = store.fruits.map<dynamic>(createTestTransientRangeFruitInfoFromFruitInfoStore).toList();
                }

  }


  // For rangeable handling
          static dynamic createTestTransientRangeExtensionGetRangeInputWallShelfFruitsFromWallShelfStore(WallShelfStore store) {
            if (store == null) {
              return null;
            }
            var wallShelf = {};
            mapWallShelfStoreToTestTransientRangeExtensionGetRangeInputWallShelfFruits(wallShelf, store);
            return wallShelf;
          }

          static void mapWallShelfStoreToTestTransientRangeExtensionGetRangeInputWallShelfFruits(dynamic wallShelf, WallShelfStore store) {
            var optionalWallShelf = createTestTransientRangeOptionalTransferobjecttypesWallShelf(store);

            wallShelf['owner'] = optionalWallShelf;
          }

  static dynamic createTestTransientRangeOptionalTransferobjecttypesWallShelf(WallShelfStore store) {
    if (store == null) {
      return null;
    }
    var optionalWallShelf = {};
    // Attributes
                if (store.size != null) {
                    optionalWallShelf['size'] = store.size.toString().split('.').last;
                }

    // Relations
                if (store.fruits != null) {
                        optionalWallShelf['fruits'] = store.fruits.map<dynamic>(createTestTransientRangeOptionalTransferobjecttypesFruitInfo).toList();
                }
    return optionalWallShelf;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR Window
  static WindowStore createWindowStoreFromTestTransientRangeWindow(dynamic window) {
    if (window == null) {
      return null;
    }
    var store = WindowStore();
    mapTestTransientRangeWindowToWindowStore(window, store);
    return store;
  }

  static void mapTestTransientRangeWindowToWindowStore(dynamic window, WindowStore store) {
    // Identifier
    store.internal__identifier = window['__identifier'];
    store.internal__signedIdentifier = window['__signedIdentifier'];
    store.internal__referenceIdentifier = window['__referenceId'];
    store.internal__updatable = window['__updateable'];
    store.internal__deletable = window['__deleteable'];

    // Attributes
            store.city = window['city'];
            store.sum = window['sum'];
    // Relations
  }

  static dynamic createTestTransientRangeWindowFromWindowStore(WindowStore store) {
    if (store == null) {
      return null;
    }
    var window = {};
    mapWindowStoreToTestTransientRangeWindow(store, window);
    return window;
  }

  static void mapWindowStoreToTestTransientRangeWindow(WindowStore store, dynamic window) {
        window['__identifier'] = store.internal__identifier;
        window['__signedIdentifier'] = store.internal__signedIdentifier;
        window['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
            window['city'] = store.city;
            window['sum'] = store.sum;
    // Relations

  }

          static dynamic createTestTransientRangeWindowForCreateAndUpdateFromWindowStore(WindowStore store) {
            var window = {};
            mapWindowStoreToTestTransientRangeWindowForCreateAndUpdate(store, window);
            return window;
          }

          static void mapWindowStoreToTestTransientRangeWindowForCreateAndUpdate(WindowStore store, dynamic window) {
            // Identifier
            window['__referenceId'] = store.internal__referenceIdentifier;
            window['__signedIdentifier'] = store.internal__signedIdentifier;

            // Attributes
                            window['city'] = store.city;
                            window['sum'] = store.sum;
            // Relations
          }

  // For rangeable handling

  static dynamic createTestTransientRangeOptionalTransferobjecttypesWindow(WindowStore store) {
    if (store == null) {
      return null;
    }
    var optionalWindow = {};
    optionalWindow['__identifier'] = store.internal__identifier;
    optionalWindow['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalWindow['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
                optionalWindow['city'] = store.city;
                optionalWindow['sum'] = store.sum;

    // Relations
    return optionalWindow;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

}
