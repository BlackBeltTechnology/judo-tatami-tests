// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.store;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ColourInfoStore on _ColourInfoStore, Store {
  final _$internal__updatableAtom = Atom(name: '_ColourInfoStore.internal__updatable');

  @override
  bool get internal__updatable {
    _$internal__updatableAtom.reportRead();
    return super.internal__updatable;
  }

  @override
  set internal__updatable(bool value) {
    _$internal__updatableAtom.reportWrite(value, super.internal__updatable, () {
      super.internal__updatable = value;
    });
  }

  final _$internal__deletableAtom = Atom(name: '_ColourInfoStore.internal__deletable');

  @override
  bool get internal__deletable {
    _$internal__deletableAtom.reportRead();
    return super.internal__deletable;
  }

  @override
  set internal__deletable(bool value) {
    _$internal__deletableAtom.reportWrite(value, super.internal__deletable, () {
      super.internal__deletable = value;
    });
  }

  final _$blueAtom = Atom(name: '_ColourInfoStore.blue');

  @override
  int get blue {
    _$blueAtom.reportRead();
    return super.blue;
  }

  @override
  set blue(int value) {
    _$blueAtom.reportWrite(value, super.blue, () {
      super.blue = value;
    });
  }

  final _$greenAtom = Atom(name: '_ColourInfoStore.green');

  @override
  int get green {
    _$greenAtom.reportRead();
    return super.green;
  }

  @override
  set green(int value) {
    _$greenAtom.reportWrite(value, super.green, () {
      super.green = value;
    });
  }

  final _$nameAtom = Atom(name: '_ColourInfoStore.name');

  @override
  String get name {
    _$nameAtom.reportRead();
    return super.name;
  }

  @override
  set name(String value) {
    _$nameAtom.reportWrite(value, super.name, () {
      super.name = value;
    });
  }

  final _$redAtom = Atom(name: '_ColourInfoStore.red');

  @override
  int get red {
    _$redAtom.reportRead();
    return super.red;
  }

  @override
  set red(int value) {
    _$redAtom.reportWrite(value, super.red, () {
      super.red = value;
    });
  }

  final _$doorInfoAtom = Atom(name: '_ColourInfoStore.doorInfo');

  @override
  ObservableList<DoorInfoStore> get doorInfo {
    _$doorInfoAtom.reportRead();
    return super.doorInfo;
  }

  @override
  set doorInfo(ObservableList<DoorInfoStore> value) {
    _$doorInfoAtom.reportWrite(value, super.doorInfo, () {
      super.doorInfo = value;
    });
  }

  final _$_ColourInfoStoreActionController = ActionController(name: '_ColourInfoStore');

  @override
  void setBlue(int blue) {
    final _$actionInfo = _$_ColourInfoStoreActionController.startAction(name: '_ColourInfoStore.setBlue');
    try {
      return super.setBlue(blue);
    } finally {
      _$_ColourInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setGreen(int green) {
    final _$actionInfo = _$_ColourInfoStoreActionController.startAction(name: '_ColourInfoStore.setGreen');
    try {
      return super.setGreen(green);
    } finally {
      _$_ColourInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setName(String name) {
    final _$actionInfo = _$_ColourInfoStoreActionController.startAction(name: '_ColourInfoStore.setName');
    try {
      return super.setName(name);
    } finally {
      _$_ColourInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setRed(int red) {
    final _$actionInfo = _$_ColourInfoStoreActionController.startAction(name: '_ColourInfoStore.setRed');
    try {
      return super.setRed(red);
    } finally {
      _$_ColourInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setDoorInfo(List<DoorInfoStore> doorInfo) {
    final _$actionInfo = _$_ColourInfoStoreActionController.startAction(name: '_ColourInfoStore.setDoorInfo');
    try {
      return super.setDoorInfo(doorInfo);
    } finally {
      _$_ColourInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateWith(ColourInfoStore storeToClone) {
    final _$actionInfo = _$_ColourInfoStoreActionController.startAction(name: '_ColourInfoStore.updateWith');
    try {
      return super.updateWith(storeToClone);
    } finally {
      _$_ColourInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
internal__updatable: ${internal__updatable},
internal__deletable: ${internal__deletable},
blue: ${blue},
green: ${green},
name: ${name},
red: ${red},
doorInfo: ${doorInfo}
    ''';
  }
}

mixin _$DoorInfoStore on _DoorInfoStore, Store {
  final _$internal__updatableAtom = Atom(name: '_DoorInfoStore.internal__updatable');

  @override
  bool get internal__updatable {
    _$internal__updatableAtom.reportRead();
    return super.internal__updatable;
  }

  @override
  set internal__updatable(bool value) {
    _$internal__updatableAtom.reportWrite(value, super.internal__updatable, () {
      super.internal__updatable = value;
    });
  }

  final _$internal__deletableAtom = Atom(name: '_DoorInfoStore.internal__deletable');

  @override
  bool get internal__deletable {
    _$internal__deletableAtom.reportRead();
    return super.internal__deletable;
  }

  @override
  set internal__deletable(bool value) {
    _$internal__deletableAtom.reportWrite(value, super.internal__deletable, () {
      super.internal__deletable = value;
    });
  }

  final _$materialAtom = Atom(name: '_DoorInfoStore.material');

  @override
  TestReadOnlyMaterial get material {
    _$materialAtom.reportRead();
    return super.material;
  }

  @override
  set material(TestReadOnlyMaterial value) {
    _$materialAtom.reportWrite(value, super.material, () {
      super.material = value;
    });
  }

  final _$selectMaterialAtom = Atom(name: '_DoorInfoStore.selectMaterial');

  @override
  bool get selectMaterial {
    _$selectMaterialAtom.reportRead();
    return super.selectMaterial;
  }

  @override
  set selectMaterial(bool value) {
    _$selectMaterialAtom.reportWrite(value, super.selectMaterial, () {
      super.selectMaterial = value;
    });
  }

  final _$signAtom = Atom(name: '_DoorInfoStore.sign');

  @override
  String get sign {
    _$signAtom.reportRead();
    return super.sign;
  }

  @override
  set sign(String value) {
    _$signAtom.reportWrite(value, super.sign, () {
      super.sign = value;
    });
  }

  final _$_DoorInfoStoreActionController = ActionController(name: '_DoorInfoStore');

  @override
  void setMaterial(TestReadOnlyMaterial material) {
    final _$actionInfo = _$_DoorInfoStoreActionController.startAction(name: '_DoorInfoStore.setMaterial');
    try {
      return super.setMaterial(material);
    } finally {
      _$_DoorInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setSelectMaterial(bool selectMaterial) {
    final _$actionInfo = _$_DoorInfoStoreActionController.startAction(name: '_DoorInfoStore.setSelectMaterial');
    try {
      return super.setSelectMaterial(selectMaterial);
    } finally {
      _$_DoorInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setSign(String sign) {
    final _$actionInfo = _$_DoorInfoStoreActionController.startAction(name: '_DoorInfoStore.setSign');
    try {
      return super.setSign(sign);
    } finally {
      _$_DoorInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateWith(DoorInfoStore storeToClone) {
    final _$actionInfo = _$_DoorInfoStoreActionController.startAction(name: '_DoorInfoStore.updateWith');
    try {
      return super.updateWith(storeToClone);
    } finally {
      _$_DoorInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
internal__updatable: ${internal__updatable},
internal__deletable: ${internal__deletable},
material: ${material},
selectMaterial: ${selectMaterial},
sign: ${sign}
    ''';
  }
}

mixin _$FurnitureInfoStore on _FurnitureInfoStore, Store {
  final _$internal__updatableAtom = Atom(name: '_FurnitureInfoStore.internal__updatable');

  @override
  bool get internal__updatable {
    _$internal__updatableAtom.reportRead();
    return super.internal__updatable;
  }

  @override
  set internal__updatable(bool value) {
    _$internal__updatableAtom.reportWrite(value, super.internal__updatable, () {
      super.internal__updatable = value;
    });
  }

  final _$internal__deletableAtom = Atom(name: '_FurnitureInfoStore.internal__deletable');

  @override
  bool get internal__deletable {
    _$internal__deletableAtom.reportRead();
    return super.internal__deletable;
  }

  @override
  set internal__deletable(bool value) {
    _$internal__deletableAtom.reportWrite(value, super.internal__deletable, () {
      super.internal__deletable = value;
    });
  }

  final _$materialAtom = Atom(name: '_FurnitureInfoStore.material');

  @override
  TestReadOnlyMaterial get material {
    _$materialAtom.reportRead();
    return super.material;
  }

  @override
  set material(TestReadOnlyMaterial value) {
    _$materialAtom.reportWrite(value, super.material, () {
      super.material = value;
    });
  }

  final _$nameAtom = Atom(name: '_FurnitureInfoStore.name');

  @override
  String get name {
    _$nameAtom.reportRead();
    return super.name;
  }

  @override
  set name(String value) {
    _$nameAtom.reportWrite(value, super.name, () {
      super.name = value;
    });
  }

  final _$priceAtom = Atom(name: '_FurnitureInfoStore.price');

  @override
  int get price {
    _$priceAtom.reportRead();
    return super.price;
  }

  @override
  set price(int value) {
    _$priceAtom.reportWrite(value, super.price, () {
      super.price = value;
    });
  }

  final _$selectMaterialAtom = Atom(name: '_FurnitureInfoStore.selectMaterial');

  @override
  bool get selectMaterial {
    _$selectMaterialAtom.reportRead();
    return super.selectMaterial;
  }

  @override
  set selectMaterial(bool value) {
    _$selectMaterialAtom.reportWrite(value, super.selectMaterial, () {
      super.selectMaterial = value;
    });
  }

  final _$_FurnitureInfoStoreActionController = ActionController(name: '_FurnitureInfoStore');

  @override
  void setMaterial(TestReadOnlyMaterial material) {
    final _$actionInfo = _$_FurnitureInfoStoreActionController.startAction(name: '_FurnitureInfoStore.setMaterial');
    try {
      return super.setMaterial(material);
    } finally {
      _$_FurnitureInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setName(String name) {
    final _$actionInfo = _$_FurnitureInfoStoreActionController.startAction(name: '_FurnitureInfoStore.setName');
    try {
      return super.setName(name);
    } finally {
      _$_FurnitureInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setPrice(int price) {
    final _$actionInfo = _$_FurnitureInfoStoreActionController.startAction(name: '_FurnitureInfoStore.setPrice');
    try {
      return super.setPrice(price);
    } finally {
      _$_FurnitureInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setSelectMaterial(bool selectMaterial) {
    final _$actionInfo = _$_FurnitureInfoStoreActionController.startAction(name: '_FurnitureInfoStore.setSelectMaterial');
    try {
      return super.setSelectMaterial(selectMaterial);
    } finally {
      _$_FurnitureInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateWith(FurnitureInfoStore storeToClone) {
    final _$actionInfo = _$_FurnitureInfoStoreActionController.startAction(name: '_FurnitureInfoStore.updateWith');
    try {
      return super.updateWith(storeToClone);
    } finally {
      _$_FurnitureInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
internal__updatable: ${internal__updatable},
internal__deletable: ${internal__deletable},
material: ${material},
name: ${name},
price: ${price},
selectMaterial: ${selectMaterial}
    ''';
  }
}

mixin _$RoomInfoStore on _RoomInfoStore, Store {
  final _$internal__updatableAtom = Atom(name: '_RoomInfoStore.internal__updatable');

  @override
  bool get internal__updatable {
    _$internal__updatableAtom.reportRead();
    return super.internal__updatable;
  }

  @override
  set internal__updatable(bool value) {
    _$internal__updatableAtom.reportWrite(value, super.internal__updatable, () {
      super.internal__updatable = value;
    });
  }

  final _$internal__deletableAtom = Atom(name: '_RoomInfoStore.internal__deletable');

  @override
  bool get internal__deletable {
    _$internal__deletableAtom.reportRead();
    return super.internal__deletable;
  }

  @override
  set internal__deletable(bool value) {
    _$internal__deletableAtom.reportWrite(value, super.internal__deletable, () {
      super.internal__deletable = value;
    });
  }

  final _$areaAtom = Atom(name: '_RoomInfoStore.area');

  @override
  double get area {
    _$areaAtom.reportRead();
    return super.area;
  }

  @override
  set area(double value) {
    _$areaAtom.reportWrite(value, super.area, () {
      super.area = value;
    });
  }

  final _$builtAtom = Atom(name: '_RoomInfoStore.built');

  @override
  DateTime get built {
    _$builtAtom.reportRead();
    return super.built;
  }

  @override
  set built(DateTime value) {
    _$builtAtom.reportWrite(value, super.built, () {
      super.built = value;
    });
  }

  final _$cozyAtom = Atom(name: '_RoomInfoStore.cozy');

  @override
  bool get cozy {
    _$cozyAtom.reportRead();
    return super.cozy;
  }

  @override
  set cozy(bool value) {
    _$cozyAtom.reportWrite(value, super.cozy, () {
      super.cozy = value;
    });
  }

  final _$feedbackAllowedAtom = Atom(name: '_RoomInfoStore.feedbackAllowed');

  @override
  bool get feedbackAllowed {
    _$feedbackAllowedAtom.reportRead();
    return super.feedbackAllowed;
  }

  @override
  set feedbackAllowed(bool value) {
    _$feedbackAllowedAtom.reportWrite(value, super.feedbackAllowed, () {
      super.feedbackAllowed = value;
    });
  }

  final _$furnishedAtom = Atom(name: '_RoomInfoStore.furnished');

  @override
  DateTime get furnished {
    _$furnishedAtom.reportRead();
    return super.furnished;
  }

  @override
  set furnished(DateTime value) {
    _$furnishedAtom.reportWrite(value, super.furnished, () {
      super.furnished = value;
    });
  }

  final _$goodbyeAtom = Atom(name: '_RoomInfoStore.goodbye');

  @override
  String get goodbye {
    _$goodbyeAtom.reportRead();
    return super.goodbye;
  }

  @override
  set goodbye(String value) {
    _$goodbyeAtom.reportWrite(value, super.goodbye, () {
      super.goodbye = value;
    });
  }

  final _$happyFeedbackAtom = Atom(name: '_RoomInfoStore.happyFeedback');

  @override
  String get happyFeedback {
    _$happyFeedbackAtom.reportRead();
    return super.happyFeedback;
  }

  @override
  set happyFeedback(String value) {
    _$happyFeedbackAtom.reportWrite(value, super.happyFeedback, () {
      super.happyFeedback = value;
    });
  }

  final _$messageAtom = Atom(name: '_RoomInfoStore.message');

  @override
  String get message {
    _$messageAtom.reportRead();
    return super.message;
  }

  @override
  set message(String value) {
    _$messageAtom.reportWrite(value, super.message, () {
      super.message = value;
    });
  }

  final _$moreInfoAtom = Atom(name: '_RoomInfoStore.moreInfo');

  @override
  String get moreInfo {
    _$moreInfoAtom.reportRead();
    return super.moreInfo;
  }

  @override
  set moreInfo(String value) {
    _$moreInfoAtom.reportWrite(value, super.moreInfo, () {
      super.moreInfo = value;
    });
  }

  final _$nameAtom = Atom(name: '_RoomInfoStore.name');

  @override
  String get name {
    _$nameAtom.reportRead();
    return super.name;
  }

  @override
  set name(String value) {
    _$nameAtom.reportWrite(value, super.name, () {
      super.name = value;
    });
  }

  final _$sadFeedbackAtom = Atom(name: '_RoomInfoStore.sadFeedback');

  @override
  String get sadFeedback {
    _$sadFeedbackAtom.reportRead();
    return super.sadFeedback;
  }

  @override
  set sadFeedback(String value) {
    _$sadFeedbackAtom.reportWrite(value, super.sadFeedback, () {
      super.sadFeedback = value;
    });
  }

  final _$styleAtom = Atom(name: '_RoomInfoStore.style');

  @override
  String get style {
    _$styleAtom.reportRead();
    return super.style;
  }

  @override
  set style(String value) {
    _$styleAtom.reportWrite(value, super.style, () {
      super.style = value;
    });
  }

  final _$uncomfyAtom = Atom(name: '_RoomInfoStore.uncomfy');

  @override
  bool get uncomfy {
    _$uncomfyAtom.reportRead();
    return super.uncomfy;
  }

  @override
  set uncomfy(bool value) {
    _$uncomfyAtom.reportWrite(value, super.uncomfy, () {
      super.uncomfy = value;
    });
  }

  final _$updateDoorsAtom = Atom(name: '_RoomInfoStore.updateDoors');

  @override
  bool get updateDoors {
    _$updateDoorsAtom.reportRead();
    return super.updateDoors;
  }

  @override
  set updateDoors(bool value) {
    _$updateDoorsAtom.reportWrite(value, super.updateDoors, () {
      super.updateDoors = value;
    });
  }

  final _$welcomeAtom = Atom(name: '_RoomInfoStore.welcome');

  @override
  String get welcome {
    _$welcomeAtom.reportRead();
    return super.welcome;
  }

  @override
  set welcome(String value) {
    _$welcomeAtom.reportWrite(value, super.welcome, () {
      super.welcome = value;
    });
  }

  final _$backDoorAtom = Atom(name: '_RoomInfoStore.backDoor');

  @override
  DoorInfoStore get backDoor {
    _$backDoorAtom.reportRead();
    return super.backDoor;
  }

  @override
  set backDoor(DoorInfoStore value) {
    _$backDoorAtom.reportWrite(value, super.backDoor, () {
      super.backDoor = value;
    });
  }

  final _$coloursAtom = Atom(name: '_RoomInfoStore.colours');

  @override
  ObservableList<ColourInfoStore> get colours {
    _$coloursAtom.reportRead();
    return super.colours;
  }

  @override
  set colours(ObservableList<ColourInfoStore> value) {
    _$coloursAtom.reportWrite(value, super.colours, () {
      super.colours = value;
    });
  }

  final _$frontDoorAtom = Atom(name: '_RoomInfoStore.frontDoor');

  @override
  DoorInfoStore get frontDoor {
    _$frontDoorAtom.reportRead();
    return super.frontDoor;
  }

  @override
  set frontDoor(DoorInfoStore value) {
    _$frontDoorAtom.reportWrite(value, super.frontDoor, () {
      super.frontDoor = value;
    });
  }

  final _$furnituresAtom = Atom(name: '_RoomInfoStore.furnitures');

  @override
  ObservableList<FurnitureInfoStore> get furnitures {
    _$furnituresAtom.reportRead();
    return super.furnitures;
  }

  @override
  set furnitures(ObservableList<FurnitureInfoStore> value) {
    _$furnituresAtom.reportWrite(value, super.furnitures, () {
      super.furnitures = value;
    });
  }

  final _$_RoomInfoStoreActionController = ActionController(name: '_RoomInfoStore');

  @override
  void setArea(double area) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setArea');
    try {
      return super.setArea(area);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setBuilt(DateTime built) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setBuilt');
    try {
      return super.setBuilt(built);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setCozy(bool cozy) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setCozy');
    try {
      return super.setCozy(cozy);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setFeedbackAllowed(bool feedbackAllowed) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setFeedbackAllowed');
    try {
      return super.setFeedbackAllowed(feedbackAllowed);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setFurnished(DateTime furnished) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setFurnished');
    try {
      return super.setFurnished(furnished);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setGoodbye(String goodbye) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setGoodbye');
    try {
      return super.setGoodbye(goodbye);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setHappyFeedback(String happyFeedback) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setHappyFeedback');
    try {
      return super.setHappyFeedback(happyFeedback);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setMessage(String message) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setMessage');
    try {
      return super.setMessage(message);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setMoreInfo(String moreInfo) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setMoreInfo');
    try {
      return super.setMoreInfo(moreInfo);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setName(String name) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setName');
    try {
      return super.setName(name);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setSadFeedback(String sadFeedback) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setSadFeedback');
    try {
      return super.setSadFeedback(sadFeedback);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setStyle(String style) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setStyle');
    try {
      return super.setStyle(style);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setUncomfy(bool uncomfy) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setUncomfy');
    try {
      return super.setUncomfy(uncomfy);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setUpdateDoors(bool updateDoors) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setUpdateDoors');
    try {
      return super.setUpdateDoors(updateDoors);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setWelcome(String welcome) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setWelcome');
    try {
      return super.setWelcome(welcome);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setBackDoor(DoorInfoStore backDoor) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setBackDoor');
    try {
      return super.setBackDoor(backDoor);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setColours(List<ColourInfoStore> colours) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setColours');
    try {
      return super.setColours(colours);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setFrontDoor(DoorInfoStore frontDoor) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setFrontDoor');
    try {
      return super.setFrontDoor(frontDoor);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setFurnitures(List<FurnitureInfoStore> furnitures) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.setFurnitures');
    try {
      return super.setFurnitures(furnitures);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateWith(RoomInfoStore storeToClone) {
    final _$actionInfo = _$_RoomInfoStoreActionController.startAction(name: '_RoomInfoStore.updateWith');
    try {
      return super.updateWith(storeToClone);
    } finally {
      _$_RoomInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
internal__updatable: ${internal__updatable},
internal__deletable: ${internal__deletable},
area: ${area},
built: ${built},
cozy: ${cozy},
feedbackAllowed: ${feedbackAllowed},
furnished: ${furnished},
goodbye: ${goodbye},
happyFeedback: ${happyFeedback},
message: ${message},
moreInfo: ${moreInfo},
name: ${name},
sadFeedback: ${sadFeedback},
style: ${style},
uncomfy: ${uncomfy},
updateDoors: ${updateDoors},
welcome: ${welcome},
backDoor: ${backDoor},
colours: ${colours},
frontDoor: ${frontDoor},
furnitures: ${furnitures}
    ''';
  }
}
