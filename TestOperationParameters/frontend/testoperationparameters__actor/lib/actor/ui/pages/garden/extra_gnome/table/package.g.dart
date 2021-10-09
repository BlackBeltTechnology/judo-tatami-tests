// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.garden.extra_gnome.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenExtraGnomeTablePageStore on _GardenExtraGnomeTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_GardenExtraGnomeTablePageStore.getPlusRowSize')).value;

  final _$errorMessageAtom = Atom(name: '_GardenExtraGnomeTablePageStore.errorMessage');

  @override
  String get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  final _$targetStoreAtom = Atom(name: '_GardenExtraGnomeTablePageStore.targetStore');

  @override
  GnomeStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(GnomeStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_GardenExtraGnomeTablePageStore.pageMaxCol');

  @override
  int get pageMaxCol {
    _$pageMaxColAtom.reportRead();
    return super.pageMaxCol;
  }

  @override
  set pageMaxCol(int value) {
    _$pageMaxColAtom.reportWrite(value, super.pageMaxCol, () {
      super.pageMaxCol = value;
    });
  }

  final _$availableFilterListAtom = Atom(name: '_GardenExtraGnomeTablePageStore.availableFilterList');

  @override
  ObservableList<FilterStore> get availableFilterList {
    _$availableFilterListAtom.reportRead();
    return super.availableFilterList;
  }

  @override
  set availableFilterList(ObservableList<FilterStore> value) {
    _$availableFilterListAtom.reportWrite(value, super.availableFilterList, () {
      super.availableFilterList = value;
    });
  }

  final _$extraGnomeQueryLimitAtom = Atom(name: '_GardenExtraGnomeTablePageStore.extraGnomeQueryLimit');

  @override
  int get extraGnomeQueryLimit {
    _$extraGnomeQueryLimitAtom.reportRead();
    return super.extraGnomeQueryLimit;
  }

  @override
  set extraGnomeQueryLimit(int value) {
    _$extraGnomeQueryLimitAtom.reportWrite(value, super.extraGnomeQueryLimit, () {
      super.extraGnomeQueryLimit = value;
    });
  }

  final _$gardenExtraGnomeStoreFutureAtom = Atom(name: '_GardenExtraGnomeTablePageStore.gardenExtraGnomeStoreFuture');

  @override
  ObservableFuture<dynamic> get gardenExtraGnomeStoreFuture {
    _$gardenExtraGnomeStoreFutureAtom.reportRead();
    return super.gardenExtraGnomeStoreFuture;
  }

  @override
  set gardenExtraGnomeStoreFuture(ObservableFuture<dynamic> value) {
    _$gardenExtraGnomeStoreFutureAtom.reportWrite(value, super.gardenExtraGnomeStoreFuture, () {
      super.gardenExtraGnomeStoreFuture = value;
    });
  }

  final _$getExtraGnomeAsyncAction = AsyncAction('_GardenExtraGnomeTablePageStore.getExtraGnome');

  @override
  Future<GnomeStore> getExtraGnome(GardenStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getExtraGnomeAsyncAction.run(() => super.getExtraGnome(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$_GardenExtraGnomeTablePageStoreActionController = ActionController(name: '_GardenExtraGnomeTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_GardenExtraGnomeTablePageStoreActionController.startAction(name: '_GardenExtraGnomeTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_GardenExtraGnomeTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_GardenExtraGnomeTablePageStoreActionController.startAction(name: '_GardenExtraGnomeTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_GardenExtraGnomeTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setExtraGnomeQueryLimit(double queryLimit) {
    final _$actionInfo = _$_GardenExtraGnomeTablePageStoreActionController.startAction(name: '_GardenExtraGnomeTablePageStore.setExtraGnomeQueryLimit');
    try {
      return super.setExtraGnomeQueryLimit(queryLimit);
    } finally {
      _$_GardenExtraGnomeTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
extraGnomeQueryLimit: ${extraGnomeQueryLimit},
gardenExtraGnomeStoreFuture: ${gardenExtraGnomeStoreFuture},
getPlusRowSize: ${getPlusRowSize}
    ''';
  }
}
