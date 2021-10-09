// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.store;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$FruitInfoStore on _FruitInfoStore, Store {
  final _$internal__updatableAtom = Atom(name: '_FruitInfoStore.internal__updatable');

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

  final _$internal__deletableAtom = Atom(name: '_FruitInfoStore.internal__deletable');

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

  final _$quantityAtom = Atom(name: '_FruitInfoStore.quantity');

  @override
  int get quantity {
    _$quantityAtom.reportRead();
    return super.quantity;
  }

  @override
  set quantity(int value) {
    _$quantityAtom.reportWrite(value, super.quantity, () {
      super.quantity = value;
    });
  }

  final _$typeAtom = Atom(name: '_FruitInfoStore.type');

  @override
  String get type {
    _$typeAtom.reportRead();
    return super.type;
  }

  @override
  set type(String value) {
    _$typeAtom.reportWrite(value, super.type, () {
      super.type = value;
    });
  }

  final _$_FruitInfoStoreActionController = ActionController(name: '_FruitInfoStore');

  @override
  void setQuantity(int quantity) {
    final _$actionInfo = _$_FruitInfoStoreActionController.startAction(name: '_FruitInfoStore.setQuantity');
    try {
      return super.setQuantity(quantity);
    } finally {
      _$_FruitInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setType(String type) {
    final _$actionInfo = _$_FruitInfoStoreActionController.startAction(name: '_FruitInfoStore.setType');
    try {
      return super.setType(type);
    } finally {
      _$_FruitInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateWith(FruitInfoStore storeToClone) {
    final _$actionInfo = _$_FruitInfoStoreActionController.startAction(name: '_FruitInfoStore.updateWith');
    try {
      return super.updateWith(storeToClone);
    } finally {
      _$_FruitInfoStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
internal__updatable: ${internal__updatable},
internal__deletable: ${internal__deletable},
quantity: ${quantity},
type: ${type}
    ''';
  }
}

mixin _$WallShelfStore on _WallShelfStore, Store {
  final _$internal__updatableAtom = Atom(name: '_WallShelfStore.internal__updatable');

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

  final _$internal__deletableAtom = Atom(name: '_WallShelfStore.internal__deletable');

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

  final _$sizeAtom = Atom(name: '_WallShelfStore.size');

  @override
  TypesSize get size {
    _$sizeAtom.reportRead();
    return super.size;
  }

  @override
  set size(TypesSize value) {
    _$sizeAtom.reportWrite(value, super.size, () {
      super.size = value;
    });
  }

  final _$fruitsAtom = Atom(name: '_WallShelfStore.fruits');

  @override
  ObservableList<FruitInfoStore> get fruits {
    _$fruitsAtom.reportRead();
    return super.fruits;
  }

  @override
  set fruits(ObservableList<FruitInfoStore> value) {
    _$fruitsAtom.reportWrite(value, super.fruits, () {
      super.fruits = value;
    });
  }

  final _$_WallShelfStoreActionController = ActionController(name: '_WallShelfStore');

  @override
  void setSize(TypesSize size) {
    final _$actionInfo = _$_WallShelfStoreActionController.startAction(name: '_WallShelfStore.setSize');
    try {
      return super.setSize(size);
    } finally {
      _$_WallShelfStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setFruits(List<FruitInfoStore> fruits) {
    final _$actionInfo = _$_WallShelfStoreActionController.startAction(name: '_WallShelfStore.setFruits');
    try {
      return super.setFruits(fruits);
    } finally {
      _$_WallShelfStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateWith(WallShelfStore storeToClone) {
    final _$actionInfo = _$_WallShelfStoreActionController.startAction(name: '_WallShelfStore.updateWith');
    try {
      return super.updateWith(storeToClone);
    } finally {
      _$_WallShelfStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
internal__updatable: ${internal__updatable},
internal__deletable: ${internal__deletable},
size: ${size},
fruits: ${fruits}
    ''';
  }
}

mixin _$WindowStore on _WindowStore, Store {
  final _$internal__updatableAtom = Atom(name: '_WindowStore.internal__updatable');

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

  final _$internal__deletableAtom = Atom(name: '_WindowStore.internal__deletable');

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

  final _$cityAtom = Atom(name: '_WindowStore.city');

  @override
  String get city {
    _$cityAtom.reportRead();
    return super.city;
  }

  @override
  set city(String value) {
    _$cityAtom.reportWrite(value, super.city, () {
      super.city = value;
    });
  }

  final _$sumAtom = Atom(name: '_WindowStore.sum');

  @override
  int get sum {
    _$sumAtom.reportRead();
    return super.sum;
  }

  @override
  set sum(int value) {
    _$sumAtom.reportWrite(value, super.sum, () {
      super.sum = value;
    });
  }

  final _$_WindowStoreActionController = ActionController(name: '_WindowStore');

  @override
  void setCity(String city) {
    final _$actionInfo = _$_WindowStoreActionController.startAction(name: '_WindowStore.setCity');
    try {
      return super.setCity(city);
    } finally {
      _$_WindowStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setSum(int sum) {
    final _$actionInfo = _$_WindowStoreActionController.startAction(name: '_WindowStore.setSum');
    try {
      return super.setSum(sum);
    } finally {
      _$_WindowStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void updateWith(WindowStore storeToClone) {
    final _$actionInfo = _$_WindowStoreActionController.startAction(name: '_WindowStore.updateWith');
    try {
      return super.updateWith(storeToClone);
    } finally {
      _$_WindowStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
internal__updatable: ${internal__updatable},
internal__deletable: ${internal__deletable},
city: ${city},
sum: ${sum}
    ''';
  }
}
