//////////////////////////////////////////////////////////////////////////////
// G E N E R A T E D    C L A S S
// ------------------------------
// Factory expression: {#application}
// Path expression: #repositoryFolderPath(#application.actor)+'mapper.dart'
// Overwrite: true
// Template name: flutter/lib/repositories/repository_store_mapper.dart.hbs
// Application: TestTemplateRefactor::Actor

part of actor.repository;

class ActorRepositoryStoreMapper {
  // MAPPERS FOR Dentist
  static DentistStore createDentistStoreFromTestTemplateRefactorDentist(dynamic dentist) {
    if (dentist == null) {
      return null;
    }
    var store = DentistStore();
    mapTestTemplateRefactorDentistToDentistStore(dentist, store);
    return store;
  }

  static void mapTestTemplateRefactorDentistToDentistStore(dynamic dentist, DentistStore store) {
    // Identifier
    store.internal__identifier = dentist['__identifier'];
    store.internal__signedIdentifier = dentist['__signedIdentifier'];
    store.internal__referenceIdentifier = dentist['__referenceId'];
    store.internal__updatable = dentist['__updateable'];
    store.internal__deletable = dentist['__deleteable'];

    // Attributes
    store.name = dentist['name'];
    // Relations
    if (dentist['shops'] != null) {
      store.shops.addAll(dentist['shops'].map<StrangePackageNameShopsServicesMedicalServicesDentalClinicStore>((dentalClinic) {
        var store = StrangePackageNameShopsServicesMedicalServicesDentalClinicStore();
        mapTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinicToStrangePackageNameShopsServicesMedicalServicesDentalClinicStore(
            dentalClinic, store);
        return store;
      }).toList());
    }
    if (dentist['shopsStrangeNameRelation'] != null) {
      store.shopsStrangeNameRelation
          .addAll(dentist['shopsStrangeNameRelation'].map<StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore>((organicMarket) {
        var store = StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore();
        mapTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarketToStrangePackageNameShopsServicesMedicalServicesOrganicMarketStore(
            organicMarket, store);
        return store;
      }).toList());
    }
  }

  static dynamic createTestTemplateRefactorDentistFromDentistStore(DentistStore store) {
    if (store == null) {
      return null;
    }
    var dentist = {};
    mapDentistStoreToTestTemplateRefactorDentist(store, dentist);
    return dentist;
  }

  static void mapDentistStoreToTestTemplateRefactorDentist(DentistStore store, dynamic dentist) {
    dentist['__identifier'] = store.internal__identifier;
    dentist['__signedIdentifier'] = store.internal__signedIdentifier;
    dentist['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    dentist['name'] = store.name;
    // Relations
    if (store.shops != null) {
      dentist['shops'] = store.shops
          .map<dynamic>(
              createTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinicFromStrangePackageNameShopsServicesMedicalServicesDentalClinicStore)
          .toList();
    }
    if (store.shopsStrangeNameRelation != null) {
      dentist['shopsStrangeNameRelation'] = store.shopsStrangeNameRelation
          .map<dynamic>(
              createTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarketFromStrangePackageNameShopsServicesMedicalServicesOrganicMarketStore)
          .toList();
    }
  }

  static dynamic createTestTemplateRefactorDentistForCreateAndUpdateFromDentistStore(DentistStore store) {
    var dentist = {};
    mapDentistStoreToTestTemplateRefactorDentistForCreateAndUpdate(store, dentist);
    return dentist;
  }

  static void mapDentistStoreToTestTemplateRefactorDentistForCreateAndUpdate(DentistStore store, dynamic dentist) {
    // Identifier
    dentist['__referenceId'] = store.internal__referenceIdentifier;
    dentist['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    dentist['name'] = store.name;
    // Relations
    if (store.shops != null) {
      dentist['shops'] = store.shops.map<dynamic>((store) {
        return createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsServicesMedicalServicesDentalClinic(store);
      }).toList();
    }
    if (store.shopsStrangeNameRelation != null) {
      dentist['shopsStrangeNameRelation'] = store.shopsStrangeNameRelation.map<dynamic>((store) {
        return createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsServicesMedicalServicesOrganicMarket(store);
      }).toList();
    }
  }

  // For rangeable handling
  static dynamic createTestTemplateRefactorExtensionGetRangeInputDentistShopsFromDentistStore(DentistStore store) {
    if (store == null) {
      return null;
    }
    var dentist = {};
    mapDentistStoreToTestTemplateRefactorExtensionGetRangeInputDentistShops(dentist, store);
    return dentist;
  }

  static void mapDentistStoreToTestTemplateRefactorExtensionGetRangeInputDentistShops(dynamic dentist, DentistStore store) {
    var optionalDentist = createTestTemplateRefactorOptionalTransferobjecttypesDentist(store);

    dentist['owner'] = optionalDentist;
  }

  static dynamic createTestTemplateRefactorExtensionGetRangeInputDentistShopsStrangeNameRelationFromDentistStore(DentistStore store) {
    if (store == null) {
      return null;
    }
    var dentist = {};
    mapDentistStoreToTestTemplateRefactorExtensionGetRangeInputDentistShopsStrangeNameRelation(dentist, store);
    return dentist;
  }

  static void mapDentistStoreToTestTemplateRefactorExtensionGetRangeInputDentistShopsStrangeNameRelation(dynamic dentist, DentistStore store) {
    var optionalDentist = createTestTemplateRefactorOptionalTransferobjecttypesDentist(store);

    dentist['owner'] = optionalDentist;
  }

  static dynamic createTestTemplateRefactorOptionalTransferobjecttypesDentist(DentistStore store) {
    if (store == null) {
      return null;
    }
    var optionalDentist = {};
    optionalDentist['__identifier'] = store.internal__identifier;
    optionalDentist['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalDentist['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalDentist['name'] = store.name;

    // Relations
    if (store.shops != null) {
      optionalDentist['shops'] =
          store.shops.map<dynamic>(createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsServicesMedicalServicesDentalClinic).toList();
    }
    if (store.shopsStrangeNameRelation != null) {
      optionalDentist['shopsStrangeNameRelation'] = store.shopsStrangeNameRelation
          .map<dynamic>(createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsServicesMedicalServicesOrganicMarket)
          .toList();
    }
    return optionalDentist;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR Farmer
  static FarmerStore createFarmerStoreFromTestTemplateRefactorFarmer(dynamic farmer) {
    if (farmer == null) {
      return null;
    }
    var store = FarmerStore();
    mapTestTemplateRefactorFarmerToFarmerStore(farmer, store);
    return store;
  }

  static void mapTestTemplateRefactorFarmerToFarmerStore(dynamic farmer, FarmerStore store) {
    // Identifier
    store.internal__identifier = farmer['__identifier'];
    store.internal__signedIdentifier = farmer['__signedIdentifier'];
    store.internal__referenceIdentifier = farmer['__referenceId'];
    store.internal__updatable = farmer['__updateable'];
    store.internal__deletable = farmer['__deleteable'];

    // Attributes
    store.name = farmer['name'];
    // Relations
    if (farmer['shops'] != null) {
      store.shops.addAll(farmer['shops'].map<StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore>((organicMarket) {
        var store = StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore();
        mapTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketToStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore(
            organicMarket, store);
        return store;
      }).toList());
    }
  }

  static dynamic createTestTemplateRefactorFarmerFromFarmerStore(FarmerStore store) {
    if (store == null) {
      return null;
    }
    var farmer = {};
    mapFarmerStoreToTestTemplateRefactorFarmer(store, farmer);
    return farmer;
  }

  static void mapFarmerStoreToTestTemplateRefactorFarmer(FarmerStore store, dynamic farmer) {
    farmer['__identifier'] = store.internal__identifier;
    farmer['__signedIdentifier'] = store.internal__signedIdentifier;
    farmer['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    farmer['name'] = store.name;
    // Relations
    if (store.shops != null) {
      farmer['shops'] = store.shops
          .map<dynamic>(
              createTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketFromStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore)
          .toList();
    }
  }

  static dynamic createTestTemplateRefactorFarmerForCreateAndUpdateFromFarmerStore(FarmerStore store) {
    var farmer = {};
    mapFarmerStoreToTestTemplateRefactorFarmerForCreateAndUpdate(store, farmer);
    return farmer;
  }

  static void mapFarmerStoreToTestTemplateRefactorFarmerForCreateAndUpdate(FarmerStore store, dynamic farmer) {
    // Identifier
    farmer['__referenceId'] = store.internal__referenceIdentifier;
    farmer['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    farmer['name'] = store.name;
    // Relations
    if (store.shops != null) {
      farmer['shops'] = store.shops.map<dynamic>((store) {
        return createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(store);
      }).toList();
    }
  }

  // For rangeable handling
  static dynamic createTestTemplateRefactorExtensionGetRangeInputFarmerShopsFromFarmerStore(FarmerStore store) {
    if (store == null) {
      return null;
    }
    var farmer = {};
    mapFarmerStoreToTestTemplateRefactorExtensionGetRangeInputFarmerShops(farmer, store);
    return farmer;
  }

  static void mapFarmerStoreToTestTemplateRefactorExtensionGetRangeInputFarmerShops(dynamic farmer, FarmerStore store) {
    var optionalFarmer = createTestTemplateRefactorOptionalTransferobjecttypesFarmer(store);

    farmer['owner'] = optionalFarmer;
  }

  static dynamic createTestTemplateRefactorOptionalTransferobjecttypesFarmer(FarmerStore store) {
    if (store == null) {
      return null;
    }
    var optionalFarmer = {};
    optionalFarmer['__identifier'] = store.internal__identifier;
    optionalFarmer['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalFarmer['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalFarmer['name'] = store.name;

    // Relations
    if (store.shops != null) {
      optionalFarmer['shops'] = store.shops
          .map<dynamic>(createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket)
          .toList();
    }
    return optionalFarmer;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR HairDresser
  static HairDresserStore createHairDresserStoreFromTestTemplateRefactorHairDresser(dynamic hairDresser) {
    if (hairDresser == null) {
      return null;
    }
    var store = HairDresserStore();
    mapTestTemplateRefactorHairDresserToHairDresserStore(hairDresser, store);
    return store;
  }

  static void mapTestTemplateRefactorHairDresserToHairDresserStore(dynamic hairDresser, HairDresserStore store) {
    // Identifier
    store.internal__identifier = hairDresser['__identifier'];
    store.internal__signedIdentifier = hairDresser['__signedIdentifier'];
    store.internal__referenceIdentifier = hairDresser['__referenceId'];
    store.internal__updatable = hairDresser['__updateable'];
    store.internal__deletable = hairDresser['__deleteable'];

    // Attributes
    store.name = hairDresser['name'];
    // Relations
    if (hairDresser['shops'] != null) {
      store.shops.addAll(hairDresser['shops'].map<StrangePackageNameShopsServicesHairSalonStore>((hairSalon) {
        var store = StrangePackageNameShopsServicesHairSalonStore();
        mapTestTemplateRefactorStrangePackageNameShopsServicesHairSalonToStrangePackageNameShopsServicesHairSalonStore(hairSalon, store);
        return store;
      }).toList());
    }
  }

  static dynamic createTestTemplateRefactorHairDresserFromHairDresserStore(HairDresserStore store) {
    if (store == null) {
      return null;
    }
    var hairDresser = {};
    mapHairDresserStoreToTestTemplateRefactorHairDresser(store, hairDresser);
    return hairDresser;
  }

  static void mapHairDresserStoreToTestTemplateRefactorHairDresser(HairDresserStore store, dynamic hairDresser) {
    hairDresser['__identifier'] = store.internal__identifier;
    hairDresser['__signedIdentifier'] = store.internal__signedIdentifier;
    hairDresser['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    hairDresser['name'] = store.name;
    // Relations
    if (store.shops != null) {
      hairDresser['shops'] = store.shops
          .map<dynamic>(createTestTemplateRefactorStrangePackageNameShopsServicesHairSalonFromStrangePackageNameShopsServicesHairSalonStore)
          .toList();
    }
  }

  static dynamic createTestTemplateRefactorHairDresserForCreateAndUpdateFromHairDresserStore(HairDresserStore store) {
    var hairDresser = {};
    mapHairDresserStoreToTestTemplateRefactorHairDresserForCreateAndUpdate(store, hairDresser);
    return hairDresser;
  }

  static void mapHairDresserStoreToTestTemplateRefactorHairDresserForCreateAndUpdate(HairDresserStore store, dynamic hairDresser) {
    // Identifier
    hairDresser['__referenceId'] = store.internal__referenceIdentifier;
    hairDresser['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    hairDresser['name'] = store.name;
    // Relations
    if (store.shops != null) {
      hairDresser['shops'] = store.shops.map<dynamic>((store) {
        return createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsServicesHairSalon(store);
      }).toList();
    }
  }

  // For rangeable handling
  static dynamic createTestTemplateRefactorExtensionGetRangeInputHairDresserShopsFromHairDresserStore(HairDresserStore store) {
    if (store == null) {
      return null;
    }
    var hairDresser = {};
    mapHairDresserStoreToTestTemplateRefactorExtensionGetRangeInputHairDresserShops(hairDresser, store);
    return hairDresser;
  }

  static void mapHairDresserStoreToTestTemplateRefactorExtensionGetRangeInputHairDresserShops(dynamic hairDresser, HairDresserStore store) {
    var optionalHairDresser = createTestTemplateRefactorOptionalTransferobjecttypesHairDresser(store);

    hairDresser['owner'] = optionalHairDresser;
  }

  static dynamic createTestTemplateRefactorOptionalTransferobjecttypesHairDresser(HairDresserStore store) {
    if (store == null) {
      return null;
    }
    var optionalHairDresser = {};
    optionalHairDresser['__identifier'] = store.internal__identifier;
    optionalHairDresser['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalHairDresser['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalHairDresser['name'] = store.name;

    // Relations
    if (store.shops != null) {
      optionalHairDresser['shops'] =
          store.shops.map<dynamic>(createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsServicesHairSalon).toList();
    }
    return optionalHairDresser;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR OwnerInfo
  static OwnerInfoStore createOwnerInfoStoreFromTestTemplateRefactorOwnerInfo(dynamic ownerInfo) {
    if (ownerInfo == null) {
      return null;
    }
    var store = OwnerInfoStore();
    mapTestTemplateRefactorOwnerInfoToOwnerInfoStore(ownerInfo, store);
    return store;
  }

  static void mapTestTemplateRefactorOwnerInfoToOwnerInfoStore(dynamic ownerInfo, OwnerInfoStore store) {
    // Identifier
    store.internal__identifier = ownerInfo['__identifier'];
    store.internal__signedIdentifier = ownerInfo['__signedIdentifier'];
    store.internal__referenceIdentifier = ownerInfo['__referenceId'];
    store.internal__updatable = ownerInfo['__updateable'];
    store.internal__deletable = ownerInfo['__deleteable'];

    // Attributes
    store.name = ownerInfo['name'];
    // Relations
    if (ownerInfo['shops'] != null) {
      store.shops.addAll(ownerInfo['shops'].map<StrangePackageNameShopsGiftShopStore>((giftShop) {
        var store = StrangePackageNameShopsGiftShopStore();
        mapTestTemplateRefactorStrangePackageNameShopsGiftShopToStrangePackageNameShopsGiftShopStore(giftShop, store);
        return store;
      }).toList());
    }
  }

  static dynamic createTestTemplateRefactorOwnerInfoFromOwnerInfoStore(OwnerInfoStore store) {
    if (store == null) {
      return null;
    }
    var ownerInfo = {};
    mapOwnerInfoStoreToTestTemplateRefactorOwnerInfo(store, ownerInfo);
    return ownerInfo;
  }

  static void mapOwnerInfoStoreToTestTemplateRefactorOwnerInfo(OwnerInfoStore store, dynamic ownerInfo) {
    ownerInfo['__identifier'] = store.internal__identifier;
    ownerInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    ownerInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    ownerInfo['name'] = store.name;
    // Relations
    if (store.shops != null) {
      ownerInfo['shops'] = store.shops.map<dynamic>(createTestTemplateRefactorStrangePackageNameShopsGiftShopFromStrangePackageNameShopsGiftShopStore).toList();
    }
  }

  static dynamic createTestTemplateRefactorOwnerInfoForCreateAndUpdateFromOwnerInfoStore(OwnerInfoStore store) {
    var ownerInfo = {};
    mapOwnerInfoStoreToTestTemplateRefactorOwnerInfoForCreateAndUpdate(store, ownerInfo);
    return ownerInfo;
  }

  static void mapOwnerInfoStoreToTestTemplateRefactorOwnerInfoForCreateAndUpdate(OwnerInfoStore store, dynamic ownerInfo) {
    // Identifier
    ownerInfo['__referenceId'] = store.internal__referenceIdentifier;
    ownerInfo['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    ownerInfo['name'] = store.name;
    // Relations
    if (store.shops != null) {
      ownerInfo['shops'] = store.shops.map<dynamic>((store) {
        return createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsGiftShop(store);
      }).toList();
    }
  }

  // For rangeable handling
  static dynamic createTestTemplateRefactorExtensionGetRangeInputOwnerInfoShopsFromOwnerInfoStore(OwnerInfoStore store) {
    if (store == null) {
      return null;
    }
    var ownerInfo = {};
    mapOwnerInfoStoreToTestTemplateRefactorExtensionGetRangeInputOwnerInfoShops(ownerInfo, store);
    return ownerInfo;
  }

  static void mapOwnerInfoStoreToTestTemplateRefactorExtensionGetRangeInputOwnerInfoShops(dynamic ownerInfo, OwnerInfoStore store) {
    var optionalOwnerInfo = createTestTemplateRefactorOptionalTransferobjecttypesOwnerInfo(store);

    ownerInfo['owner'] = optionalOwnerInfo;
  }

  static dynamic createTestTemplateRefactorOptionalTransferobjecttypesOwnerInfo(OwnerInfoStore store) {
    if (store == null) {
      return null;
    }
    var optionalOwnerInfo = {};
    optionalOwnerInfo['__identifier'] = store.internal__identifier;
    optionalOwnerInfo['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalOwnerInfo['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalOwnerInfo['name'] = store.name;

    // Relations
    if (store.shops != null) {
      optionalOwnerInfo['shops'] = store.shops.map<dynamic>(createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsGiftShop).toList();
    }
    return optionalOwnerInfo;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR GiftShop
  static StrangePackageNameShopsGiftShopStore createStrangePackageNameShopsGiftShopStoreFromTestTemplateRefactorStrangePackageNameShopsGiftShop(
      dynamic giftShop) {
    if (giftShop == null) {
      return null;
    }
    var store = StrangePackageNameShopsGiftShopStore();
    mapTestTemplateRefactorStrangePackageNameShopsGiftShopToStrangePackageNameShopsGiftShopStore(giftShop, store);
    return store;
  }

  static void mapTestTemplateRefactorStrangePackageNameShopsGiftShopToStrangePackageNameShopsGiftShopStore(
      dynamic giftShop, StrangePackageNameShopsGiftShopStore store) {
    // Identifier
    store.internal__identifier = giftShop['__identifier'];
    store.internal__signedIdentifier = giftShop['__signedIdentifier'];
    store.internal__referenceIdentifier = giftShop['__referenceId'];
    store.internal__updatable = giftShop['__updateable'];
    store.internal__deletable = giftShop['__deleteable'];

    // Attributes
    store.name = giftShop['name'];
    // Relations
  }

  static dynamic createTestTemplateRefactorStrangePackageNameShopsGiftShopFromStrangePackageNameShopsGiftShopStore(StrangePackageNameShopsGiftShopStore store) {
    if (store == null) {
      return null;
    }
    var giftShop = {};
    mapStrangePackageNameShopsGiftShopStoreToTestTemplateRefactorStrangePackageNameShopsGiftShop(store, giftShop);
    return giftShop;
  }

  static void mapStrangePackageNameShopsGiftShopStoreToTestTemplateRefactorStrangePackageNameShopsGiftShop(
      StrangePackageNameShopsGiftShopStore store, dynamic giftShop) {
    giftShop['__identifier'] = store.internal__identifier;
    giftShop['__signedIdentifier'] = store.internal__signedIdentifier;
    giftShop['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    giftShop['name'] = store.name;
    // Relations
  }

  static dynamic createTestTemplateRefactorStrangePackageNameShopsGiftShopForCreateAndUpdateFromStrangePackageNameShopsGiftShopStore(
      StrangePackageNameShopsGiftShopStore store) {
    var giftShop = {};
    mapStrangePackageNameShopsGiftShopStoreToTestTemplateRefactorStrangePackageNameShopsGiftShopForCreateAndUpdate(store, giftShop);
    return giftShop;
  }

  static void mapStrangePackageNameShopsGiftShopStoreToTestTemplateRefactorStrangePackageNameShopsGiftShopForCreateAndUpdate(
      StrangePackageNameShopsGiftShopStore store, dynamic giftShop) {
    // Identifier
    giftShop['__referenceId'] = store.internal__referenceIdentifier;
    giftShop['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    giftShop['name'] = store.name;
    // Relations
  }

  // For rangeable handling

  static dynamic createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsGiftShop(StrangePackageNameShopsGiftShopStore store) {
    if (store == null) {
      return null;
    }
    var optionalGiftShop = {};
    optionalGiftShop['__identifier'] = store.internal__identifier;
    optionalGiftShop['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalGiftShop['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalGiftShop['name'] = store.name;

    // Relations
    return optionalGiftShop;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR OrganicMarket
  static StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore
      createStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStoreFromTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(
          dynamic organicMarket) {
    if (organicMarket == null) {
      return null;
    }
    var store = StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore();
    mapTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketToStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore(
        organicMarket, store);
    return store;
  }

  static void
      mapTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketToStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore(
          dynamic organicMarket, StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore store) {
    // Identifier
    store.internal__identifier = organicMarket['__identifier'];
    store.internal__signedIdentifier = organicMarket['__signedIdentifier'];
    store.internal__referenceIdentifier = organicMarket['__referenceId'];
    store.internal__updatable = organicMarket['__updateable'];
    store.internal__deletable = organicMarket['__deleteable'];

    // Attributes
    store.name = organicMarket['name'];
    // Relations
  }

  static dynamic
      createTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketFromStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore(
          StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore store) {
    if (store == null) {
      return null;
    }
    var organicMarket = {};
    mapStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStoreToTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(
        store, organicMarket);
    return organicMarket;
  }

  static void
      mapStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStoreToTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(
          StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore store, dynamic organicMarket) {
    organicMarket['__identifier'] = store.internal__identifier;
    organicMarket['__signedIdentifier'] = store.internal__signedIdentifier;
    organicMarket['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    organicMarket['name'] = store.name;
    // Relations
  }

  static dynamic
      createTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketForCreateAndUpdateFromStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore(
          StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore store) {
    var organicMarket = {};
    mapStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStoreToTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketForCreateAndUpdate(
        store, organicMarket);
    return organicMarket;
  }

  static void
      mapStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStoreToTestTemplateRefactorStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketForCreateAndUpdate(
          StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore store, dynamic organicMarket) {
    // Identifier
    organicMarket['__referenceId'] = store.internal__referenceIdentifier;
    organicMarket['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    organicMarket['name'] = store.name;
    // Relations
  }

  // For rangeable handling

  static dynamic createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarket(
      StrangePackageNameShopsMarketsOtherStrangeNameForAPackageOrganicMarketStore store) {
    if (store == null) {
      return null;
    }
    var optionalOrganicMarket = {};
    optionalOrganicMarket['__identifier'] = store.internal__identifier;
    optionalOrganicMarket['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalOrganicMarket['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalOrganicMarket['name'] = store.name;

    // Relations
    return optionalOrganicMarket;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR HairSalon
  static StrangePackageNameShopsServicesHairSalonStore
      createStrangePackageNameShopsServicesHairSalonStoreFromTestTemplateRefactorStrangePackageNameShopsServicesHairSalon(dynamic hairSalon) {
    if (hairSalon == null) {
      return null;
    }
    var store = StrangePackageNameShopsServicesHairSalonStore();
    mapTestTemplateRefactorStrangePackageNameShopsServicesHairSalonToStrangePackageNameShopsServicesHairSalonStore(hairSalon, store);
    return store;
  }

  static void mapTestTemplateRefactorStrangePackageNameShopsServicesHairSalonToStrangePackageNameShopsServicesHairSalonStore(
      dynamic hairSalon, StrangePackageNameShopsServicesHairSalonStore store) {
    // Identifier
    store.internal__identifier = hairSalon['__identifier'];
    store.internal__signedIdentifier = hairSalon['__signedIdentifier'];
    store.internal__referenceIdentifier = hairSalon['__referenceId'];
    store.internal__updatable = hairSalon['__updateable'];
    store.internal__deletable = hairSalon['__deleteable'];

    // Attributes
    store.name = hairSalon['name'];
    // Relations
  }

  static dynamic createTestTemplateRefactorStrangePackageNameShopsServicesHairSalonFromStrangePackageNameShopsServicesHairSalonStore(
      StrangePackageNameShopsServicesHairSalonStore store) {
    if (store == null) {
      return null;
    }
    var hairSalon = {};
    mapStrangePackageNameShopsServicesHairSalonStoreToTestTemplateRefactorStrangePackageNameShopsServicesHairSalon(store, hairSalon);
    return hairSalon;
  }

  static void mapStrangePackageNameShopsServicesHairSalonStoreToTestTemplateRefactorStrangePackageNameShopsServicesHairSalon(
      StrangePackageNameShopsServicesHairSalonStore store, dynamic hairSalon) {
    hairSalon['__identifier'] = store.internal__identifier;
    hairSalon['__signedIdentifier'] = store.internal__signedIdentifier;
    hairSalon['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    hairSalon['name'] = store.name;
    // Relations
  }

  static dynamic createTestTemplateRefactorStrangePackageNameShopsServicesHairSalonForCreateAndUpdateFromStrangePackageNameShopsServicesHairSalonStore(
      StrangePackageNameShopsServicesHairSalonStore store) {
    var hairSalon = {};
    mapStrangePackageNameShopsServicesHairSalonStoreToTestTemplateRefactorStrangePackageNameShopsServicesHairSalonForCreateAndUpdate(store, hairSalon);
    return hairSalon;
  }

  static void mapStrangePackageNameShopsServicesHairSalonStoreToTestTemplateRefactorStrangePackageNameShopsServicesHairSalonForCreateAndUpdate(
      StrangePackageNameShopsServicesHairSalonStore store, dynamic hairSalon) {
    // Identifier
    hairSalon['__referenceId'] = store.internal__referenceIdentifier;
    hairSalon['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    hairSalon['name'] = store.name;
    // Relations
  }

  // For rangeable handling

  static dynamic createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsServicesHairSalon(
      StrangePackageNameShopsServicesHairSalonStore store) {
    if (store == null) {
      return null;
    }
    var optionalHairSalon = {};
    optionalHairSalon['__identifier'] = store.internal__identifier;
    optionalHairSalon['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalHairSalon['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalHairSalon['name'] = store.name;

    // Relations
    return optionalHairSalon;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR DentalClinic
  static StrangePackageNameShopsServicesMedicalServicesDentalClinicStore
      createStrangePackageNameShopsServicesMedicalServicesDentalClinicStoreFromTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinic(
          dynamic dentalClinic) {
    if (dentalClinic == null) {
      return null;
    }
    var store = StrangePackageNameShopsServicesMedicalServicesDentalClinicStore();
    mapTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinicToStrangePackageNameShopsServicesMedicalServicesDentalClinicStore(
        dentalClinic, store);
    return store;
  }

  static void
      mapTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinicToStrangePackageNameShopsServicesMedicalServicesDentalClinicStore(
          dynamic dentalClinic, StrangePackageNameShopsServicesMedicalServicesDentalClinicStore store) {
    // Identifier
    store.internal__identifier = dentalClinic['__identifier'];
    store.internal__signedIdentifier = dentalClinic['__signedIdentifier'];
    store.internal__referenceIdentifier = dentalClinic['__referenceId'];
    store.internal__updatable = dentalClinic['__updateable'];
    store.internal__deletable = dentalClinic['__deleteable'];

    // Attributes
    store.name = dentalClinic['name'];
    // Relations
  }

  static dynamic
      createTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinicFromStrangePackageNameShopsServicesMedicalServicesDentalClinicStore(
          StrangePackageNameShopsServicesMedicalServicesDentalClinicStore store) {
    if (store == null) {
      return null;
    }
    var dentalClinic = {};
    mapStrangePackageNameShopsServicesMedicalServicesDentalClinicStoreToTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinic(
        store, dentalClinic);
    return dentalClinic;
  }

  static void
      mapStrangePackageNameShopsServicesMedicalServicesDentalClinicStoreToTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinic(
          StrangePackageNameShopsServicesMedicalServicesDentalClinicStore store, dynamic dentalClinic) {
    dentalClinic['__identifier'] = store.internal__identifier;
    dentalClinic['__signedIdentifier'] = store.internal__signedIdentifier;
    dentalClinic['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    dentalClinic['name'] = store.name;
    // Relations
  }

  static dynamic
      createTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinicForCreateAndUpdateFromStrangePackageNameShopsServicesMedicalServicesDentalClinicStore(
          StrangePackageNameShopsServicesMedicalServicesDentalClinicStore store) {
    var dentalClinic = {};
    mapStrangePackageNameShopsServicesMedicalServicesDentalClinicStoreToTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinicForCreateAndUpdate(
        store, dentalClinic);
    return dentalClinic;
  }

  static void
      mapStrangePackageNameShopsServicesMedicalServicesDentalClinicStoreToTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesDentalClinicForCreateAndUpdate(
          StrangePackageNameShopsServicesMedicalServicesDentalClinicStore store, dynamic dentalClinic) {
    // Identifier
    dentalClinic['__referenceId'] = store.internal__referenceIdentifier;
    dentalClinic['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    dentalClinic['name'] = store.name;
    // Relations
  }

  // For rangeable handling

  static dynamic createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsServicesMedicalServicesDentalClinic(
      StrangePackageNameShopsServicesMedicalServicesDentalClinicStore store) {
    if (store == null) {
      return null;
    }
    var optionalDentalClinic = {};
    optionalDentalClinic['__identifier'] = store.internal__identifier;
    optionalDentalClinic['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalDentalClinic['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalDentalClinic['name'] = store.name;

    // Relations
    return optionalDentalClinic;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

  // MAPPERS FOR OrganicMarket
  static StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore
      createStrangePackageNameShopsServicesMedicalServicesOrganicMarketStoreFromTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarket(
          dynamic organicMarket) {
    if (organicMarket == null) {
      return null;
    }
    var store = StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore();
    mapTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarketToStrangePackageNameShopsServicesMedicalServicesOrganicMarketStore(
        organicMarket, store);
    return store;
  }

  static void
      mapTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarketToStrangePackageNameShopsServicesMedicalServicesOrganicMarketStore(
          dynamic organicMarket, StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore store) {
    // Identifier
    store.internal__identifier = organicMarket['__identifier'];
    store.internal__signedIdentifier = organicMarket['__signedIdentifier'];
    store.internal__referenceIdentifier = organicMarket['__referenceId'];
    store.internal__updatable = organicMarket['__updateable'];
    store.internal__deletable = organicMarket['__deleteable'];

    // Attributes
    store.name = organicMarket['name'];
    // Relations
  }

  static dynamic
      createTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarketFromStrangePackageNameShopsServicesMedicalServicesOrganicMarketStore(
          StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore store) {
    if (store == null) {
      return null;
    }
    var organicMarket = {};
    mapStrangePackageNameShopsServicesMedicalServicesOrganicMarketStoreToTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarket(
        store, organicMarket);
    return organicMarket;
  }

  static void
      mapStrangePackageNameShopsServicesMedicalServicesOrganicMarketStoreToTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarket(
          StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore store, dynamic organicMarket) {
    organicMarket['__identifier'] = store.internal__identifier;
    organicMarket['__signedIdentifier'] = store.internal__signedIdentifier;
    organicMarket['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    organicMarket['name'] = store.name;
    // Relations
  }

  static dynamic
      createTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarketForCreateAndUpdateFromStrangePackageNameShopsServicesMedicalServicesOrganicMarketStore(
          StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore store) {
    var organicMarket = {};
    mapStrangePackageNameShopsServicesMedicalServicesOrganicMarketStoreToTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarketForCreateAndUpdate(
        store, organicMarket);
    return organicMarket;
  }

  static void
      mapStrangePackageNameShopsServicesMedicalServicesOrganicMarketStoreToTestTemplateRefactorStrangePackageNameShopsServicesMedicalServicesOrganicMarketForCreateAndUpdate(
          StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore store, dynamic organicMarket) {
    // Identifier
    organicMarket['__referenceId'] = store.internal__referenceIdentifier;
    organicMarket['__signedIdentifier'] = store.internal__signedIdentifier;

    // Attributes
    organicMarket['name'] = store.name;
    // Relations
  }

  // For rangeable handling

  static dynamic createTestTemplateRefactorOptionalTransferobjecttypesStrangePackageNameShopsServicesMedicalServicesOrganicMarket(
      StrangePackageNameShopsServicesMedicalServicesOrganicMarketStore store) {
    if (store == null) {
      return null;
    }
    var optionalOrganicMarket = {};
    optionalOrganicMarket['__identifier'] = store.internal__identifier;
    optionalOrganicMarket['__signedIdentifier'] = store.internal__signedIdentifier;
    optionalOrganicMarket['__referenceId'] = store.internal__referenceIdentifier;

    // Attributes
    optionalOrganicMarket['name'] = store.name;

    // Relations
    return optionalOrganicMarket;
  }
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

}
