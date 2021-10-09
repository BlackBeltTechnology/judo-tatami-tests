// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.garden.red_flowers.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$GardenRedFlowersTablePageStore on _GardenRedFlowersTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_GardenRedFlowersTablePageStore.getPlusRowSize')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_GardenRedFlowersTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_GardenRedFlowersTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_GardenRedFlowersTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_GardenRedFlowersTablePageStore.targetStore');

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

  final _$pageMaxColAtom = Atom(name: '_GardenRedFlowersTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_GardenRedFlowersTablePageStore.availableFilterList');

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

  final _$redFlowersQueryLimitAtom = Atom(name: '_GardenRedFlowersTablePageStore.redFlowersQueryLimit');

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

  final _$nextButtonEnableAtom = Atom(name: '_GardenRedFlowersTablePageStore.nextButtonEnable');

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

  final _$nextPageCounterAtom = Atom(name: '_GardenRedFlowersTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_GardenRedFlowersTablePageStore.nextPageIsEmpty');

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

  final _$redFlowersSortColumnIndexAtom = Atom(name: '_GardenRedFlowersTablePageStore.redFlowersSortColumnIndex');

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

  final _$redFlowersSortColumnNameAtom = Atom(name: '_GardenRedFlowersTablePageStore.redFlowersSortColumnName');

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

  final _$redFlowersSortAscAtom = Atom(name: '_GardenRedFlowersTablePageStore.redFlowersSortAsc');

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

  final _$gardenRedFlowersStoreFutureAtom = Atom(name: '_GardenRedFlowersTablePageStore.gardenRedFlowersStoreFuture');

  @override
  ObservableFuture<dynamic> get gardenRedFlowersStoreFuture {
    _$gardenRedFlowersStoreFutureAtom.reportRead();
    return super.gardenRedFlowersStoreFuture;
  }

  @override
  set gardenRedFlowersStoreFuture(ObservableFuture<dynamic> value) {
    _$gardenRedFlowersStoreFutureAtom.reportWrite(value, super.gardenRedFlowersStoreFuture, () {
      super.gardenRedFlowersStoreFuture = value;
    });
  }

  final _$getRedFlowersAsyncAction = AsyncAction('_GardenRedFlowersTablePageStore.getRedFlowers');

  @override
  Future<List<FlowerStore>> getRedFlowers(GardenStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getRedFlowersAsyncAction.run(() => super.getRedFlowers(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteFlowerAsyncAction = AsyncAction('_GardenRedFlowersTablePageStore.deleteFlower');

  @override
  Future<void> deleteFlower(FlowerStore targetStore, GardenStore ownerStore) {
    return _$deleteFlowerAsyncAction.run(() => super.deleteFlower(targetStore, ownerStore));
  }

  final _$updateFlowerAsyncAction = AsyncAction('_GardenRedFlowersTablePageStore.updateFlower');

  @override
  Future<void> updateFlower(GardenStore ownerStore, FlowerStore newTargetStore) {
    return _$updateFlowerAsyncAction.run(() => super.updateFlower(ownerStore, newTargetStore));
  }

  final _$_GardenRedFlowersTablePageStoreActionController = ActionController(name: '_GardenRedFlowersTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_GardenRedFlowersTablePageStoreActionController.startAction(name: '_GardenRedFlowersTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_GardenRedFlowersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_GardenRedFlowersTablePageStoreActionController.startAction(name: '_GardenRedFlowersTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_GardenRedFlowersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setRedFlowersQueryLimit(double queryLimit) {
    final _$actionInfo = _$_GardenRedFlowersTablePageStoreActionController.startAction(name: '_GardenRedFlowersTablePageStore.setRedFlowersQueryLimit');
    try {
      return super.setRedFlowersQueryLimit(queryLimit);
    } finally {
      _$_GardenRedFlowersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void redFlowersSetSort(GardenStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_GardenRedFlowersTablePageStoreActionController.startAction(name: '_GardenRedFlowersTablePageStore.redFlowersSetSort');
    try {
      return super.redFlowersSetSort(ownerStore, context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_GardenRedFlowersTablePageStoreActionController.endAction(_$actionInfo);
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
gardenRedFlowersStoreFuture: ${gardenRedFlowersStoreFuture},
getPlusRowSize: ${getPlusRowSize},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
