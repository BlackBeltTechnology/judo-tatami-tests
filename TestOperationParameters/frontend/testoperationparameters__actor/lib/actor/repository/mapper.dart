//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'mapper.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/repository_store_mapper.dart.hbs
// Application: TestOperationParameters::Actor

part of actor.repository;

class ActorRepositoryStoreMapper {
  // MAPPERS FOR Bouquet
  static BouquetStore createBouquetStoreFromTestOperationParametersBouquet(dynamic bouquet) {
    if (bouquet == null) {
      return null;
    }
    var store = BouquetStore();
    mapTestOperationParametersBouquetToBouquetStore(bouquet, store);
    return store;
  }

  static void mapTestOperationParametersBouquetToBouquetStore(dynamic bouquet, BouquetStore store) {
    // Identifier
    store.internal__identifier = bouquet['__identifier'];
    store.internal__signedIdentifier = bouquet['__signedIdentifier'];
    store.internal__referenceIdentifier = bouquet['__referenceId'];
    store.internal__updatable = bouquet['__updateable'];
    store.internal__deletable = bouquet['__deleteable'];

    // Attributes
    store.pretty = bouquet['pretty'];
    // Relations
    if (bouquet['decoration'] != null) {
      var decoration = DecorationStore();
      mapTestOperationParametersDecorationToDecorationStore(bouquet['decoration'], decoration);
      store.setDecoration(decoration);
    }
    if (bouquet['flowers'] != null) {
      store.flowers.addAll(bouquet['flowers'].map<FlowerStore>((flower) {
        var store = FlowerStore();
        mapTestOperationParametersFlowerToFlowerStore(flower, store);
        return store;
      }).toList());
    }
  }

  static dynamic createTestOperationParametersBouquetFromBouquetStore(BouquetStore store) {
    if (store == null) {
      return null;
    }
    var bouquet = {};
    mapBouquetStoreToTestOperationParametersBouquet(store, bouquet);
    return bouquet;
  }

  static void mapBouquetStoreToTestOperationParametersBouquet(BouquetStore store, dynamic bouquet) {
    bouquet['__identifier'] = store.internal__identifier;
    bouquet['__signedIdentifier'] = store.internal__signedIdentifier;
    bouquet['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    bouquet['pretty'] = store.pretty;
    // Relations
    if (store.decoration != null) {
      bouquet['decoration'] = createTestOperationParametersDecorationFromDecorationStore(store.decoration);
    }
    if (store.flowers != null) {
      bouquet['flowers'] = store.flowers.map<dynamic>(createTestOperationParametersFlowerFromFlowerStore).toList();
    }
  }

  // For rangeable handling

  static dynamic createTestOperationParametersOptionalTransferobjecttypesBouquet(BouquetStore store) {
    if (store == null) {
      return null;
    }
    var optionalBouquet = {};
    optionalBouquet['__identifier'] = store.internal__identifier;
    optionalBouquet['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalBouquet['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalBouquet['pretty'] = store.pretty;

    // Relations
    if (store.decoration != null) {
      optionalBouquet['decoration'] = createTestOperationParametersOptionalTransferobjecttypesDecoration(store.decoration);
    }
    if (store.flowers != null) {
      optionalBouquet['flowers'] = store.flowers.map<dynamic>(createTestOperationParametersOptionalTransferobjecttypesFlower).toList();
    }
    return optionalBouquet;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR BouquetPlan
  static BouquetPlanStore createBouquetPlanStoreFromTestOperationParametersBouquetPlan(dynamic bouquetPlan) {
    if (bouquetPlan == null) {
      return null;
    }
    var store = BouquetPlanStore();
    mapTestOperationParametersBouquetPlanToBouquetPlanStore(bouquetPlan, store);
    return store;
  }

  static void mapTestOperationParametersBouquetPlanToBouquetPlanStore(dynamic bouquetPlan, BouquetPlanStore store) {
    // Identifier
    // Attributes
    store.wrapperColour = bouquetPlan['wrapperColour'];
    // Relations
    if (bouquetPlan['flowers'] != null) {
      store.flowers.addAll(bouquetPlan['flowers'].map<FlowerInfoStore>((flowerInfo) {
        var store = FlowerInfoStore();
        mapTestOperationParametersFlowerInfoToFlowerInfoStore(flowerInfo, store);
        return store;
      }).toList());
    }
    if (bouquetPlan['roses'] != null) {
      store.roses.addAll(bouquetPlan['roses'].map<FlowerInfoStore>((flowerInfo) {
        var store = FlowerInfoStore();
        mapTestOperationParametersFlowerInfoToFlowerInfoStore(flowerInfo, store);
        return store;
      }).toList());
    }
  }

  static dynamic createTestOperationParametersBouquetPlanFromBouquetPlanStore(BouquetPlanStore store) {
    if (store == null) {
      return null;
    }
    var bouquetPlan = {};
    mapBouquetPlanStoreToTestOperationParametersBouquetPlan(store, bouquetPlan);
    return bouquetPlan;
  }

  static void mapBouquetPlanStoreToTestOperationParametersBouquetPlan(BouquetPlanStore store, dynamic bouquetPlan) {
    // Attributes
    bouquetPlan['wrapperColour'] = store.wrapperColour;
    // Relations
    if (store.flowers != null) {
      bouquetPlan['flowers'] = store.flowers.map<dynamic>(createTestOperationParametersFlowerInfoFromFlowerInfoStore).toList();
    }
  }

  // For rangeable handling

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR Decoration
  static DecorationStore createDecorationStoreFromTestOperationParametersDecoration(dynamic decoration) {
    if (decoration == null) {
      return null;
    }
    var store = DecorationStore();
    mapTestOperationParametersDecorationToDecorationStore(decoration, store);
    return store;
  }

  static void mapTestOperationParametersDecorationToDecorationStore(dynamic decoration, DecorationStore store) {
    // Identifier
    store.internal__identifier = decoration['__identifier'];
    store.internal__signedIdentifier = decoration['__signedIdentifier'];
    store.internal__referenceIdentifier = decoration['__referenceId'];
    store.internal__updatable = decoration['__updateable'];
    store.internal__deletable = decoration['__deleteable'];

    // Attributes
    store.name = decoration['name'];
    // Relations
  }

  static dynamic createTestOperationParametersDecorationFromDecorationStore(DecorationStore store) {
    if (store == null) {
      return null;
    }
    var decoration = {};
    mapDecorationStoreToTestOperationParametersDecoration(store, decoration);
    return decoration;
  }

  static void mapDecorationStoreToTestOperationParametersDecoration(DecorationStore store, dynamic decoration) {
    decoration['__identifier'] = store.internal__identifier;
    decoration['__signedIdentifier'] = store.internal__signedIdentifier;
    decoration['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    decoration['name'] = store.name;
    // Relations
  }

  // For rangeable handling

  static dynamic createTestOperationParametersOptionalTransferobjecttypesDecoration(DecorationStore store) {
    if (store == null) {
      return null;
    }
    var optionalDecoration = {};
    optionalDecoration['__identifier'] = store.internal__identifier;
    optionalDecoration['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalDecoration['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalDecoration['name'] = store.name;

    // Relations
    return optionalDecoration;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR Equipment
  static EquipmentStore createEquipmentStoreFromTestOperationParametersEquipment(dynamic equipment) {
    if (equipment == null) {
      return null;
    }
    var store = EquipmentStore();
    mapTestOperationParametersEquipmentToEquipmentStore(equipment, store);
    return store;
  }

  static void mapTestOperationParametersEquipmentToEquipmentStore(dynamic equipment, EquipmentStore store) {
    // Identifier
    store.internal__identifier = equipment['__identifier'];
    store.internal__signedIdentifier = equipment['__signedIdentifier'];
    store.internal__referenceIdentifier = equipment['__referenceId'];
    store.internal__updatable = equipment['__updateable'];
    store.internal__deletable = equipment['__deleteable'];

    // Attributes
    store.damaged = equipment['damaged'];
    store.idNumber = equipment['idNumber'];
    store.name = equipment['name'];
    // Relations
  }

  static dynamic createTestOperationParametersEquipmentFromEquipmentStore(EquipmentStore store) {
    if (store == null) {
      return null;
    }
    var equipment = {};
    mapEquipmentStoreToTestOperationParametersEquipment(store, equipment);
    return equipment;
  }

  static void mapEquipmentStoreToTestOperationParametersEquipment(EquipmentStore store, dynamic equipment) {
    equipment['__identifier'] = store.internal__identifier;
    equipment['__signedIdentifier'] = store.internal__signedIdentifier;
    equipment['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    equipment['damaged'] = store.damaged;
    equipment['idNumber'] = store.idNumber;
    equipment['name'] = store.name;
    // Relations
  }

  static dynamic createTestOperationParametersEquipmentForCreateAndUpdateFromEquipmentStore(EquipmentStore store) {
    var equipment = {};
    mapEquipmentStoreToTestOperationParametersEquipmentForCreateAndUpdate(store, equipment);
    return equipment;
  }

  static void mapEquipmentStoreToTestOperationParametersEquipmentForCreateAndUpdate(EquipmentStore store, dynamic equipment) {
    // Identifier
    equipment['__referenceId'] = store.internal__referenceIdentifier;
    equipment['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    equipment['damaged'] = store.damaged;
    equipment['idNumber'] = store.idNumber;
    equipment['name'] = store.name;
    // Relations
  }

  // For rangeable handling

  static dynamic createTestOperationParametersOptionalTransferobjecttypesEquipment(EquipmentStore store) {
    if (store == null) {
      return null;
    }
    var optionalEquipment = {};
    optionalEquipment['__identifier'] = store.internal__identifier;
    optionalEquipment['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalEquipment['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalEquipment['damaged'] = store.damaged;
    optionalEquipment['idNumber'] = store.idNumber;
    optionalEquipment['name'] = store.name;

    // Relations
    return optionalEquipment;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR FloristInfo
  static FloristInfoStore createFloristInfoStoreFromTestOperationParametersFloristInfo(dynamic floristInfo) {
    if (floristInfo == null) {
      return null;
    }
    var store = FloristInfoStore();
    mapTestOperationParametersFloristInfoToFloristInfoStore(floristInfo, store);
    return store;
  }

  static void mapTestOperationParametersFloristInfoToFloristInfoStore(dynamic floristInfo, FloristInfoStore store) {
    // Identifier
    store.internal__identifier = floristInfo['__identifier'];
    store.internal__signedIdentifier = floristInfo['__signedIdentifier'];
    store.internal__referenceIdentifier = floristInfo['__referenceId'];
    store.internal__updatable = floristInfo['__updateable'];
    store.internal__deletable = floristInfo['__deleteable'];

    // Attributes
    store.name = floristInfo['name'];
    // Relations
  }

  static dynamic createTestOperationParametersFloristInfoFromFloristInfoStore(FloristInfoStore store) {
    if (store == null) {
      return null;
    }
    var floristInfo = {};
    mapFloristInfoStoreToTestOperationParametersFloristInfo(store, floristInfo);
    return floristInfo;
  }

  static void mapFloristInfoStoreToTestOperationParametersFloristInfo(FloristInfoStore store, dynamic floristInfo) {
    floristInfo['__identifier'] = store.internal__identifier;
    floristInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    floristInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    floristInfo['name'] = store.name;
    // Relations
  }

  static dynamic createTestOperationParametersFloristInfoForCreateAndUpdateFromFloristInfoStore(FloristInfoStore store) {
    var floristInfo = {};
    mapFloristInfoStoreToTestOperationParametersFloristInfoForCreateAndUpdate(store, floristInfo);
    return floristInfo;
  }

  static void mapFloristInfoStoreToTestOperationParametersFloristInfoForCreateAndUpdate(FloristInfoStore store, dynamic floristInfo) {
    // Identifier
    floristInfo['__referenceId'] = store.internal__referenceIdentifier;
    floristInfo['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    floristInfo['name'] = store.name;
    // Relations
  }

  // For rangeable handling

  static dynamic createTestOperationParametersOptionalTransferobjecttypesFloristInfo(FloristInfoStore store) {
    if (store == null) {
      return null;
    }
    var optionalFloristInfo = {};
    optionalFloristInfo['__identifier'] = store.internal__identifier;
    optionalFloristInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalFloristInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalFloristInfo['name'] = store.name;

    // Relations
    return optionalFloristInfo;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR Flower
  static FlowerStore createFlowerStoreFromTestOperationParametersFlower(dynamic flower) {
    if (flower == null) {
      return null;
    }
    var store = FlowerStore();
    mapTestOperationParametersFlowerToFlowerStore(flower, store);
    return store;
  }

  static void mapTestOperationParametersFlowerToFlowerStore(dynamic flower, FlowerStore store) {
    // Identifier
    store.internal__identifier = flower['__identifier'];
    store.internal__signedIdentifier = flower['__signedIdentifier'];
    store.internal__referenceIdentifier = flower['__referenceId'];
    store.internal__updatable = flower['__updateable'];
    store.internal__deletable = flower['__deleteable'];

    // Attributes
    store.colour = flower['colour'];
    if (flower['type'] != null) {
      store.type = enumFromString<TypesFlowerType>(TypesFlowerType.values, flower['type']);
    }
    // Relations
  }

  static dynamic createTestOperationParametersFlowerFromFlowerStore(FlowerStore store) {
    if (store == null) {
      return null;
    }
    var flower = {};
    mapFlowerStoreToTestOperationParametersFlower(store, flower);
    return flower;
  }

  static void mapFlowerStoreToTestOperationParametersFlower(FlowerStore store, dynamic flower) {
    flower['__identifier'] = store.internal__identifier;
    flower['__signedIdentifier'] = store.internal__signedIdentifier;
    flower['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    flower['colour'] = store.colour;
    if (store.type != null) {
      flower['type'] = store.type.toString().split('.').last;
    }
    // Relations
  }

  static dynamic createTestOperationParametersFlowerForCreateAndUpdateFromFlowerStore(FlowerStore store) {
    var flower = {};
    mapFlowerStoreToTestOperationParametersFlowerForCreateAndUpdate(store, flower);
    return flower;
  }

  static void mapFlowerStoreToTestOperationParametersFlowerForCreateAndUpdate(FlowerStore store, dynamic flower) {
    // Identifier
    flower['__referenceId'] = store.internal__referenceIdentifier;
    flower['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    flower['colour'] = store.colour;
    if (store.type != null) {
      flower['type'] = store.type.toString().split('.').last;
    }
    // Relations
  }

  // For rangeable handling

  static dynamic createTestOperationParametersOptionalTransferobjecttypesFlower(FlowerStore store) {
    if (store == null) {
      return null;
    }
    var optionalFlower = {};
    optionalFlower['__identifier'] = store.internal__identifier;
    optionalFlower['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalFlower['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalFlower['colour'] = store.colour;
    if (store.type != null) {
      optionalFlower['type'] = store.type.toString().split('.').last;
    }

    // Relations
    return optionalFlower;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR FlowerGarden
  static FlowerGardenStore createFlowerGardenStoreFromTestOperationParametersFlowerGarden(dynamic flowerGarden) {
    if (flowerGarden == null) {
      return null;
    }
    var store = FlowerGardenStore();
    mapTestOperationParametersFlowerGardenToFlowerGardenStore(flowerGarden, store);
    return store;
  }

  static void mapTestOperationParametersFlowerGardenToFlowerGardenStore(dynamic flowerGarden, FlowerGardenStore store) {
    // Identifier
    store.internal__identifier = flowerGarden['__identifier'];
    store.internal__signedIdentifier = flowerGarden['__signedIdentifier'];
    store.internal__referenceIdentifier = flowerGarden['__referenceId'];
    store.internal__updatable = flowerGarden['__updateable'];
    store.internal__deletable = flowerGarden['__deleteable'];

    // Attributes
    store.address = flowerGarden['address'];
    store.id = flowerGarden['id'];
    store.lastMowingDate = flowerGarden['lastMowingDate'] != null ? DateTime.tryParse(flowerGarden['lastMowingDate']) : null;
    store.pretty = flowerGarden['pretty'];
    if (flowerGarden['type'] != null) {
      store.type = enumFromString<TypesGardenType>(TypesGardenType.values, flowerGarden['type']);
    }
    // Relations
    if (flowerGarden['equipment'] != null) {
      store.equipment.addAll(flowerGarden['equipment'].map<EquipmentStore>((equipment) {
        var store = EquipmentStore();
        mapTestOperationParametersEquipmentToEquipmentStore(equipment, store);
        return store;
      }).toList());
    }
    if (flowerGarden['extraGnome'] != null) {
      var extraGnome = GnomeStore();
      mapTestOperationParametersGnomeToGnomeStore(flowerGarden['extraGnome'], extraGnome);
      store.setExtraGnome(extraGnome);
    }
    if (flowerGarden['flowers'] != null) {
      store.flowers.addAll(flowerGarden['flowers'].map<FlowerInfoStore>((flowerInfo) {
        var store = FlowerInfoStore();
        mapTestOperationParametersFlowerInfoToFlowerInfoStore(flowerInfo, store);
        return store;
      }).toList());
    }
    if (flowerGarden['gnome'] != null) {
      var gnome = GnomeStore();
      mapTestOperationParametersGnomeToGnomeStore(flowerGarden['gnome'], gnome);
      store.setGnome(gnome);
    }
    if (flowerGarden['lawn'] != null) {
      var lawn = LawnStore();
      mapTestOperationParametersLawnToLawnStore(flowerGarden['lawn'], lawn);
      store.setLawn(lawn);
    }
    if (flowerGarden['redFlowers'] != null) {
      store.redFlowers.addAll(flowerGarden['redFlowers'].map<FlowerInfoStore>((flowerInfo) {
        var store = FlowerInfoStore();
        mapTestOperationParametersFlowerInfoToFlowerInfoStore(flowerInfo, store);
        return store;
      }).toList());
    }
  }

  static dynamic createTestOperationParametersFlowerGardenFromFlowerGardenStore(FlowerGardenStore store) {
    if (store == null) {
      return null;
    }
    var flowerGarden = {};
    mapFlowerGardenStoreToTestOperationParametersFlowerGarden(store, flowerGarden);
    return flowerGarden;
  }

  static void mapFlowerGardenStoreToTestOperationParametersFlowerGarden(FlowerGardenStore store, dynamic flowerGarden) {
    flowerGarden['__identifier'] = store.internal__identifier;
    flowerGarden['__signedIdentifier'] = store.internal__signedIdentifier;
    flowerGarden['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    flowerGarden['address'] = store.address;
    flowerGarden['id'] = store.id;
    if (store.lastMowingDate != null) {
      flowerGarden['lastMowingDate'] = store.lastMowingDate.toIso8601String().substring(0, 10);
    }
    flowerGarden['pretty'] = store.pretty;
    if (store.type != null) {
      flowerGarden['type'] = store.type.toString().split('.').last;
    }
    // Relations
    if (store.equipment != null) {
      flowerGarden['equipment'] = store.equipment.map<dynamic>(createTestOperationParametersEquipmentFromEquipmentStore).toList();
    }
    if (store.extraGnome != null) {
      flowerGarden['extraGnome'] = createTestOperationParametersGnomeFromGnomeStore(store.extraGnome);
    }
    if (store.flowers != null) {
      flowerGarden['flowers'] = store.flowers.map<dynamic>(createTestOperationParametersFlowerInfoFromFlowerInfoStore).toList();
    }
    if (store.gnome != null) {
      flowerGarden['gnome'] = createTestOperationParametersGnomeFromGnomeStore(store.gnome);
    }
    if (store.lawn != null) {
      flowerGarden['lawn'] = createTestOperationParametersLawnFromLawnStore(store.lawn);
    }
  }

  // For rangeable handling

  static dynamic createTestOperationParametersOptionalTransferobjecttypesFlowerGarden(FlowerGardenStore store) {
    if (store == null) {
      return null;
    }
    var optionalFlowerGarden = {};
    optionalFlowerGarden['__identifier'] = store.internal__identifier;
    optionalFlowerGarden['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalFlowerGarden['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalFlowerGarden['address'] = store.address;
    optionalFlowerGarden['id'] = store.id;
    if (store.lastMowingDate != null) {
      optionalFlowerGarden['lastMowingDate'] = store.lastMowingDate.toIso8601String().substring(0, 10);
    }
    optionalFlowerGarden['pretty'] = store.pretty;
    if (store.type != null) {
      optionalFlowerGarden['type'] = store.type.toString().split('.').last;
    }

    // Relations
    if (store.equipment != null) {
      optionalFlowerGarden['equipment'] = store.equipment.map<dynamic>(createTestOperationParametersOptionalTransferobjecttypesEquipment).toList();
    }
    if (store.extraGnome != null) {
      optionalFlowerGarden['extraGnome'] = createTestOperationParametersOptionalTransferobjecttypesGnome(store.extraGnome);
    }
    if (store.flowers != null) {
      optionalFlowerGarden['flowers'] = store.flowers.map<dynamic>(createTestOperationParametersOptionalTransferobjecttypesFlowerInfo).toList();
    }
    if (store.gnome != null) {
      optionalFlowerGarden['gnome'] = createTestOperationParametersOptionalTransferobjecttypesGnome(store.gnome);
    }
    if (store.lawn != null) {
      optionalFlowerGarden['lawn'] = createTestOperationParametersOptionalTransferobjecttypesLawn(store.lawn);
    }
    return optionalFlowerGarden;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR FlowerInfo
  static FlowerInfoStore createFlowerInfoStoreFromTestOperationParametersFlowerInfo(dynamic flowerInfo) {
    if (flowerInfo == null) {
      return null;
    }
    var store = FlowerInfoStore();
    mapTestOperationParametersFlowerInfoToFlowerInfoStore(flowerInfo, store);
    return store;
  }

  static void mapTestOperationParametersFlowerInfoToFlowerInfoStore(dynamic flowerInfo, FlowerInfoStore store) {
    // Identifier
    store.internal__identifier = flowerInfo['__identifier'];
    store.internal__signedIdentifier = flowerInfo['__signedIdentifier'];
    store.internal__referenceIdentifier = flowerInfo['__referenceId'];
    store.internal__updatable = flowerInfo['__updateable'];
    store.internal__deletable = flowerInfo['__deleteable'];

    // Attributes
    store.colour = flowerInfo['colour'];
    if (flowerInfo['type'] != null) {
      store.type = enumFromString<TypesFlowerType>(TypesFlowerType.values, flowerInfo['type']);
    }
    // Relations
  }

  static dynamic createTestOperationParametersFlowerInfoFromFlowerInfoStore(FlowerInfoStore store) {
    if (store == null) {
      return null;
    }
    var flowerInfo = {};
    mapFlowerInfoStoreToTestOperationParametersFlowerInfo(store, flowerInfo);
    return flowerInfo;
  }

  static void mapFlowerInfoStoreToTestOperationParametersFlowerInfo(FlowerInfoStore store, dynamic flowerInfo) {
    flowerInfo['__identifier'] = store.internal__identifier;
    flowerInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    flowerInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    flowerInfo['colour'] = store.colour;
    if (store.type != null) {
      flowerInfo['type'] = store.type.toString().split('.').last;
    }
    // Relations
  }

  static dynamic createTestOperationParametersFlowerInfoForCreateAndUpdateFromFlowerInfoStore(FlowerInfoStore store) {
    var flowerInfo = {};
    mapFlowerInfoStoreToTestOperationParametersFlowerInfoForCreateAndUpdate(store, flowerInfo);
    return flowerInfo;
  }

  static void mapFlowerInfoStoreToTestOperationParametersFlowerInfoForCreateAndUpdate(FlowerInfoStore store, dynamic flowerInfo) {
    // Identifier
    flowerInfo['__referenceId'] = store.internal__referenceIdentifier;
    flowerInfo['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    flowerInfo['colour'] = store.colour;
    if (store.type != null) {
      flowerInfo['type'] = store.type.toString().split('.').last;
    }
    // Relations
  }

  // For rangeable handling

  static dynamic createTestOperationParametersOptionalTransferobjecttypesFlowerInfo(FlowerInfoStore store) {
    if (store == null) {
      return null;
    }
    var optionalFlowerInfo = {};
    optionalFlowerInfo['__identifier'] = store.internal__identifier;
    optionalFlowerInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalFlowerInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalFlowerInfo['colour'] = store.colour;
    if (store.type != null) {
      optionalFlowerInfo['type'] = store.type.toString().split('.').last;
    }

    // Relations
    return optionalFlowerInfo;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR Garden
  static GardenStore createGardenStoreFromTestOperationParametersGarden(dynamic garden) {
    if (garden == null) {
      return null;
    }
    var store = GardenStore();
    mapTestOperationParametersGardenToGardenStore(garden, store);
    return store;
  }

  static void mapTestOperationParametersGardenToGardenStore(dynamic garden, GardenStore store) {
    // Identifier
    store.internal__identifier = garden['__identifier'];
    store.internal__signedIdentifier = garden['__signedIdentifier'];
    store.internal__referenceIdentifier = garden['__referenceId'];
    store.internal__updatable = garden['__updateable'];
    store.internal__deletable = garden['__deleteable'];

    // Attributes
    store.address = garden['address'];
    store.id = garden['id'];
    store.lastMowingDate = garden['lastMowingDate'] != null ? DateTime.tryParse(garden['lastMowingDate']) : null;
    store.pretty = garden['pretty'];
    if (garden['type'] != null) {
      store.type = enumFromString<TypesGardenType>(TypesGardenType.values, garden['type']);
    }
    // Relations
    if (garden['flowers'] != null) {
      store.flowers.addAll(garden['flowers'].map<FlowerStore>((flower) {
        var store = FlowerStore();
        mapTestOperationParametersFlowerToFlowerStore(flower, store);
        return store;
      }).toList());
    }
    if (garden['gnome'] != null) {
      var gnome = GnomeStore();
      mapTestOperationParametersGnomeToGnomeStore(garden['gnome'], gnome);
      store.setGnome(gnome);
    }
  }

  static dynamic createTestOperationParametersGardenFromGardenStore(GardenStore store) {
    if (store == null) {
      return null;
    }
    var garden = {};
    mapGardenStoreToTestOperationParametersGarden(store, garden);
    return garden;
  }

  static void mapGardenStoreToTestOperationParametersGarden(GardenStore store, dynamic garden) {
    garden['__identifier'] = store.internal__identifier;
    garden['__signedIdentifier'] = store.internal__signedIdentifier;
    garden['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    garden['address'] = store.address;
    garden['id'] = store.id;
    if (store.lastMowingDate != null) {
      garden['lastMowingDate'] = store.lastMowingDate.toIso8601String().substring(0, 10);
    }
    garden['pretty'] = store.pretty;
    if (store.type != null) {
      garden['type'] = store.type.toString().split('.').last;
    }
    // Relations
    if (store.flowers != null) {
      garden['flowers'] = store.flowers.map<dynamic>(createTestOperationParametersFlowerFromFlowerStore).toList();
    }
    if (store.gnome != null) {
      garden['gnome'] = createTestOperationParametersGnomeFromGnomeStore(store.gnome);
    }
  }

  // For rangeable handling

  static dynamic createTestOperationParametersOptionalTransferobjecttypesGarden(GardenStore store) {
    if (store == null) {
      return null;
    }
    var optionalGarden = {};
    optionalGarden['__identifier'] = store.internal__identifier;
    optionalGarden['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalGarden['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalGarden['address'] = store.address;
    optionalGarden['id'] = store.id;
    if (store.lastMowingDate != null) {
      optionalGarden['lastMowingDate'] = store.lastMowingDate.toIso8601String().substring(0, 10);
    }
    optionalGarden['pretty'] = store.pretty;
    if (store.type != null) {
      optionalGarden['type'] = store.type.toString().split('.').last;
    }

    // Relations
    if (store.flowers != null) {
      optionalGarden['flowers'] = store.flowers.map<dynamic>(createTestOperationParametersOptionalTransferobjecttypesFlower).toList();
    }
    if (store.gnome != null) {
      optionalGarden['gnome'] = createTestOperationParametersOptionalTransferobjecttypesGnome(store.gnome);
    }
    return optionalGarden;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR GardenInfo
  static GardenInfoStore createGardenInfoStoreFromTestOperationParametersGardenInfo(dynamic gardenInfo) {
    if (gardenInfo == null) {
      return null;
    }
    var store = GardenInfoStore();
    mapTestOperationParametersGardenInfoToGardenInfoStore(gardenInfo, store);
    return store;
  }

  static void mapTestOperationParametersGardenInfoToGardenInfoStore(dynamic gardenInfo, GardenInfoStore store) {
    // Identifier
    store.internal__identifier = gardenInfo['__identifier'];
    store.internal__signedIdentifier = gardenInfo['__signedIdentifier'];
    store.internal__referenceIdentifier = gardenInfo['__referenceId'];
    store.internal__updatable = gardenInfo['__updateable'];
    store.internal__deletable = gardenInfo['__deleteable'];

    // Attributes
    store.address = gardenInfo['address'];
    if (gardenInfo['desiredType'] != null) {
      store.desiredType = enumFromString<TypesGardenType>(TypesGardenType.values, gardenInfo['desiredType']);
    }
    store.id = gardenInfo['id'];
    store.lastMowingDate = gardenInfo['lastMowingDate'] != null ? DateTime.tryParse(gardenInfo['lastMowingDate']) : null;
    store.pretty = gardenInfo['pretty'];
    if (gardenInfo['type'] != null) {
      store.type = enumFromString<TypesGardenType>(TypesGardenType.values, gardenInfo['type']);
    }
    // Relations
    if (gardenInfo['daisies'] != null) {
      store.daisies.addAll(gardenInfo['daisies'].map<FlowerInfoStore>((flowerInfo) {
        var store = FlowerInfoStore();
        mapTestOperationParametersFlowerInfoToFlowerInfoStore(flowerInfo, store);
        return store;
      }).toList());
    }
    if (gardenInfo['delicateFlowers'] != null) {
      store.delicateFlowers.addAll(gardenInfo['delicateFlowers'].map<FlowerInfoStore>((flowerInfo) {
        var store = FlowerInfoStore();
        mapTestOperationParametersFlowerInfoToFlowerInfoStore(flowerInfo, store);
        return store;
      }).toList());
    }
    if (gardenInfo['flowers'] != null) {
      store.flowers.addAll(gardenInfo['flowers'].map<FlowerInfoStore>((flowerInfo) {
        var store = FlowerInfoStore();
        mapTestOperationParametersFlowerInfoToFlowerInfoStore(flowerInfo, store);
        return store;
      }).toList());
    }
    if (gardenInfo['gnome'] != null) {
      var gnome = GnomeInfoStore();
      mapTestOperationParametersGnomeInfoToGnomeInfoStore(gardenInfo['gnome'], gnome);
      store.setGnome(gnome);
    }
    if (gardenInfo['lawn'] != null) {
      var lawn = LawnStore();
      mapTestOperationParametersLawnToLawnStore(gardenInfo['lawn'], lawn);
      store.setLawn(lawn);
    }
    if (gardenInfo['redFlowers'] != null) {
      store.redFlowers.addAll(gardenInfo['redFlowers'].map<FlowerInfoStore>((flowerInfo) {
        var store = FlowerInfoStore();
        mapTestOperationParametersFlowerInfoToFlowerInfoStore(flowerInfo, store);
        return store;
      }).toList());
    }
    if (gardenInfo['welcomeFlower'] != null) {
      var welcomeFlower = FlowerInfoStore();
      mapTestOperationParametersFlowerInfoToFlowerInfoStore(gardenInfo['welcomeFlower'], welcomeFlower);
      store.setWelcomeFlower(welcomeFlower);
    }
    if (gardenInfo['workingEquipment'] != null) {
      store.workingEquipment.addAll(gardenInfo['workingEquipment'].map<EquipmentStore>((equipment) {
        var store = EquipmentStore();
        mapTestOperationParametersEquipmentToEquipmentStore(equipment, store);
        return store;
      }).toList());
    }
  }

  static dynamic createTestOperationParametersGardenInfoFromGardenInfoStore(GardenInfoStore store) {
    if (store == null) {
      return null;
    }
    var gardenInfo = {};
    mapGardenInfoStoreToTestOperationParametersGardenInfo(store, gardenInfo);
    return gardenInfo;
  }

  static void mapGardenInfoStoreToTestOperationParametersGardenInfo(GardenInfoStore store, dynamic gardenInfo) {
    gardenInfo['__identifier'] = store.internal__identifier;
    gardenInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    gardenInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    gardenInfo['address'] = store.address;
    if (store.desiredType != null) {
      gardenInfo['desiredType'] = store.desiredType.toString().split('.').last;
    }
    gardenInfo['id'] = store.id;
    if (store.lastMowingDate != null) {
      gardenInfo['lastMowingDate'] = store.lastMowingDate.toIso8601String().substring(0, 10);
    }
    gardenInfo['pretty'] = store.pretty;
    if (store.type != null) {
      gardenInfo['type'] = store.type.toString().split('.').last;
    }
    // Relations
    if (store.delicateFlowers != null) {
      gardenInfo['delicateFlowers'] = store.delicateFlowers.map<dynamic>(createTestOperationParametersFlowerInfoFromFlowerInfoStore).toList();
    }
    if (store.flowers != null) {
      gardenInfo['flowers'] = store.flowers.map<dynamic>(createTestOperationParametersFlowerInfoFromFlowerInfoStore).toList();
    }
    if (store.gnome != null) {
      gardenInfo['gnome'] = createTestOperationParametersGnomeInfoFromGnomeInfoStore(store.gnome);
    }
    if (store.lawn != null) {
      gardenInfo['lawn'] = createTestOperationParametersLawnFromLawnStore(store.lawn);
    }
    if (store.welcomeFlower != null) {
      gardenInfo['welcomeFlower'] = createTestOperationParametersFlowerInfoFromFlowerInfoStore(store.welcomeFlower);
    }
    if (store.workingEquipment != null) {
      gardenInfo['workingEquipment'] = store.workingEquipment.map<dynamic>(createTestOperationParametersEquipmentFromEquipmentStore).toList();
    }
  }

  static dynamic createTestOperationParametersGardenInfoForCreateAndUpdateFromGardenInfoStore(GardenInfoStore store) {
    var gardenInfo = {};
    mapGardenInfoStoreToTestOperationParametersGardenInfoForCreateAndUpdate(store, gardenInfo);
    return gardenInfo;
  }

  static void mapGardenInfoStoreToTestOperationParametersGardenInfoForCreateAndUpdate(GardenInfoStore store, dynamic gardenInfo) {
    // Identifier
    gardenInfo['__referenceId'] = store.internal__referenceIdentifier;
    gardenInfo['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    gardenInfo['address'] = store.address;
    gardenInfo['id'] = store.id;
    if (store.lastMowingDate != null) {
      gardenInfo['lastMowingDate'] = store.lastMowingDate.toIso8601String().substring(0, 10);
    }
    gardenInfo['pretty'] = store.pretty;
    if (store.type != null) {
      gardenInfo['type'] = store.type.toString().split('.').last;
    }
    // Relations
    if (store.flowers != null) {
      gardenInfo['flowers'] = store.flowers.map<dynamic>((store) {
        return createTestOperationParametersFlowerInfoForCreateAndUpdateFromFlowerInfoStore(store);
      }).toList();
    }
    if (store.gnome != null) {
      gardenInfo['gnome'] = createTestOperationParametersGnomeInfoForCreateAndUpdateFromGnomeInfoStore(store.gnome);
    }
    if (store.lawn != null) {
      gardenInfo['lawn'] = createTestOperationParametersOptionalTransferobjecttypesLawn(store.lawn);
    }
    if (store.workingEquipment != null) {
      gardenInfo['workingEquipment'] = store.workingEquipment.map<dynamic>((store) {
        return createTestOperationParametersOptionalTransferobjecttypesEquipment(store);
      }).toList();
    }
  }

  // For rangeable handling
  static dynamic createTestOperationParametersExtensionGetRangeInputGardenInfoDelicateFlowersFromGardenInfoStore(GardenInfoStore store) {
    if (store == null) {
      return null;
    }
    var gardenInfo = {};
    mapGardenInfoStoreToTestOperationParametersExtensionGetRangeInputGardenInfoDelicateFlowers(gardenInfo, store);
    return gardenInfo;
  }

  static void mapGardenInfoStoreToTestOperationParametersExtensionGetRangeInputGardenInfoDelicateFlowers(dynamic gardenInfo, GardenInfoStore store) {
    var optionalGardenInfo = createTestOperationParametersOptionalTransferobjecttypesGardenInfo(store);

    gardenInfo['owner'] = optionalGardenInfo;
  }

  static dynamic createTestOperationParametersExtensionGetRangeInputGardenInfoEquipmentFromGardenInfoStore(GardenInfoStore store) {
    if (store == null) {
      return null;
    }
    var gardenInfo = {};
    mapGardenInfoStoreToTestOperationParametersExtensionGetRangeInputGardenInfoEquipment(gardenInfo, store);
    return gardenInfo;
  }

  static void mapGardenInfoStoreToTestOperationParametersExtensionGetRangeInputGardenInfoEquipment(dynamic gardenInfo, GardenInfoStore store) {
    var optionalGardenInfo = createTestOperationParametersOptionalTransferobjecttypesGardenInfo(store);

    gardenInfo['owner'] = optionalGardenInfo;
  }

  static dynamic createTestOperationParametersExtensionGetRangeInputGardenInfoExtraGnomeFromGardenInfoStore(GardenInfoStore store) {
    if (store == null) {
      return null;
    }
    var gardenInfo = {};
    mapGardenInfoStoreToTestOperationParametersExtensionGetRangeInputGardenInfoExtraGnome(gardenInfo, store);
    return gardenInfo;
  }

  static void mapGardenInfoStoreToTestOperationParametersExtensionGetRangeInputGardenInfoExtraGnome(dynamic gardenInfo, GardenInfoStore store) {
    var optionalGardenInfo = createTestOperationParametersOptionalTransferobjecttypesGardenInfo(store);

    gardenInfo['owner'] = optionalGardenInfo;
  }

  static dynamic createTestOperationParametersExtensionGetRangeInputGardenInfoLawnFromGardenInfoStore(GardenInfoStore store) {
    if (store == null) {
      return null;
    }
    var gardenInfo = {};
    mapGardenInfoStoreToTestOperationParametersExtensionGetRangeInputGardenInfoLawn(gardenInfo, store);
    return gardenInfo;
  }

  static void mapGardenInfoStoreToTestOperationParametersExtensionGetRangeInputGardenInfoLawn(dynamic gardenInfo, GardenInfoStore store) {
    var optionalGardenInfo = createTestOperationParametersOptionalTransferobjecttypesGardenInfo(store);

    gardenInfo['owner'] = optionalGardenInfo;
  }

  static dynamic createTestOperationParametersExtensionGetRangeInputGardenInfoWelcomeFlowerFromGardenInfoStore(GardenInfoStore store) {
    if (store == null) {
      return null;
    }
    var gardenInfo = {};
    mapGardenInfoStoreToTestOperationParametersExtensionGetRangeInputGardenInfoWelcomeFlower(gardenInfo, store);
    return gardenInfo;
  }

  static void mapGardenInfoStoreToTestOperationParametersExtensionGetRangeInputGardenInfoWelcomeFlower(dynamic gardenInfo, GardenInfoStore store) {
    var optionalGardenInfo = createTestOperationParametersOptionalTransferobjecttypesGardenInfo(store);

    gardenInfo['owner'] = optionalGardenInfo;
  }

  static dynamic createTestOperationParametersExtensionGetRangeInputGardenInfoWorkingEquipmentFromGardenInfoStore(GardenInfoStore store) {
    if (store == null) {
      return null;
    }
    var gardenInfo = {};
    mapGardenInfoStoreToTestOperationParametersExtensionGetRangeInputGardenInfoWorkingEquipment(gardenInfo, store);
    return gardenInfo;
  }

  static void mapGardenInfoStoreToTestOperationParametersExtensionGetRangeInputGardenInfoWorkingEquipment(dynamic gardenInfo, GardenInfoStore store) {
    var optionalGardenInfo = createTestOperationParametersOptionalTransferobjecttypesGardenInfo(store);

    gardenInfo['owner'] = optionalGardenInfo;
  }

  static dynamic createTestOperationParametersOptionalTransferobjecttypesGardenInfo(GardenInfoStore store) {
    if (store == null) {
      return null;
    }
    var optionalGardenInfo = {};
    optionalGardenInfo['__identifier'] = store.internal__identifier;
    optionalGardenInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalGardenInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalGardenInfo['address'] = store.address;
    if (store.desiredType != null) {
      optionalGardenInfo['desiredType'] = store.desiredType.toString().split('.').last;
    }
    optionalGardenInfo['id'] = store.id;
    if (store.lastMowingDate != null) {
      optionalGardenInfo['lastMowingDate'] = store.lastMowingDate.toIso8601String().substring(0, 10);
    }
    optionalGardenInfo['pretty'] = store.pretty;
    if (store.type != null) {
      optionalGardenInfo['type'] = store.type.toString().split('.').last;
    }

    // Relations
    if (store.delicateFlowers != null) {
      optionalGardenInfo['delicateFlowers'] = store.delicateFlowers.map<dynamic>(createTestOperationParametersOptionalTransferobjecttypesFlowerInfo).toList();
    }
    if (store.flowers != null) {
      optionalGardenInfo['flowers'] = store.flowers.map<dynamic>(createTestOperationParametersOptionalTransferobjecttypesFlowerInfo).toList();
    }
    if (store.gnome != null) {
      optionalGardenInfo['gnome'] = createTestOperationParametersOptionalTransferobjecttypesGnomeInfo(store.gnome);
    }
    if (store.lawn != null) {
      optionalGardenInfo['lawn'] = createTestOperationParametersOptionalTransferobjecttypesLawn(store.lawn);
    }
    if (store.welcomeFlower != null) {
      optionalGardenInfo['welcomeFlower'] = createTestOperationParametersOptionalTransferobjecttypesFlowerInfo(store.welcomeFlower);
    }
    if (store.workingEquipment != null) {
      optionalGardenInfo['workingEquipment'] = store.workingEquipment.map<dynamic>(createTestOperationParametersOptionalTransferobjecttypesEquipment).toList();
    }
    return optionalGardenInfo;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR GardenPlan
  static GardenPlanStore createGardenPlanStoreFromTestOperationParametersGardenPlan(dynamic gardenPlan) {
    if (gardenPlan == null) {
      return null;
    }
    var store = GardenPlanStore();
    mapTestOperationParametersGardenPlanToGardenPlanStore(gardenPlan, store);
    return store;
  }

  static void mapTestOperationParametersGardenPlanToGardenPlanStore(dynamic gardenPlan, GardenPlanStore store) {
    // Identifier
    // Attributes
    store.address = gardenPlan['address'];
    if (gardenPlan['desiredType'] != null) {
      store.desiredType = enumFromString<TypesGardenType>(TypesGardenType.values, gardenPlan['desiredType']);
    }
    store.lastMowingDate = gardenPlan['lastMowingDate'] != null ? DateTime.tryParse(gardenPlan['lastMowingDate']) : null;
    store.pretty = gardenPlan['pretty'];
    if (gardenPlan['type'] != null) {
      store.type = enumFromString<TypesGardenType>(TypesGardenType.values, gardenPlan['type']);
    }
    // Relations
    if (gardenPlan['allFlowers'] != null) {
      store.allFlowers.addAll(gardenPlan['allFlowers'].map<FlowerInfoStore>((flowerInfo) {
        var store = FlowerInfoStore();
        mapTestOperationParametersFlowerInfoToFlowerInfoStore(flowerInfo, store);
        return store;
      }).toList());
    }
    if (gardenPlan['anyGnome'] != null) {
      var anyGnome = GnomeInfoStore();
      mapTestOperationParametersGnomeInfoToGnomeInfoStore(gardenPlan['anyGnome'], anyGnome);
      store.setAnyGnome(anyGnome);
    }
    if (gardenPlan['flowers'] != null) {
      store.flowers.addAll(gardenPlan['flowers'].map<FlowerInfoStore>((flowerInfo) {
        var store = FlowerInfoStore();
        mapTestOperationParametersFlowerInfoToFlowerInfoStore(flowerInfo, store);
        return store;
      }).toList());
    }
    if (gardenPlan['gnome'] != null) {
      var gnome = GnomeInfoStore();
      mapTestOperationParametersGnomeInfoToGnomeInfoStore(gardenPlan['gnome'], gnome);
      store.setGnome(gnome);
    }
  }

  static dynamic createTestOperationParametersGardenPlanFromGardenPlanStore(GardenPlanStore store) {
    if (store == null) {
      return null;
    }
    var gardenPlan = {};
    mapGardenPlanStoreToTestOperationParametersGardenPlan(store, gardenPlan);
    return gardenPlan;
  }

  static void mapGardenPlanStoreToTestOperationParametersGardenPlan(GardenPlanStore store, dynamic gardenPlan) {
    // Attributes
    gardenPlan['address'] = store.address;
    if (store.desiredType != null) {
      gardenPlan['desiredType'] = store.desiredType.toString().split('.').last;
    }
    if (store.lastMowingDate != null) {
      gardenPlan['lastMowingDate'] = store.lastMowingDate.toIso8601String().substring(0, 10);
    }
    gardenPlan['pretty'] = store.pretty;
    if (store.type != null) {
      gardenPlan['type'] = store.type.toString().split('.').last;
    }
    // Relations
    if (store.flowers != null) {
      gardenPlan['flowers'] = store.flowers.map<dynamic>(createTestOperationParametersFlowerInfoFromFlowerInfoStore).toList();
    }
    if (store.gnome != null) {
      gardenPlan['gnome'] = createTestOperationParametersGnomeInfoFromGnomeInfoStore(store.gnome);
    }
  }

  // For rangeable handling
  static dynamic createTestOperationParametersExtensionGetRangeInputGardenPlanFlowersFromGardenPlanStore(GardenPlanStore store) {
    if (store == null) {
      return null;
    }
    var gardenPlan = {};
    mapGardenPlanStoreToTestOperationParametersExtensionGetRangeInputGardenPlanFlowers(gardenPlan, store);
    return gardenPlan;
  }

  static void mapGardenPlanStoreToTestOperationParametersExtensionGetRangeInputGardenPlanFlowers(dynamic gardenPlan, GardenPlanStore store) {
    var optionalGardenPlan = createTestOperationParametersOptionalTransferobjecttypesGardenPlan(store);

    gardenPlan['owner'] = optionalGardenPlan;
  }

  static dynamic createTestOperationParametersExtensionGetRangeInputGardenPlanGnomeFromGardenPlanStore(GardenPlanStore store) {
    if (store == null) {
      return null;
    }
    var gardenPlan = {};
    mapGardenPlanStoreToTestOperationParametersExtensionGetRangeInputGardenPlanGnome(gardenPlan, store);
    return gardenPlan;
  }

  static void mapGardenPlanStoreToTestOperationParametersExtensionGetRangeInputGardenPlanGnome(dynamic gardenPlan, GardenPlanStore store) {
    var optionalGardenPlan = createTestOperationParametersOptionalTransferobjecttypesGardenPlan(store);

    gardenPlan['owner'] = optionalGardenPlan;
  }

  static dynamic createTestOperationParametersOptionalTransferobjecttypesGardenPlan(GardenPlanStore store) {
    if (store == null) {
      return null;
    }
    var optionalGardenPlan = {};
    // Attributes
    optionalGardenPlan['address'] = store.address;
    if (store.desiredType != null) {
      optionalGardenPlan['desiredType'] = store.desiredType.toString().split('.').last;
    }
    if (store.lastMowingDate != null) {
      optionalGardenPlan['lastMowingDate'] = store.lastMowingDate.toIso8601String().substring(0, 10);
    }
    optionalGardenPlan['pretty'] = store.pretty;
    if (store.type != null) {
      optionalGardenPlan['type'] = store.type.toString().split('.').last;
    }

    // Relations
    if (store.flowers != null) {
      optionalGardenPlan['flowers'] = store.flowers.map<dynamic>(createTestOperationParametersOptionalTransferobjecttypesFlowerInfo).toList();
    }
    if (store.gnome != null) {
      optionalGardenPlan['gnome'] = createTestOperationParametersOptionalTransferobjecttypesGnomeInfo(store.gnome);
    }
    return optionalGardenPlan;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR GardenerInfo
  static GardenerInfoStore createGardenerInfoStoreFromTestOperationParametersGardenerInfo(dynamic gardenerInfo) {
    if (gardenerInfo == null) {
      return null;
    }
    var store = GardenerInfoStore();
    mapTestOperationParametersGardenerInfoToGardenerInfoStore(gardenerInfo, store);
    return store;
  }

  static void mapTestOperationParametersGardenerInfoToGardenerInfoStore(dynamic gardenerInfo, GardenerInfoStore store) {
    // Identifier
    store.internal__identifier = gardenerInfo['__identifier'];
    store.internal__signedIdentifier = gardenerInfo['__signedIdentifier'];
    store.internal__referenceIdentifier = gardenerInfo['__referenceId'];
    store.internal__updatable = gardenerInfo['__updateable'];
    store.internal__deletable = gardenerInfo['__deleteable'];

    // Attributes
    store.name = gardenerInfo['name'];
    store.nameStartsWithJ = gardenerInfo['nameStartsWithJ'];
    // Relations
  }

  static dynamic createTestOperationParametersGardenerInfoFromGardenerInfoStore(GardenerInfoStore store) {
    if (store == null) {
      return null;
    }
    var gardenerInfo = {};
    mapGardenerInfoStoreToTestOperationParametersGardenerInfo(store, gardenerInfo);
    return gardenerInfo;
  }

  static void mapGardenerInfoStoreToTestOperationParametersGardenerInfo(GardenerInfoStore store, dynamic gardenerInfo) {
    gardenerInfo['__identifier'] = store.internal__identifier;
    gardenerInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    gardenerInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    gardenerInfo['name'] = store.name;
    gardenerInfo['nameStartsWithJ'] = store.nameStartsWithJ;
    // Relations
  }

  static dynamic createTestOperationParametersGardenerInfoForCreateAndUpdateFromGardenerInfoStore(GardenerInfoStore store) {
    var gardenerInfo = {};
    mapGardenerInfoStoreToTestOperationParametersGardenerInfoForCreateAndUpdate(store, gardenerInfo);
    return gardenerInfo;
  }

  static void mapGardenerInfoStoreToTestOperationParametersGardenerInfoForCreateAndUpdate(GardenerInfoStore store, dynamic gardenerInfo) {
    // Identifier
    gardenerInfo['__referenceId'] = store.internal__referenceIdentifier;
    gardenerInfo['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    gardenerInfo['name'] = store.name;
    // Relations
  }

  // For rangeable handling

  static dynamic createTestOperationParametersOptionalTransferobjecttypesGardenerInfo(GardenerInfoStore store) {
    if (store == null) {
      return null;
    }
    var optionalGardenerInfo = {};
    optionalGardenerInfo['__identifier'] = store.internal__identifier;
    optionalGardenerInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalGardenerInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalGardenerInfo['name'] = store.name;
    optionalGardenerInfo['nameStartsWithJ'] = store.nameStartsWithJ;

    // Relations
    return optionalGardenerInfo;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR Gnome
  static GnomeStore createGnomeStoreFromTestOperationParametersGnome(dynamic gnome) {
    if (gnome == null) {
      return null;
    }
    var store = GnomeStore();
    mapTestOperationParametersGnomeToGnomeStore(gnome, store);
    return store;
  }

  static void mapTestOperationParametersGnomeToGnomeStore(dynamic gnome, GnomeStore store) {
    // Identifier
    store.internal__identifier = gnome['__identifier'];
    store.internal__signedIdentifier = gnome['__signedIdentifier'];
    store.internal__referenceIdentifier = gnome['__referenceId'];
    store.internal__updatable = gnome['__updateable'];
    store.internal__deletable = gnome['__deleteable'];

    // Attributes
    store.hatColour = gnome['hatColour'];
    // Relations
  }

  static dynamic createTestOperationParametersGnomeFromGnomeStore(GnomeStore store) {
    if (store == null) {
      return null;
    }
    var gnome = {};
    mapGnomeStoreToTestOperationParametersGnome(store, gnome);
    return gnome;
  }

  static void mapGnomeStoreToTestOperationParametersGnome(GnomeStore store, dynamic gnome) {
    gnome['__identifier'] = store.internal__identifier;
    gnome['__signedIdentifier'] = store.internal__signedIdentifier;
    gnome['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    gnome['hatColour'] = store.hatColour;
    // Relations
  }

  static dynamic createTestOperationParametersGnomeForCreateAndUpdateFromGnomeStore(GnomeStore store) {
    var gnome = {};
    mapGnomeStoreToTestOperationParametersGnomeForCreateAndUpdate(store, gnome);
    return gnome;
  }

  static void mapGnomeStoreToTestOperationParametersGnomeForCreateAndUpdate(GnomeStore store, dynamic gnome) {
    // Identifier
    gnome['__referenceId'] = store.internal__referenceIdentifier;
    gnome['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    gnome['hatColour'] = store.hatColour;
    // Relations
  }

  // For rangeable handling

  static dynamic createTestOperationParametersOptionalTransferobjecttypesGnome(GnomeStore store) {
    if (store == null) {
      return null;
    }
    var optionalGnome = {};
    optionalGnome['__identifier'] = store.internal__identifier;
    optionalGnome['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalGnome['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalGnome['hatColour'] = store.hatColour;

    // Relations
    return optionalGnome;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR GnomeInfo
  static GnomeInfoStore createGnomeInfoStoreFromTestOperationParametersGnomeInfo(dynamic gnomeInfo) {
    if (gnomeInfo == null) {
      return null;
    }
    var store = GnomeInfoStore();
    mapTestOperationParametersGnomeInfoToGnomeInfoStore(gnomeInfo, store);
    return store;
  }

  static void mapTestOperationParametersGnomeInfoToGnomeInfoStore(dynamic gnomeInfo, GnomeInfoStore store) {
    // Identifier
    store.internal__identifier = gnomeInfo['__identifier'];
    store.internal__signedIdentifier = gnomeInfo['__signedIdentifier'];
    store.internal__referenceIdentifier = gnomeInfo['__referenceId'];
    store.internal__updatable = gnomeInfo['__updateable'];
    store.internal__deletable = gnomeInfo['__deleteable'];

    // Attributes
    store.hatColour = gnomeInfo['hatColour'];
    // Relations
  }

  static dynamic createTestOperationParametersGnomeInfoFromGnomeInfoStore(GnomeInfoStore store) {
    if (store == null) {
      return null;
    }
    var gnomeInfo = {};
    mapGnomeInfoStoreToTestOperationParametersGnomeInfo(store, gnomeInfo);
    return gnomeInfo;
  }

  static void mapGnomeInfoStoreToTestOperationParametersGnomeInfo(GnomeInfoStore store, dynamic gnomeInfo) {
    gnomeInfo['__identifier'] = store.internal__identifier;
    gnomeInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    gnomeInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    gnomeInfo['hatColour'] = store.hatColour;
    // Relations
  }

  static dynamic createTestOperationParametersGnomeInfoForCreateAndUpdateFromGnomeInfoStore(GnomeInfoStore store) {
    var gnomeInfo = {};
    mapGnomeInfoStoreToTestOperationParametersGnomeInfoForCreateAndUpdate(store, gnomeInfo);
    return gnomeInfo;
  }

  static void mapGnomeInfoStoreToTestOperationParametersGnomeInfoForCreateAndUpdate(GnomeInfoStore store, dynamic gnomeInfo) {
    // Identifier
    gnomeInfo['__referenceId'] = store.internal__referenceIdentifier;
    gnomeInfo['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    gnomeInfo['hatColour'] = store.hatColour;
    // Relations
  }

  // For rangeable handling

  static dynamic createTestOperationParametersOptionalTransferobjecttypesGnomeInfo(GnomeInfoStore store) {
    if (store == null) {
      return null;
    }
    var optionalGnomeInfo = {};
    optionalGnomeInfo['__identifier'] = store.internal__identifier;
    optionalGnomeInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalGnomeInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalGnomeInfo['hatColour'] = store.hatColour;

    // Relations
    return optionalGnomeInfo;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR Lawn
  static LawnStore createLawnStoreFromTestOperationParametersLawn(dynamic lawn) {
    if (lawn == null) {
      return null;
    }
    var store = LawnStore();
    mapTestOperationParametersLawnToLawnStore(lawn, store);
    return store;
  }

  static void mapTestOperationParametersLawnToLawnStore(dynamic lawn, LawnStore store) {
    // Identifier
    store.internal__identifier = lawn['__identifier'];
    store.internal__signedIdentifier = lawn['__signedIdentifier'];
    store.internal__referenceIdentifier = lawn['__referenceId'];
    store.internal__updatable = lawn['__updateable'];
    store.internal__deletable = lawn['__deleteable'];

    // Attributes
    store.address = lawn['address'];
    store.id = lawn['id'];
    store.lastMowingDate = lawn['lastMowingDate'] != null ? DateTime.tryParse(lawn['lastMowingDate']) : null;
    if (lawn['purpose'] != null) {
      store.purpose = enumFromString<TypesPurpose>(TypesPurpose.values, lawn['purpose']);
    }
    // Relations
    if (lawn['flowers'] != null) {
      store.flowers.addAll(lawn['flowers'].map<FlowerStore>((flower) {
        var store = FlowerStore();
        mapTestOperationParametersFlowerToFlowerStore(flower, store);
        return store;
      }).toList());
    }
    if (lawn['gnome'] != null) {
      var gnome = GnomeStore();
      mapTestOperationParametersGnomeToGnomeStore(lawn['gnome'], gnome);
      store.setGnome(gnome);
    }
  }

  static dynamic createTestOperationParametersLawnFromLawnStore(LawnStore store) {
    if (store == null) {
      return null;
    }
    var lawn = {};
    mapLawnStoreToTestOperationParametersLawn(store, lawn);
    return lawn;
  }

  static void mapLawnStoreToTestOperationParametersLawn(LawnStore store, dynamic lawn) {
    lawn['__identifier'] = store.internal__identifier;
    lawn['__signedIdentifier'] = store.internal__signedIdentifier;
    lawn['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    lawn['address'] = store.address;
    lawn['id'] = store.id;
    if (store.lastMowingDate != null) {
      lawn['lastMowingDate'] = store.lastMowingDate.toIso8601String().substring(0, 10);
    }
    if (store.purpose != null) {
      lawn['purpose'] = store.purpose.toString().split('.').last;
    }
    // Relations
    if (store.flowers != null) {
      lawn['flowers'] = store.flowers.map<dynamic>(createTestOperationParametersFlowerFromFlowerStore).toList();
    }
    if (store.gnome != null) {
      lawn['gnome'] = createTestOperationParametersGnomeFromGnomeStore(store.gnome);
    }
  }

  static dynamic createTestOperationParametersLawnForCreateAndUpdateFromLawnStore(LawnStore store) {
    var lawn = {};
    mapLawnStoreToTestOperationParametersLawnForCreateAndUpdate(store, lawn);
    return lawn;
  }

  static void mapLawnStoreToTestOperationParametersLawnForCreateAndUpdate(LawnStore store, dynamic lawn) {
    // Identifier
    lawn['__referenceId'] = store.internal__referenceIdentifier;
    lawn['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    lawn['address'] = store.address;
    lawn['id'] = store.id;
    if (store.lastMowingDate != null) {
      lawn['lastMowingDate'] = store.lastMowingDate.toIso8601String().substring(0, 10);
    }
    if (store.purpose != null) {
      lawn['purpose'] = store.purpose.toString().split('.').last;
    }
    // Relations
    if (store.flowers != null) {
      lawn['flowers'] = store.flowers.map<dynamic>((store) {
        return createTestOperationParametersFlowerForCreateAndUpdateFromFlowerStore(store);
      }).toList();
    }
    if (store.gnome != null) {
      lawn['gnome'] = createTestOperationParametersGnomeForCreateAndUpdateFromGnomeStore(store.gnome);
    }
  }

  // For rangeable handling
  static dynamic createTestOperationParametersExtensionGetRangeInputLawnExtraGnomeFromLawnStore(LawnStore store) {
    if (store == null) {
      return null;
    }
    var lawn = {};
    mapLawnStoreToTestOperationParametersExtensionGetRangeInputLawnExtraGnome(lawn, store);
    return lawn;
  }

  static void mapLawnStoreToTestOperationParametersExtensionGetRangeInputLawnExtraGnome(dynamic lawn, LawnStore store) {
    var optionalLawn = createTestOperationParametersOptionalTransferobjecttypesLawn(store);

    lawn['owner'] = optionalLawn;
  }

  static dynamic createTestOperationParametersExtensionGetRangeInputLawnNeighboursFromLawnStore(LawnStore store) {
    if (store == null) {
      return null;
    }
    var lawn = {};
    mapLawnStoreToTestOperationParametersExtensionGetRangeInputLawnNeighbours(lawn, store);
    return lawn;
  }

  static void mapLawnStoreToTestOperationParametersExtensionGetRangeInputLawnNeighbours(dynamic lawn, LawnStore store) {
    var optionalLawn = createTestOperationParametersOptionalTransferobjecttypesLawn(store);

    lawn['owner'] = optionalLawn;
  }

  static dynamic createTestOperationParametersOptionalTransferobjecttypesLawn(LawnStore store) {
    if (store == null) {
      return null;
    }
    var optionalLawn = {};
    optionalLawn['__identifier'] = store.internal__identifier;
    optionalLawn['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalLawn['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalLawn['address'] = store.address;
    optionalLawn['id'] = store.id;
    if (store.lastMowingDate != null) {
      optionalLawn['lastMowingDate'] = store.lastMowingDate.toIso8601String().substring(0, 10);
    }
    if (store.purpose != null) {
      optionalLawn['purpose'] = store.purpose.toString().split('.').last;
    }

    // Relations
    if (store.flowers != null) {
      optionalLawn['flowers'] = store.flowers.map<dynamic>(createTestOperationParametersOptionalTransferobjecttypesFlower).toList();
    }
    if (store.gnome != null) {
      optionalLawn['gnome'] = createTestOperationParametersOptionalTransferobjecttypesGnome(store.gnome);
    }
    return optionalLawn;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

}
