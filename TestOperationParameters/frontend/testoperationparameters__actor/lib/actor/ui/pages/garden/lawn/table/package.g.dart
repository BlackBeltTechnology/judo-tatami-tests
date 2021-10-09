// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.garden.lawn.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenLawnTablePageStore on _GardenLawnTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize => (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_GardenLawnTablePageStore.getPlusRowSize')).value;

  final _$errorMessageAtom = Atom(name: '_GardenLawnTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_GardenLawnTablePageStore.targetStore');

  @override
  LawnStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(LawnStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_GardenLawnTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_GardenLawnTablePageStore.availableFilterList');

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

  final _$lawnQueryLimitAtom = Atom(name: '_GardenLawnTablePageStore.lawnQueryLimit');

  @override
  int get lawnQueryLimit {
    _$lawnQueryLimitAtom.reportRead();
    return super.lawnQueryLimit;
  }

  @override
  set lawnQueryLimit(int value) {
    _$lawnQueryLimitAtom.reportWrite(value, super.lawnQueryLimit, () {
      super.lawnQueryLimit = value;
    });
  }

  final _$gardenLawnStoreFutureAtom = Atom(name: '_GardenLawnTablePageStore.gardenLawnStoreFuture');

  @override
  ObservableFuture<dynamic> get gardenLawnStoreFuture {
    _$gardenLawnStoreFutureAtom.reportRead();
    return super.gardenLawnStoreFuture;
  }

  @override
  set gardenLawnStoreFuture(ObservableFuture<dynamic> value) {
    _$gardenLawnStoreFutureAtom.reportWrite(value, super.gardenLawnStoreFuture, () {
      super.gardenLawnStoreFuture = value;
    });
  }

  final _$getLawnAsyncAction = AsyncAction('_GardenLawnTablePageStore.getLawn');

  @override
  Future<LawnStore> getLawn(GardenStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getLawnAsyncAction.run(() => super.getLawn(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$_GardenLawnTablePageStoreActionController = ActionController(name: '_GardenLawnTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_GardenLawnTablePageStoreActionController.startAction(name: '_GardenLawnTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_GardenLawnTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_GardenLawnTablePageStoreActionController.startAction(name: '_GardenLawnTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_GardenLawnTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setLawnQueryLimit(double queryLimit) {
    final _$actionInfo = _$_GardenLawnTablePageStoreActionController.startAction(name: '_GardenLawnTablePageStore.setLawnQueryLimit');
    try {
      return super.setLawnQueryLimit(queryLimit);
    } finally {
      _$_GardenLawnTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
lawnQueryLimit: ${lawnQueryLimit},
gardenLawnStoreFuture: ${gardenLawnStoreFuture},
getPlusRowSize: ${getPlusRowSize}
    ''';
  }
}
