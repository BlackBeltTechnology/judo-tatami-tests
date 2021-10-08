// GENERATED CODE - DO NOT MODIFY BY HAND

part of test_actor.ui.pages.test.test_actor.other_tos.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$TestTestActorOtherTOsTablePageStore on _TestTestActorOtherTOsTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_TestTestActorOtherTOsTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_TestTestActorOtherTOsTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_TestTestActorOtherTOsTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_TestTestActorOtherTOsTablePageStore.previousButtonEnable'))
          .value;

  final _$errorMessageAtom = Atom(name: '_TestTestActorOtherTOsTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_TestTestActorOtherTOsTablePageStore.targetStore');

  @override
  TestOtherTOStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(TestOtherTOStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_TestTestActorOtherTOsTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_TestTestActorOtherTOsTablePageStore.availableFilterList');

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

  final _$otherTOsQueryLimitAtom = Atom(name: '_TestTestActorOtherTOsTablePageStore.otherTOsQueryLimit');

  @override
  int get otherTOsQueryLimit {
    _$otherTOsQueryLimitAtom.reportRead();
    return super.otherTOsQueryLimit;
  }

  @override
  set otherTOsQueryLimit(int value) {
    _$otherTOsQueryLimitAtom.reportWrite(value, super.otherTOsQueryLimit, () {
      super.otherTOsQueryLimit = value;
    });
  }

  final _$otherTOsStoreListAtom = Atom(name: '_TestTestActorOtherTOsTablePageStore.otherTOsStoreList');

  @override
  List<TestOtherTOStore> get otherTOsStoreList {
    _$otherTOsStoreListAtom.reportRead();
    return super.otherTOsStoreList;
  }

  @override
  set otherTOsStoreList(List<TestOtherTOStore> value) {
    _$otherTOsStoreListAtom.reportWrite(value, super.otherTOsStoreList, () {
      super.otherTOsStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_TestTestActorOtherTOsTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_TestTestActorOtherTOsTablePageStore.nextPageIsEmpty');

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

  final _$otherTOsSortColumnIndexAtom = Atom(name: '_TestTestActorOtherTOsTablePageStore.otherTOsSortColumnIndex');

  @override
  int get otherTOsSortColumnIndex {
    _$otherTOsSortColumnIndexAtom.reportRead();
    return super.otherTOsSortColumnIndex;
  }

  @override
  set otherTOsSortColumnIndex(int value) {
    _$otherTOsSortColumnIndexAtom.reportWrite(value, super.otherTOsSortColumnIndex, () {
      super.otherTOsSortColumnIndex = value;
    });
  }

  final _$otherTOsSortColumnNameAtom = Atom(name: '_TestTestActorOtherTOsTablePageStore.otherTOsSortColumnName');

  @override
  String get otherTOsSortColumnName {
    _$otherTOsSortColumnNameAtom.reportRead();
    return super.otherTOsSortColumnName;
  }

  @override
  set otherTOsSortColumnName(String value) {
    _$otherTOsSortColumnNameAtom.reportWrite(value, super.otherTOsSortColumnName, () {
      super.otherTOsSortColumnName = value;
    });
  }

  final _$otherTOsSortAscAtom = Atom(name: '_TestTestActorOtherTOsTablePageStore.otherTOsSortAsc');

  @override
  bool get otherTOsSortAsc {
    _$otherTOsSortAscAtom.reportRead();
    return super.otherTOsSortAsc;
  }

  @override
  set otherTOsSortAsc(bool value) {
    _$otherTOsSortAscAtom.reportWrite(value, super.otherTOsSortAsc, () {
      super.otherTOsSortAsc = value;
    });
  }

  final _$testActorOtherTOsStoreFutureAtom = Atom(name: '_TestTestActorOtherTOsTablePageStore.testActorOtherTOsStoreFuture');

  @override
  ObservableFuture<dynamic> get testActorOtherTOsStoreFuture {
    _$testActorOtherTOsStoreFutureAtom.reportRead();
    return super.testActorOtherTOsStoreFuture;
  }

  @override
  set testActorOtherTOsStoreFuture(ObservableFuture<dynamic> value) {
    _$testActorOtherTOsStoreFutureAtom.reportWrite(value, super.testActorOtherTOsStoreFuture, () {
      super.testActorOtherTOsStoreFuture = value;
    });
  }

  final _$createOtherTOsAsyncAction = AsyncAction('_TestTestActorOtherTOsTablePageStore.createOtherTOs');

  @override
  Future<TestOtherTOStore> createOtherTOs(TestOtherTOStore targetStore) {
    return _$createOtherTOsAsyncAction.run(() => super.createOtherTOs(targetStore));
  }

  final _$getOtherTOsAsyncAction = AsyncAction('_TestTestActorOtherTOsTablePageStore.getOtherTOs');

  @override
  Future<List<TestOtherTOStore>> getOtherTOs({int queryLimit, bool isNext}) {
    return _$getOtherTOsAsyncAction.run(() => super.getOtherTOs(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteOtherTOAsyncAction = AsyncAction('_TestTestActorOtherTOsTablePageStore.deleteOtherTO');

  @override
  Future<void> deleteOtherTO(TestOtherTOStore targetStore) {
    return _$deleteOtherTOAsyncAction.run(() => super.deleteOtherTO(targetStore));
  }

  final _$updateOtherTOAsyncAction = AsyncAction('_TestTestActorOtherTOsTablePageStore.updateOtherTO');

  @override
  Future<void> updateOtherTO(TestOtherTOStore newTargetStore) {
    return _$updateOtherTOAsyncAction.run(() => super.updateOtherTO(newTargetStore));
  }

  final _$_TestTestActorOtherTOsTablePageStoreActionController = ActionController(name: '_TestTestActorOtherTOsTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_TestTestActorOtherTOsTablePageStoreActionController.startAction(name: '_TestTestActorOtherTOsTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_TestTestActorOtherTOsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_TestTestActorOtherTOsTablePageStoreActionController.startAction(name: '_TestTestActorOtherTOsTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_TestTestActorOtherTOsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setOtherTOsQueryLimit(double queryLimit) {
    final _$actionInfo = _$_TestTestActorOtherTOsTablePageStoreActionController.startAction(name: '_TestTestActorOtherTOsTablePageStore.setOtherTOsQueryLimit');
    try {
      return super.setOtherTOsQueryLimit(queryLimit);
    } finally {
      _$_TestTestActorOtherTOsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void otherTOsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_TestTestActorOtherTOsTablePageStoreActionController.startAction(name: '_TestTestActorOtherTOsTablePageStore.otherTOsSetSort');
    try {
      return super.otherTOsSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_TestTestActorOtherTOsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
otherTOsQueryLimit: ${otherTOsQueryLimit},
otherTOsStoreList: ${otherTOsStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
otherTOsSortColumnIndex: ${otherTOsSortColumnIndex},
otherTOsSortColumnName: ${otherTOsSortColumnName},
otherTOsSortAsc: ${otherTOsSortAsc},
testActorOtherTOsStoreFuture: ${testActorOtherTOsStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
