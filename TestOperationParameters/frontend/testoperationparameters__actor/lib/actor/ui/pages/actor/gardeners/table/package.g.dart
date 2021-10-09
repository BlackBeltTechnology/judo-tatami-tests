// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.gardeners.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorGardenersTablePageStore on _ActorGardenersTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorGardenersTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorGardenersTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorGardenersTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorGardenersTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_ActorGardenersTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorGardenersTablePageStore.targetStore');

  @override
  GardenerInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(GardenerInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_ActorGardenersTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorGardenersTablePageStore.availableFilterList');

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

  final _$gardenersQueryLimitAtom = Atom(name: '_ActorGardenersTablePageStore.gardenersQueryLimit');

  @override
  int get gardenersQueryLimit {
    _$gardenersQueryLimitAtom.reportRead();
    return super.gardenersQueryLimit;
  }

  @override
  set gardenersQueryLimit(int value) {
    _$gardenersQueryLimitAtom.reportWrite(value, super.gardenersQueryLimit, () {
      super.gardenersQueryLimit = value;
    });
  }

  final _$gardenersStoreListAtom = Atom(name: '_ActorGardenersTablePageStore.gardenersStoreList');

  @override
  List<GardenerInfoStore> get gardenersStoreList {
    _$gardenersStoreListAtom.reportRead();
    return super.gardenersStoreList;
  }

  @override
  set gardenersStoreList(List<GardenerInfoStore> value) {
    _$gardenersStoreListAtom.reportWrite(value, super.gardenersStoreList, () {
      super.gardenersStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorGardenersTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorGardenersTablePageStore.nextPageIsEmpty');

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

  final _$gardenersSortColumnIndexAtom = Atom(name: '_ActorGardenersTablePageStore.gardenersSortColumnIndex');

  @override
  int get gardenersSortColumnIndex {
    _$gardenersSortColumnIndexAtom.reportRead();
    return super.gardenersSortColumnIndex;
  }

  @override
  set gardenersSortColumnIndex(int value) {
    _$gardenersSortColumnIndexAtom.reportWrite(value, super.gardenersSortColumnIndex, () {
      super.gardenersSortColumnIndex = value;
    });
  }

  final _$gardenersSortColumnNameAtom = Atom(name: '_ActorGardenersTablePageStore.gardenersSortColumnName');

  @override
  String get gardenersSortColumnName {
    _$gardenersSortColumnNameAtom.reportRead();
    return super.gardenersSortColumnName;
  }

  @override
  set gardenersSortColumnName(String value) {
    _$gardenersSortColumnNameAtom.reportWrite(value, super.gardenersSortColumnName, () {
      super.gardenersSortColumnName = value;
    });
  }

  final _$gardenersSortAscAtom = Atom(name: '_ActorGardenersTablePageStore.gardenersSortAsc');

  @override
  bool get gardenersSortAsc {
    _$gardenersSortAscAtom.reportRead();
    return super.gardenersSortAsc;
  }

  @override
  set gardenersSortAsc(bool value) {
    _$gardenersSortAscAtom.reportWrite(value, super.gardenersSortAsc, () {
      super.gardenersSortAsc = value;
    });
  }

  final _$actorGardenersStoreFutureAtom = Atom(name: '_ActorGardenersTablePageStore.actorGardenersStoreFuture');

  @override
  ObservableFuture<dynamic> get actorGardenersStoreFuture {
    _$actorGardenersStoreFutureAtom.reportRead();
    return super.actorGardenersStoreFuture;
  }

  @override
  set actorGardenersStoreFuture(ObservableFuture<dynamic> value) {
    _$actorGardenersStoreFutureAtom.reportWrite(value, super.actorGardenersStoreFuture, () {
      super.actorGardenersStoreFuture = value;
    });
  }

  final _$createGardenersAsyncAction = AsyncAction('_ActorGardenersTablePageStore.createGardeners');

  @override
  Future<GardenerInfoStore> createGardeners(GardenerInfoStore targetStore) {
    return _$createGardenersAsyncAction.run(() => super.createGardeners(targetStore));
  }

  final _$getGardenersAsyncAction = AsyncAction('_ActorGardenersTablePageStore.getGardeners');

  @override
  Future<List<GardenerInfoStore>> getGardeners({int queryLimit, bool isNext}) {
    return _$getGardenersAsyncAction.run(() => super.getGardeners(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteGardenerInfoAsyncAction = AsyncAction('_ActorGardenersTablePageStore.deleteGardenerInfo');

  @override
  Future<void> deleteGardenerInfo(GardenerInfoStore targetStore) {
    return _$deleteGardenerInfoAsyncAction.run(() => super.deleteGardenerInfo(targetStore));
  }

  final _$updateGardenerInfoAsyncAction = AsyncAction('_ActorGardenersTablePageStore.updateGardenerInfo');

  @override
  Future<void> updateGardenerInfo(GardenerInfoStore newTargetStore) {
    return _$updateGardenerInfoAsyncAction.run(() => super.updateGardenerInfo(newTargetStore));
  }

  final _$_ActorGardenersTablePageStoreActionController = ActionController(name: '_ActorGardenersTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorGardenersTablePageStoreActionController.startAction(name: '_ActorGardenersTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorGardenersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorGardenersTablePageStoreActionController.startAction(name: '_ActorGardenersTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorGardenersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setGardenersQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorGardenersTablePageStoreActionController.startAction(name: '_ActorGardenersTablePageStore.setGardenersQueryLimit');
    try {
      return super.setGardenersQueryLimit(queryLimit);
    } finally {
      _$_ActorGardenersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void gardenersSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorGardenersTablePageStoreActionController.startAction(name: '_ActorGardenersTablePageStore.gardenersSetSort');
    try {
      return super.gardenersSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorGardenersTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
gardenersQueryLimit: ${gardenersQueryLimit},
gardenersStoreList: ${gardenersStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
gardenersSortColumnIndex: ${gardenersSortColumnIndex},
gardenersSortColumnName: ${gardenersSortColumnName},
gardenersSortAsc: ${gardenersSortAsc},
actorGardenersStoreFuture: ${actorGardenersStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
