// GENERATED CODE - DO NOT MODIFY BY HAND

part of actor.ui.pages.actor.doors.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$ActorDoorsTablePageStore on _ActorDoorsTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize => (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_ActorDoorsTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_ActorDoorsTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart =>
      (_$pageTableItemsRangeStartComputed ??= Computed<int>(() => super.pageTableItemsRangeStart, name: '_ActorDoorsTablePageStore.pageTableItemsRangeStart'))
          .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_ActorDoorsTablePageStore.previousButtonEnable')).value;

  final _$errorMessageAtom = Atom(name: '_ActorDoorsTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_ActorDoorsTablePageStore.targetStore');

  @override
  DoorInfoStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(DoorInfoStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_ActorDoorsTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_ActorDoorsTablePageStore.availableFilterList');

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

  final _$doorsQueryLimitAtom = Atom(name: '_ActorDoorsTablePageStore.doorsQueryLimit');

  @override
  int get doorsQueryLimit {
    _$doorsQueryLimitAtom.reportRead();
    return super.doorsQueryLimit;
  }

  @override
  set doorsQueryLimit(int value) {
    _$doorsQueryLimitAtom.reportWrite(value, super.doorsQueryLimit, () {
      super.doorsQueryLimit = value;
    });
  }

  final _$doorsStoreListAtom = Atom(name: '_ActorDoorsTablePageStore.doorsStoreList');

  @override
  List<DoorInfoStore> get doorsStoreList {
    _$doorsStoreListAtom.reportRead();
    return super.doorsStoreList;
  }

  @override
  set doorsStoreList(List<DoorInfoStore> value) {
    _$doorsStoreListAtom.reportWrite(value, super.doorsStoreList, () {
      super.doorsStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_ActorDoorsTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_ActorDoorsTablePageStore.nextPageIsEmpty');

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

  final _$doorsSortColumnIndexAtom = Atom(name: '_ActorDoorsTablePageStore.doorsSortColumnIndex');

  @override
  int get doorsSortColumnIndex {
    _$doorsSortColumnIndexAtom.reportRead();
    return super.doorsSortColumnIndex;
  }

  @override
  set doorsSortColumnIndex(int value) {
    _$doorsSortColumnIndexAtom.reportWrite(value, super.doorsSortColumnIndex, () {
      super.doorsSortColumnIndex = value;
    });
  }

  final _$doorsSortColumnNameAtom = Atom(name: '_ActorDoorsTablePageStore.doorsSortColumnName');

  @override
  String get doorsSortColumnName {
    _$doorsSortColumnNameAtom.reportRead();
    return super.doorsSortColumnName;
  }

  @override
  set doorsSortColumnName(String value) {
    _$doorsSortColumnNameAtom.reportWrite(value, super.doorsSortColumnName, () {
      super.doorsSortColumnName = value;
    });
  }

  final _$doorsSortAscAtom = Atom(name: '_ActorDoorsTablePageStore.doorsSortAsc');

  @override
  bool get doorsSortAsc {
    _$doorsSortAscAtom.reportRead();
    return super.doorsSortAsc;
  }

  @override
  set doorsSortAsc(bool value) {
    _$doorsSortAscAtom.reportWrite(value, super.doorsSortAsc, () {
      super.doorsSortAsc = value;
    });
  }

  final _$actorDoorsStoreFutureAtom = Atom(name: '_ActorDoorsTablePageStore.actorDoorsStoreFuture');

  @override
  ObservableFuture<dynamic> get actorDoorsStoreFuture {
    _$actorDoorsStoreFutureAtom.reportRead();
    return super.actorDoorsStoreFuture;
  }

  @override
  set actorDoorsStoreFuture(ObservableFuture<dynamic> value) {
    _$actorDoorsStoreFutureAtom.reportWrite(value, super.actorDoorsStoreFuture, () {
      super.actorDoorsStoreFuture = value;
    });
  }

  final _$createDoorsAsyncAction = AsyncAction('_ActorDoorsTablePageStore.createDoors');

  @override
  Future<DoorInfoStore> createDoors(DoorInfoStore targetStore) {
    return _$createDoorsAsyncAction.run(() => super.createDoors(targetStore));
  }

  final _$getDoorsAsyncAction = AsyncAction('_ActorDoorsTablePageStore.getDoors');

  @override
  Future<List<DoorInfoStore>> getDoors({int queryLimit, bool isNext}) {
    return _$getDoorsAsyncAction.run(() => super.getDoors(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteDoorInfoAsyncAction = AsyncAction('_ActorDoorsTablePageStore.deleteDoorInfo');

  @override
  Future<void> deleteDoorInfo(DoorInfoStore targetStore) {
    return _$deleteDoorInfoAsyncAction.run(() => super.deleteDoorInfo(targetStore));
  }

  final _$updateDoorInfoAsyncAction = AsyncAction('_ActorDoorsTablePageStore.updateDoorInfo');

  @override
  Future<void> updateDoorInfo(DoorInfoStore newTargetStore) {
    return _$updateDoorInfoAsyncAction.run(() => super.updateDoorInfo(newTargetStore));
  }

  final _$_ActorDoorsTablePageStoreActionController = ActionController(name: '_ActorDoorsTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_ActorDoorsTablePageStoreActionController.startAction(name: '_ActorDoorsTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_ActorDoorsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_ActorDoorsTablePageStoreActionController.startAction(name: '_ActorDoorsTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_ActorDoorsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setDoorsQueryLimit(double queryLimit) {
    final _$actionInfo = _$_ActorDoorsTablePageStoreActionController.startAction(name: '_ActorDoorsTablePageStore.setDoorsQueryLimit');
    try {
      return super.setDoorsQueryLimit(queryLimit);
    } finally {
      _$_ActorDoorsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void doorsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_ActorDoorsTablePageStoreActionController.startAction(name: '_ActorDoorsTablePageStore.doorsSetSort');
    try {
      return super.doorsSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_ActorDoorsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
doorsQueryLimit: ${doorsQueryLimit},
doorsStoreList: ${doorsStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
doorsSortColumnIndex: ${doorsSortColumnIndex},
doorsSortColumnName: ${doorsSortColumnName},
doorsSortAsc: ${doorsSortAsc},
actorDoorsStoreFuture: ${actorDoorsStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
