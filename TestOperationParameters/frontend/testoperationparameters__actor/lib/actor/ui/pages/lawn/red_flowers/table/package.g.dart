// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.lawn.red_flowers.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$LawnRedFlowersTablePageStore on _LawnRedFlowersTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_LawnRedFlowersTablePageStore.getPlusRowSize')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_LawnRedFlowersTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_LawnRedFlowersTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_LawnRedFlowersTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_LawnRedFlowersTablePageStore.targetStore');

  @override
  FlowerStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(FlowerStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_LawnRedFlowersTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_LawnRedFlowersTablePageStore.availableFilterList');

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

  final _$redFlowersQueryLimitAtom = Atom(name: '_LawnRedFlowersTablePageStore.redFlowersQueryLimit');

  @override
  int get redFlowersQueryLimit {
    _$redFlowersQueryLimitAtom.reportRead();
    return super.redFlowersQueryLimit;
  }

  @override
  set redFlowersQueryLimit(int value) {
    _$redFlowersQueryLimitAtom.reportWrite(value, super.redFlowersQueryLimit, () {
      super.redFlowersQueryLimit = value;
    });
  }

  final _$nextButtonEnableAtom = Atom(name: '_LawnRedFlowersTablePageStore.nextButtonEnable');

  @override
  bool get nextButtonEnable {
    _$nextButtonEnableAtom.reportRead();
    return super.nextButtonEnable;
  }

  @override
  set nextButtonEnable(bool value) {
    _$nextButtonEnableAtom.reportWrite(value, super.nextButtonEnable, () {
      super.nextButtonEnable = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_LawnRedFlowersTablePageStore.nextPageCounter');

  @override
  int get nextPageCounter {
    _$nextPageCounterAtom.reportRead();
    return super.nextPageCounter;
  }

  @override
  set nextPageCounter(int value) {
    _$nextPageCounterAtom.reportWrite(value, super.nextPageCounter, () {
      super.nextPageCounter = value;
    });
  }

  final _$nextPageIsEmptyAtom = Atom(name: '_LawnRedFlowersTablePageStore.nextPageIsEmpty');

  @override
  bool get nextPageIsEmpty {
    _$nextPageIsEmptyAtom.reportRead();
    return super.nextPageIsEmpty;
  }

  @override
  set nextPageIsEmpty(bool value) {
    _$nextPageIsEmptyAtom.reportWrite(value, super.nextPageIsEmpty, () {
      super.nextPageIsEmpty = value;
    });
  }

  final _$redFlowersSortColumnIndexAtom = Atom(name: '_LawnRedFlowersTablePageStore.redFlowersSortColumnIndex');

  @override
  int get redFlowersSortColumnIndex {
    _$redFlowersSortColumnIndexAtom.reportRead();
    return super.redFlowersSortColumnIndex;
  }

  @override
  set redFlowersSortColumnIndex(int value) {
    _$redFlowersSortColumnIndexAtom.reportWrite(value, super.redFlowersSortColumnIndex, () {
      super.redFlowersSortColumnIndex = value;
    });
  }

  final _$redFlowersSortColumnNameAtom = Atom(name: '_LawnRedFlowersTablePageStore.redFlowersSortColumnName');

  @override
  String get redFlowersSortColumnName {
    _$redFlowersSortColumnNameAtom.reportRead();
    return super.redFlowersSortColumnName;
  }

  @override
  set redFlowersSortColumnName(String value) {
    _$redFlowersSortColumnNameAtom.reportWrite(value, super.redFlowersSortColumnName, () {
      super.redFlowersSortColumnName = value;
    });
  }

  final _$redFlowersSortAscAtom = Atom(name: '_LawnRedFlowersTablePageStore.redFlowersSortAsc');

  @override
  bool get redFlowersSortAsc {
    _$redFlowersSortAscAtom.reportRead();
    return super.redFlowersSortAsc;
  }

  @override
  set redFlowersSortAsc(bool value) {
    _$redFlowersSortAscAtom.reportWrite(value, super.redFlowersSortAsc, () {
      super.redFlowersSortAsc = value;
    });
  }

  final _$lawnRedFlowersStoreFutureAtom = Atom(name: '_LawnRedFlowersTablePageStore.lawnRedFlowersStoreFuture');

  @override
  ObservableFuture<dynamic> get lawnRedFlowersStoreFuture {
    _$lawnRedFlowersStoreFutureAtom.reportRead();
    return super.lawnRedFlowersStoreFuture;
  }

  @override
  set lawnRedFlowersStoreFuture(ObservableFuture<dynamic> value) {
    _$lawnRedFlowersStoreFutureAtom.reportWrite(value, super.lawnRedFlowersStoreFuture, () {
      super.lawnRedFlowersStoreFuture = value;
    });
  }

  final _$getRedFlowersAsyncAction = AsyncAction('_LawnRedFlowersTablePageStore.getRedFlowers');

  @override
  Future<List<FlowerStore>> getRedFlowers(LawnStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getRedFlowersAsyncAction.run(() => super.getRedFlowers(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteFlowerAsyncAction = AsyncAction('_LawnRedFlowersTablePageStore.deleteFlower');

  @override
  Future<void> deleteFlower(FlowerStore targetStore, LawnStore ownerStore) {
    return _$deleteFlowerAsyncAction.run(() => super.deleteFlower(targetStore, ownerStore));
  }

  final _$updateFlowerAsyncAction = AsyncAction('_LawnRedFlowersTablePageStore.updateFlower');

  @override
  Future<void> updateFlower(LawnStore ownerStore, FlowerStore newTargetStore) {
    return _$updateFlowerAsyncAction.run(() => super.updateFlower(ownerStore, newTargetStore));
  }

  final _$_LawnRedFlowersTablePageStoreActionController = ActionController(name: '_LawnRedFlowersTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_LawnRedFlowersTablePageStoreActionController.startAction(name: '_LawnRedFlowersTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_LawnRedFlowersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_LawnRedFlowersTablePageStoreActionController.startAction(name: '_LawnRedFlowersTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_LawnRedFlowersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setRedFlowersQueryLimit(double queryLimit) {
    final _$actionInfo = _$_LawnRedFlowersTablePageStoreActionController.startAction(name: '_LawnRedFlowersTablePageStore.setRedFlowersQueryLimit');
    try {
      return super.setRedFlowersQueryLimit(queryLimit);
    } finally {
      _$_LawnRedFlowersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void redFlowersSetSort(LawnStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_LawnRedFlowersTablePageStoreActionController.startAction(name: '_LawnRedFlowersTablePageStore.redFlowersSetSort');
    try {
      return super.redFlowersSetSort(ownerStore, context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_LawnRedFlowersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
redFlowersQueryLimit: ${redFlowersQueryLimit},
nextButtonEnable: ${nextButtonEnable},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
redFlowersSortColumnIndex: ${redFlowersSortColumnIndex},
redFlowersSortColumnName: ${redFlowersSortColumnName},
redFlowersSortAsc: ${redFlowersSortAsc},
lawnRedFlowersStoreFuture: ${lawnRedFlowersStoreFuture},
getPlusRowSize: ${getPlusRowSize},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
