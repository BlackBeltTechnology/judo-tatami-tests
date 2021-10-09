//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'mapper.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/repository_store_mapper.dart.hbs
// Application: TestReadOnly::Actor

part of actor.repository;

class ActorRepositoryStoreMapper {
  // MAPPERS FOR ColourInfo
  static ColourInfoStore createColourInfoStoreFromTestReadOnlyColourInfo(dynamic colourInfo) {
    if (colourInfo == null) {
      return null;
    }
    var store = ColourInfoStore();
    mapTestReadOnlyColourInfoToColourInfoStore(colourInfo, store);
    return store;
  }

  static void mapTestReadOnlyColourInfoToColourInfoStore(dynamic colourInfo, ColourInfoStore store) {
    // Identifier
    store.internal__identifier = colourInfo['__identifier'];
    store.internal__signedIdentifier = colourInfo['__signedIdentifier'];
    store.internal__referenceIdentifier = colourInfo['__referenceId'];
    store.internal__updatable = colourInfo['__updateable'];
    store.internal__deletable = colourInfo['__deleteable'];

    // Attributes
    store.blue = colourInfo['blue'];
    store.green = colourInfo['green'];
    store.name = colourInfo['name'];
    store.red = colourInfo['red'];
    // Relations
    if (colourInfo['doorInfo'] != null) {
      store.doorInfo.addAll(colourInfo['doorInfo'].map<DoorInfoStore>((doorInfo) {
        var store = DoorInfoStore();
        mapTestReadOnlyDoorInfoToDoorInfoStore(doorInfo, store);
        return store;
      }).toList());
    }
  }

  static dynamic createTestReadOnlyColourInfoFromColourInfoStore(ColourInfoStore store) {
    if (store == null) {
      return null;
    }
    var colourInfo = {};
    mapColourInfoStoreToTestReadOnlyColourInfo(store, colourInfo);
    return colourInfo;
  }

  static void mapColourInfoStoreToTestReadOnlyColourInfo(ColourInfoStore store, dynamic colourInfo) {
    colourInfo['__identifier'] = store.internal__identifier;
    colourInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    colourInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    colourInfo['blue'] = store.blue;
    colourInfo['green'] = store.green;
    colourInfo['name'] = store.name;
    colourInfo['red'] = store.red;
    // Relations
    if (store.doorInfo != null) {
      colourInfo['doorInfo'] = store.doorInfo.map<dynamic>(createTestReadOnlyDoorInfoFromDoorInfoStore).toList();
    }
  }

  static dynamic createTestReadOnlyColourInfoForCreateAndUpdateFromColourInfoStore(ColourInfoStore store) {
    var colourInfo = {};
    mapColourInfoStoreToTestReadOnlyColourInfoForCreateAndUpdate(store, colourInfo);
    return colourInfo;
  }

  static void mapColourInfoStoreToTestReadOnlyColourInfoForCreateAndUpdate(ColourInfoStore store, dynamic colourInfo) {
    // Identifier
    colourInfo['__referenceId'] = store.internal__referenceIdentifier;
    colourInfo['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    colourInfo['blue'] = store.blue;
    colourInfo['green'] = store.green;
    colourInfo['name'] = store.name;
    colourInfo['red'] = store.red;
    // Relations
  }

  // For rangeable handling
  static dynamic createTestReadOnlyExtensionGetRangeInputColourInfoDoorInfoFromColourInfoStore(ColourInfoStore store) {
    if (store == null) {
      return null;
    }
    var colourInfo = {};
    mapColourInfoStoreToTestReadOnlyExtensionGetRangeInputColourInfoDoorInfo(colourInfo, store);
    return colourInfo;
  }

  static void mapColourInfoStoreToTestReadOnlyExtensionGetRangeInputColourInfoDoorInfo(dynamic colourInfo, ColourInfoStore store) {
    var optionalColourInfo = createTestReadOnlyOptionalTransferobjecttypesColourInfo(store);

    colourInfo['owner'] = optionalColourInfo;
  }

  static dynamic createTestReadOnlyOptionalTransferobjecttypesColourInfo(ColourInfoStore store) {
    if (store == null) {
      return null;
    }
    var optionalColourInfo = {};
    optionalColourInfo['__identifier'] = store.internal__identifier;
    optionalColourInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalColourInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalColourInfo['blue'] = store.blue;
    optionalColourInfo['green'] = store.green;
    optionalColourInfo['name'] = store.name;
    optionalColourInfo['red'] = store.red;

    // Relations
    if (store.doorInfo != null) {
      optionalColourInfo['doorInfo'] = store.doorInfo.map<dynamic>(createTestReadOnlyOptionalTransferobjecttypesDoorInfo).toList();
    }
    return optionalColourInfo;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR DoorInfo
  static DoorInfoStore createDoorInfoStoreFromTestReadOnlyDoorInfo(dynamic doorInfo) {
    if (doorInfo == null) {
      return null;
    }
    var store = DoorInfoStore();
    mapTestReadOnlyDoorInfoToDoorInfoStore(doorInfo, store);
    return store;
  }

  static void mapTestReadOnlyDoorInfoToDoorInfoStore(dynamic doorInfo, DoorInfoStore store) {
    // Identifier
    store.internal__identifier = doorInfo['__identifier'];
    store.internal__signedIdentifier = doorInfo['__signedIdentifier'];
    store.internal__referenceIdentifier = doorInfo['__referenceId'];
    store.internal__updatable = doorInfo['__updateable'];
    store.internal__deletable = doorInfo['__deleteable'];

    // Attributes
    if (doorInfo['material'] != null) {
      store.material = enumFromString<TestReadOnlyMaterial>(TestReadOnlyMaterial.values, doorInfo['material']);
    }
    store.selectMaterial = doorInfo['selectMaterial'];
    store.sign = doorInfo['sign'];
    // Relations
  }

  static dynamic createTestReadOnlyDoorInfoFromDoorInfoStore(DoorInfoStore store) {
    if (store == null) {
      return null;
    }
    var doorInfo = {};
    mapDoorInfoStoreToTestReadOnlyDoorInfo(store, doorInfo);
    return doorInfo;
  }

  static void mapDoorInfoStoreToTestReadOnlyDoorInfo(DoorInfoStore store, dynamic doorInfo) {
    doorInfo['__identifier'] = store.internal__identifier;
    doorInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    doorInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    if (store.material != null) {
      doorInfo['material'] = store.material.toString().split('.').last;
    }
    doorInfo['selectMaterial'] = store.selectMaterial;
    doorInfo['sign'] = store.sign;
    // Relations
  }

  static dynamic createTestReadOnlyDoorInfoForCreateAndUpdateFromDoorInfoStore(DoorInfoStore store) {
    var doorInfo = {};
    mapDoorInfoStoreToTestReadOnlyDoorInfoForCreateAndUpdate(store, doorInfo);
    return doorInfo;
  }

  static void mapDoorInfoStoreToTestReadOnlyDoorInfoForCreateAndUpdate(DoorInfoStore store, dynamic doorInfo) {
    // Identifier
    doorInfo['__referenceId'] = store.internal__referenceIdentifier;
    doorInfo['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    if (store.material != null) {
      doorInfo['material'] = store.material.toString().split('.').last;
    }
    doorInfo['selectMaterial'] = store.selectMaterial;
    doorInfo['sign'] = store.sign;
    // Relations
  }

  // For rangeable handling

  static dynamic createTestReadOnlyOptionalTransferobjecttypesDoorInfo(DoorInfoStore store) {
    if (store == null) {
      return null;
    }
    var optionalDoorInfo = {};
    optionalDoorInfo['__identifier'] = store.internal__identifier;
    optionalDoorInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalDoorInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    if (store.material != null) {
      optionalDoorInfo['material'] = store.material.toString().split('.').last;
    }
    optionalDoorInfo['selectMaterial'] = store.selectMaterial;
    optionalDoorInfo['sign'] = store.sign;

    // Relations
    return optionalDoorInfo;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR FurnitureInfo
  static FurnitureInfoStore createFurnitureInfoStoreFromTestReadOnlyFurnitureInfo(dynamic furnitureInfo) {
    if (furnitureInfo == null) {
      return null;
    }
    var store = FurnitureInfoStore();
    mapTestReadOnlyFurnitureInfoToFurnitureInfoStore(furnitureInfo, store);
    return store;
  }

  static void mapTestReadOnlyFurnitureInfoToFurnitureInfoStore(dynamic furnitureInfo, FurnitureInfoStore store) {
    // Identifier
    store.internal__identifier = furnitureInfo['__identifier'];
    store.internal__signedIdentifier = furnitureInfo['__signedIdentifier'];
    store.internal__referenceIdentifier = furnitureInfo['__referenceId'];
    store.internal__updatable = furnitureInfo['__updateable'];
    store.internal__deletable = furnitureInfo['__deleteable'];

    // Attributes
    if (furnitureInfo['material'] != null) {
      store.material = enumFromString<TestReadOnlyMaterial>(TestReadOnlyMaterial.values, furnitureInfo['material']);
    }
    store.name = furnitureInfo['name'];
    store.price = furnitureInfo['price'];
    store.selectMaterial = furnitureInfo['selectMaterial'];
    // Relations
  }

  static dynamic createTestReadOnlyFurnitureInfoFromFurnitureInfoStore(FurnitureInfoStore store) {
    if (store == null) {
      return null;
    }
    var furnitureInfo = {};
    mapFurnitureInfoStoreToTestReadOnlyFurnitureInfo(store, furnitureInfo);
    return furnitureInfo;
  }

  static void mapFurnitureInfoStoreToTestReadOnlyFurnitureInfo(FurnitureInfoStore store, dynamic furnitureInfo) {
    furnitureInfo['__identifier'] = store.internal__identifier;
    furnitureInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    furnitureInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    if (store.material != null) {
      furnitureInfo['material'] = store.material.toString().split('.').last;
    }
    furnitureInfo['name'] = store.name;
    furnitureInfo['price'] = store.price;
    furnitureInfo['selectMaterial'] = store.selectMaterial;
    // Relations
  }

  static dynamic createTestReadOnlyFurnitureInfoForCreateAndUpdateFromFurnitureInfoStore(FurnitureInfoStore store) {
    var furnitureInfo = {};
    mapFurnitureInfoStoreToTestReadOnlyFurnitureInfoForCreateAndUpdate(store, furnitureInfo);
    return furnitureInfo;
  }

  static void mapFurnitureInfoStoreToTestReadOnlyFurnitureInfoForCreateAndUpdate(FurnitureInfoStore store, dynamic furnitureInfo) {
    // Identifier
    furnitureInfo['__referenceId'] = store.internal__referenceIdentifier;
    furnitureInfo['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    if (store.material != null) {
      furnitureInfo['material'] = store.material.toString().split('.').last;
    }
    furnitureInfo['name'] = store.name;
    furnitureInfo['price'] = store.price;
    furnitureInfo['selectMaterial'] = store.selectMaterial;
    // Relations
  }

  // For rangeable handling

  static dynamic createTestReadOnlyOptionalTransferobjecttypesFurnitureInfo(FurnitureInfoStore store) {
    if (store == null) {
      return null;
    }
    var optionalFurnitureInfo = {};
    optionalFurnitureInfo['__identifier'] = store.internal__identifier;
    optionalFurnitureInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalFurnitureInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    if (store.material != null) {
      optionalFurnitureInfo['material'] = store.material.toString().split('.').last;
    }
    optionalFurnitureInfo['name'] = store.name;
    optionalFurnitureInfo['price'] = store.price;
    optionalFurnitureInfo['selectMaterial'] = store.selectMaterial;

    // Relations
    return optionalFurnitureInfo;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR RoomInfo
  static RoomInfoStore createRoomInfoStoreFromTestReadOnlyRoomInfo(dynamic roomInfo) {
    if (roomInfo == null) {
      return null;
    }
    var store = RoomInfoStore();
    mapTestReadOnlyRoomInfoToRoomInfoStore(roomInfo, store);
    return store;
  }

  static void mapTestReadOnlyRoomInfoToRoomInfoStore(dynamic roomInfo, RoomInfoStore store) {
    // Identifier
    store.internal__identifier = roomInfo['__identifier'];
    store.internal__signedIdentifier = roomInfo['__signedIdentifier'];
    store.internal__referenceIdentifier = roomInfo['__referenceId'];
    store.internal__updatable = roomInfo['__updateable'];
    store.internal__deletable = roomInfo['__deleteable'];

    // Attributes
    store.area = roomInfo['area'];
    store.built = roomInfo['built'] != null ? DateTime.tryParse(roomInfo['built']) : null;
    store.cozy = roomInfo['cozy'];
    store.feedbackAllowed = roomInfo['feedbackAllowed'];
    store.furnished = roomInfo['furnished'] != null ? DateTime.tryParse(roomInfo['furnished']) : null;
    store.goodbye = roomInfo['goodbye'];
    store.happyFeedback = roomInfo['happyFeedback'];
    store.message = roomInfo['message'];
    store.moreInfo = roomInfo['moreInfo'];
    store.name = roomInfo['name'];
    store.sadFeedback = roomInfo['sadFeedback'];
    store.style = roomInfo['style'];
    store.uncomfy = roomInfo['uncomfy'];
    store.updateDoors = roomInfo['updateDoors'];
    store.welcome = roomInfo['welcome'];
    // Relations
    if (roomInfo['backDoor'] != null) {
      var backDoor = DoorInfoStore();
      mapTestReadOnlyDoorInfoToDoorInfoStore(roomInfo['backDoor'], backDoor);
      store.setBackDoor(backDoor);
    }
    if (roomInfo['colours'] != null) {
      store.colours.addAll(roomInfo['colours'].map<ColourInfoStore>((colourInfo) {
        var store = ColourInfoStore();
        mapTestReadOnlyColourInfoToColourInfoStore(colourInfo, store);
        return store;
      }).toList());
    }
    if (roomInfo['frontDoor'] != null) {
      var frontDoor = DoorInfoStore();
      mapTestReadOnlyDoorInfoToDoorInfoStore(roomInfo['frontDoor'], frontDoor);
      store.setFrontDoor(frontDoor);
    }
    if (roomInfo['furnitures'] != null) {
      store.furnitures.addAll(roomInfo['furnitures'].map<FurnitureInfoStore>((furnitureInfo) {
        var store = FurnitureInfoStore();
        mapTestReadOnlyFurnitureInfoToFurnitureInfoStore(furnitureInfo, store);
        return store;
      }).toList());
    }
  }

  static dynamic createTestReadOnlyRoomInfoFromRoomInfoStore(RoomInfoStore store) {
    if (store == null) {
      return null;
    }
    var roomInfo = {};
    mapRoomInfoStoreToTestReadOnlyRoomInfo(store, roomInfo);
    return roomInfo;
  }

  static void mapRoomInfoStoreToTestReadOnlyRoomInfo(RoomInfoStore store, dynamic roomInfo) {
    roomInfo['__identifier'] = store.internal__identifier;
    roomInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    roomInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    roomInfo['area'] = store.area;
    if (store.built != null) {
      roomInfo['built'] = store.built.toIso8601String();
    }
    roomInfo['cozy'] = store.cozy;
    roomInfo['feedbackAllowed'] = store.feedbackAllowed;
    if (store.furnished != null) {
      roomInfo['furnished'] = store.furnished.toIso8601String().substring(0, 10);
    }
    roomInfo['goodbye'] = store.goodbye;
    roomInfo['happyFeedback'] = store.happyFeedback;
    roomInfo['message'] = store.message;
    roomInfo['moreInfo'] = store.moreInfo;
    roomInfo['name'] = store.name;
    roomInfo['sadFeedback'] = store.sadFeedback;
    roomInfo['style'] = store.style;
    roomInfo['uncomfy'] = store.uncomfy;
    roomInfo['updateDoors'] = store.updateDoors;
    roomInfo['welcome'] = store.welcome;
    // Relations
    if (store.backDoor != null) {
      roomInfo['backDoor'] = createTestReadOnlyDoorInfoFromDoorInfoStore(store.backDoor);
    }
    if (store.colours != null) {
      roomInfo['colours'] = store.colours.map<dynamic>(createTestReadOnlyColourInfoFromColourInfoStore).toList();
    }
    if (store.frontDoor != null) {
      roomInfo['frontDoor'] = createTestReadOnlyDoorInfoFromDoorInfoStore(store.frontDoor);
    }
    if (store.furnitures != null) {
      roomInfo['furnitures'] = store.furnitures.map<dynamic>(createTestReadOnlyFurnitureInfoFromFurnitureInfoStore).toList();
    }
  }

  static dynamic createTestReadOnlyRoomInfoForCreateAndUpdateFromRoomInfoStore(RoomInfoStore store) {
    var roomInfo = {};
    mapRoomInfoStoreToTestReadOnlyRoomInfoForCreateAndUpdate(store, roomInfo);
    return roomInfo;
  }

  static void mapRoomInfoStoreToTestReadOnlyRoomInfoForCreateAndUpdate(RoomInfoStore store, dynamic roomInfo) {
    // Identifier
    roomInfo['__referenceId'] = store.internal__referenceIdentifier;
    roomInfo['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    roomInfo['area'] = store.area;
    if (store.built != null) {
      roomInfo['built'] = store.built.toIso8601String();
    }
    roomInfo['cozy'] = store.cozy;
    roomInfo['feedbackAllowed'] = store.feedbackAllowed;
    if (store.furnished != null) {
      roomInfo['furnished'] = store.furnished.toIso8601String().substring(0, 10);
    }
    roomInfo['happyFeedback'] = store.happyFeedback;
    roomInfo['message'] = store.message;
    roomInfo['moreInfo'] = store.moreInfo;
    roomInfo['name'] = store.name;
    roomInfo['sadFeedback'] = store.sadFeedback;
    roomInfo['style'] = store.style;
    roomInfo['uncomfy'] = store.uncomfy;
    roomInfo['updateDoors'] = store.updateDoors;
    // Relations
    if (store.backDoor != null) {
      roomInfo['backDoor'] = createTestReadOnlyOptionalTransferobjecttypesDoorInfo(store.backDoor);
    }
    if (store.colours != null) {
      roomInfo['colours'] = store.colours.map<dynamic>((store) {
        return createTestReadOnlyOptionalTransferobjecttypesColourInfo(store);
      }).toList();
    }
    if (store.frontDoor != null) {
      roomInfo['frontDoor'] = createTestReadOnlyOptionalTransferobjecttypesDoorInfo(store.frontDoor);
    }
    if (store.furnitures != null) {
      roomInfo['furnitures'] = store.furnitures.map<dynamic>((store) {
        return createTestReadOnlyOptionalTransferobjecttypesFurnitureInfo(store);
      }).toList();
    }
  }

  // For rangeable handling
  static dynamic createTestReadOnlyExtensionGetRangeInputRoomInfoBackDoorFromRoomInfoStore(RoomInfoStore store) {
    if (store == null) {
      return null;
    }
    var roomInfo = {};
    mapRoomInfoStoreToTestReadOnlyExtensionGetRangeInputRoomInfoBackDoor(roomInfo, store);
    return roomInfo;
  }

  static void mapRoomInfoStoreToTestReadOnlyExtensionGetRangeInputRoomInfoBackDoor(dynamic roomInfo, RoomInfoStore store) {
    var optionalRoomInfo = createTestReadOnlyOptionalTransferobjecttypesRoomInfo(store);

    roomInfo['owner'] = optionalRoomInfo;
  }

  static dynamic createTestReadOnlyExtensionGetRangeInputRoomInfoColoursFromRoomInfoStore(RoomInfoStore store) {
    if (store == null) {
      return null;
    }
    var roomInfo = {};
    mapRoomInfoStoreToTestReadOnlyExtensionGetRangeInputRoomInfoColours(roomInfo, store);
    return roomInfo;
  }

  static void mapRoomInfoStoreToTestReadOnlyExtensionGetRangeInputRoomInfoColours(dynamic roomInfo, RoomInfoStore store) {
    var optionalRoomInfo = createTestReadOnlyOptionalTransferobjecttypesRoomInfo(store);

    roomInfo['owner'] = optionalRoomInfo;
  }

  static dynamic createTestReadOnlyExtensionGetRangeInputRoomInfoFrontDoorFromRoomInfoStore(RoomInfoStore store) {
    if (store == null) {
      return null;
    }
    var roomInfo = {};
    mapRoomInfoStoreToTestReadOnlyExtensionGetRangeInputRoomInfoFrontDoor(roomInfo, store);
    return roomInfo;
  }

  static void mapRoomInfoStoreToTestReadOnlyExtensionGetRangeInputRoomInfoFrontDoor(dynamic roomInfo, RoomInfoStore store) {
    var optionalRoomInfo = createTestReadOnlyOptionalTransferobjecttypesRoomInfo(store);

    roomInfo['owner'] = optionalRoomInfo;
  }

  static dynamic createTestReadOnlyExtensionGetRangeInputRoomInfoFurnituresFromRoomInfoStore(RoomInfoStore store) {
    if (store == null) {
      return null;
    }
    var roomInfo = {};
    mapRoomInfoStoreToTestReadOnlyExtensionGetRangeInputRoomInfoFurnitures(roomInfo, store);
    return roomInfo;
  }

  static void mapRoomInfoStoreToTestReadOnlyExtensionGetRangeInputRoomInfoFurnitures(dynamic roomInfo, RoomInfoStore store) {
    var optionalRoomInfo = createTestReadOnlyOptionalTransferobjecttypesRoomInfo(store);

    roomInfo['owner'] = optionalRoomInfo;
  }

  static dynamic createTestReadOnlyOptionalTransferobjecttypesRoomInfo(RoomInfoStore store) {
    if (store == null) {
      return null;
    }
    var optionalRoomInfo = {};
    optionalRoomInfo['__identifier'] = store.internal__identifier;
    optionalRoomInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalRoomInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalRoomInfo['area'] = store.area;
    if (store.built != null) {
      optionalRoomInfo['built'] = store.built.toIso8601String();
    }
    optionalRoomInfo['cozy'] = store.cozy;
    optionalRoomInfo['feedbackAllowed'] = store.feedbackAllowed;
    if (store.furnished != null) {
      optionalRoomInfo['furnished'] = store.furnished.toIso8601String().substring(0, 10);
    }
    optionalRoomInfo['goodbye'] = store.goodbye;
    optionalRoomInfo['happyFeedback'] = store.happyFeedback;
    optionalRoomInfo['message'] = store.message;
    optionalRoomInfo['moreInfo'] = store.moreInfo;
    optionalRoomInfo['name'] = store.name;
    optionalRoomInfo['sadFeedback'] = store.sadFeedback;
    optionalRoomInfo['style'] = store.style;
    optionalRoomInfo['uncomfy'] = store.uncomfy;
    optionalRoomInfo['updateDoors'] = store.updateDoors;
    optionalRoomInfo['welcome'] = store.welcome;

    // Relations
    if (store.backDoor != null) {
      optionalRoomInfo['backDoor'] = createTestReadOnlyOptionalTransferobjecttypesDoorInfo(store.backDoor);
    }
    if (store.colours != null) {
      optionalRoomInfo['colours'] = store.colours.map<dynamic>(createTestReadOnlyOptionalTransferobjecttypesColourInfo).toList();
    }
    if (store.frontDoor != null) {
      optionalRoomInfo['frontDoor'] = createTestReadOnlyOptionalTransferobjecttypesDoorInfo(store.frontDoor);
    }
    if (store.furnitures != null) {
      optionalRoomInfo['furnitures'] = store.furnitures.map<dynamic>(createTestReadOnlyOptionalTransferobjecttypesFurnitureInfo).toList();
    }
    return optionalRoomInfo;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

}
