// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.gardens.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorGardensTablePageStore on _ActorGardensTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize => (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorGardensTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorGardensTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart =>
      (_$pageTableItemsRangeStartComputed ??= Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorGardensTablePageStore.pageTableItemsRangeStart'))
          .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorGardensTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_ActorGardensTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorGardensTablePageStore.targetStore');

  @override
  GardenInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(GardenInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_ActorGardensTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorGardensTablePageStore.availableFilterList');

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

  final _$gardensQueryLimitAtom = Atom(name: '_ActorGardensTablePageStore.gardensQueryLimit');

  @override
  int get gardensQueryLimit {
    _$gardensQueryLimitAtom.reportRead();
    return super.gardensQueryLimit;
  }

  @override
  set gardensQueryLimit(int value) {
    _$gardensQueryLimitAtom.reportWrite(value, super.gardensQueryLimit, () {
      super.gardensQueryLimit = value;
    });
  }

  final _$gardensStoreListAtom = Atom(name: '_ActorGardensTablePageStore.gardensStoreList');

  @override
  List<GardenInfoStore> get gardensStoreList {
    _$gardensStoreListAtom.reportRead();
    return super.gardensStoreList;
  }

  @override
  set gardensStoreList(List<GardenInfoStore> value) {
    _$gardensStoreListAtom.reportWrite(value, super.gardensStoreList, () {
      super.gardensStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorGardensTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorGardensTablePageStore.nextPageIsEmpty');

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

  final _$gardensSortColumnIndexAtom = Atom(name: '_ActorGardensTablePageStore.gardensSortColumnIndex');

  @override
  int get gardensSortColumnIndex {
    _$gardensSortColumnIndexAtom.reportRead();
    return super.gardensSortColumnIndex;
  }

  @override
  set gardensSortColumnIndex(int value) {
    _$gardensSortColumnIndexAtom.reportWrite(value, super.gardensSortColumnIndex, () {
      super.gardensSortColumnIndex = value;
    });
  }

  final _$gardensSortColumnNameAtom = Atom(name: '_ActorGardensTablePageStore.gardensSortColumnName');

  @override
  String get gardensSortColumnName {
    _$gardensSortColumnNameAtom.reportRead();
    return super.gardensSortColumnName;
  }

  @override
  set gardensSortColumnName(String value) {
    _$gardensSortColumnNameAtom.reportWrite(value, super.gardensSortColumnName, () {
      super.gardensSortColumnName = value;
    });
  }

  final _$gardensSortAscAtom = Atom(name: '_ActorGardensTablePageStore.gardensSortAsc');

  @override
  bool get gardensSortAsc {
    _$gardensSortAscAtom.reportRead();
    return super.gardensSortAsc;
  }

  @override
  set gardensSortAsc(bool value) {
    _$gardensSortAscAtom.reportWrite(value, super.gardensSortAsc, () {
      super.gardensSortAsc = value;
    });
  }

  final _$actorGardensStoreFutureAtom = Atom(name: '_ActorGardensTablePageStore.actorGardensStoreFuture');

  @override
  ObservableFuture<dynamic> get actorGardensStoreFuture {
    _$actorGardensStoreFutureAtom.reportRead();
    return super.actorGardensStoreFuture;
  }

  @override
  set actorGardensStoreFuture(ObservableFuture<dynamic> value) {
    _$actorGardensStoreFutureAtom.reportWrite(value, super.actorGardensStoreFuture, () {
      super.actorGardensStoreFuture = value;
    });
  }

  final _$createGardensAsyncAction = AsyncAction('_ActorGardensTablePageStore.createGardens');

  @override
  Future<GardenInfoStore> createGardens(GardenInfoStore targetStore) {
    return _$createGardensAsyncAction.run(() => super.createGardens(targetStore));
  }

  final _$getGardensAsyncAction = AsyncAction('_ActorGardensTablePageStore.getGardens');

  @override
  Future<List<GardenInfoStore>> getGardens({int queryLimit, bool isNext}) {
    return _$getGardensAsyncAction.run(() => super.getGardens(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteGardenInfoAsyncAction = AsyncAction('_ActorGardensTablePageStore.deleteGardenInfo');

  @override
  Future<void> deleteGardenInfo(GardenInfoStore targetStore) {
    return _$deleteGardenInfoAsyncAction.run(() => super.deleteGardenInfo(targetStore));
  }

  final _$updateGardenInfoAsyncAction = AsyncAction('_ActorGardensTablePageStore.updateGardenInfo');

  @override
  Future<void> updateGardenInfo(GardenInfoStore newTargetStore) {
    return _$updateGardenInfoAsyncAction.run(() => super.updateGardenInfo(newTargetStore));
  }

  final _$_ActorGardensTablePageStoreActionController = ActionController(name: '_ActorGardensTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorGardensTablePageStoreActionController.startAction(name: '_ActorGardensTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorGardensTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorGardensTablePageStoreActionController.startAction(name: '_ActorGardensTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorGardensTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setGardensQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorGardensTablePageStoreActionController.startAction(name: '_ActorGardensTablePageStore.setGardensQueryLimit');
    try {
      return super.setGardensQueryLimit(queryLimit);
    } finally {
      _$_ActorGardensTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void gardensSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorGardensTablePageStoreActionController.startAction(name: '_ActorGardensTablePageStore.gardensSetSort');
    try {
      return super.gardensSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorGardensTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
gardensQueryLimit: ${gardensQueryLimit},
gardensStoreList: ${gardensStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
gardensSortColumnIndex: ${gardensSortColumnIndex},
gardensSortColumnName: ${gardensSortColumnName},
gardensSortAsc: ${gardensSortAsc},
actorGardensStoreFuture: ${actorGardensStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
