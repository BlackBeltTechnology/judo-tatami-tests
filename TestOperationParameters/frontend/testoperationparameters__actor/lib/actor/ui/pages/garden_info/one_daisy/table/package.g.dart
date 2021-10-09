// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.garden_info.one_daisy.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenInfoOneDaisyTablePageStore on _GardenInfoOneDaisyTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_GardenInfoOneDaisyTablePageStore.getPlusRowSize')).value;

  final _$errorMessageAtom = Atom(name: '_GardenInfoOneDaisyTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_GardenInfoOneDaisyTablePageStore.targetStore');

  @override
  FlowerInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(FlowerInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_GardenInfoOneDaisyTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_GardenInfoOneDaisyTablePageStore.availableFilterList');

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

  final _$oneDaisyQueryLimitAtom = Atom(name: '_GardenInfoOneDaisyTablePageStore.oneDaisyQueryLimit');

  @override
  int get oneDaisyQueryLimit {
    _$oneDaisyQueryLimitAtom.reportRead();
    return super.oneDaisyQueryLimit;
  }

  @override
  set oneDaisyQueryLimit(int value) {
    _$oneDaisyQueryLimitAtom.reportWrite(value, super.oneDaisyQueryLimit, () {
      super.oneDaisyQueryLimit = value;
    });
  }

  final _$gardenInfoOneDaisyStoreFutureAtom = Atom(name: '_GardenInfoOneDaisyTablePageStore.gardenInfoOneDaisyStoreFuture');

  @override
  ObservableFuture<dynamic> get gardenInfoOneDaisyStoreFuture {
    _$gardenInfoOneDaisyStoreFutureAtom.reportRead();
    return super.gardenInfoOneDaisyStoreFuture;
  }

  @override
  set gardenInfoOneDaisyStoreFuture(ObservableFuture<dynamic> value) {
    _$gardenInfoOneDaisyStoreFutureAtom.reportWrite(value, super.gardenInfoOneDaisyStoreFuture, () {
      super.gardenInfoOneDaisyStoreFuture = value;
    });
  }

  final _$getOneDaisyAsyncAction = AsyncAction('_GardenInfoOneDaisyTablePageStore.getOneDaisy');

  @override
  Future<FlowerInfoStore> getOneDaisy(GardenInfoStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getOneDaisyAsyncAction.run(() => super.getOneDaisy(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$_GardenInfoOneDaisyTablePageStoreActionController = ActionController(name: '_GardenInfoOneDaisyTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_GardenInfoOneDaisyTablePageStoreActionController.startAction(name: '_GardenInfoOneDaisyTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_GardenInfoOneDaisyTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_GardenInfoOneDaisyTablePageStoreActionController.startAction(name: '_GardenInfoOneDaisyTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_GardenInfoOneDaisyTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setOneDaisyQueryLimit(double queryLimit) {
    final _$actionInfo = _$_GardenInfoOneDaisyTablePageStoreActionController.startAction(name: '_GardenInfoOneDaisyTablePageStore.setOneDaisyQueryLimit');
    try {
      return super.setOneDaisyQueryLimit(queryLimit);
    } finally {
      _$_GardenInfoOneDaisyTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
oneDaisyQueryLimit: ${oneDaisyQueryLimit},
gardenInfoOneDaisyStoreFuture: ${gardenInfoOneDaisyStoreFuture},
getPlusRowSize: ${getPlusRowSize}
    ''';
  }
}
