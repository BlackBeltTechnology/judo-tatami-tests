// GENERATED CODE - DO NOT MODIFY BY HAND

part of test_actor.ui.pages.test.test_actor.other_assoc_tos.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$TestTestActorOtherAssocTOsTablePageStore on _TestTestActorOtherAssocTOsTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_TestTestActorOtherAssocTOsTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_TestTestActorOtherAssocTOsTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_TestTestActorOtherAssocTOsTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable => (_$previousButtonEnableComputed ??=
          Computed<bool>(() => super.previousButtonEnable, name: '_TestTestActorOtherAssocTOsTablePageStore.previousButtonEnable'))
      .value;

  final _$errorMessageAtom = Atom(name: '_TestTestActorOtherAssocTOsTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_TestTestActorOtherAssocTOsTablePageStore.targetStore');

  @override
  TestOtherAssocTOStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(TestOtherAssocTOStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_TestTestActorOtherAssocTOsTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_TestTestActorOtherAssocTOsTablePageStore.availableFilterList');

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

  final _$otherAssocTOsQueryLimitAtom = Atom(name: '_TestTestActorOtherAssocTOsTablePageStore.otherAssocTOsQueryLimit');

  @override
  int get otherAssocTOsQueryLimit {
    _$otherAssocTOsQueryLimitAtom.reportRead();
    return super.otherAssocTOsQueryLimit;
  }

  @override
  set otherAssocTOsQueryLimit(int value) {
    _$otherAssocTOsQueryLimitAtom.reportWrite(value, super.otherAssocTOsQueryLimit, () {
      super.otherAssocTOsQueryLimit = value;
    });
  }

  final _$otherAssocTOsStoreListAtom = Atom(name: '_TestTestActorOtherAssocTOsTablePageStore.otherAssocTOsStoreList');

  @override
  List<TestOtherAssocTOStore> get otherAssocTOsStoreList {
    _$otherAssocTOsStoreListAtom.reportRead();
    return super.otherAssocTOsStoreList;
  }

  @override
  set otherAssocTOsStoreList(List<TestOtherAssocTOStore> value) {
    _$otherAssocTOsStoreListAtom.reportWrite(value, super.otherAssocTOsStoreList, () {
      super.otherAssocTOsStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_TestTestActorOtherAssocTOsTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_TestTestActorOtherAssocTOsTablePageStore.nextPageIsEmpty');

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

  final _$otherAssocTOsSortColumnIndexAtom = Atom(name: '_TestTestActorOtherAssocTOsTablePageStore.otherAssocTOsSortColumnIndex');

  @override
  int get otherAssocTOsSortColumnIndex {
    _$otherAssocTOsSortColumnIndexAtom.reportRead();
    return super.otherAssocTOsSortColumnIndex;
  }

  @override
  set otherAssocTOsSortColumnIndex(int value) {
    _$otherAssocTOsSortColumnIndexAtom.reportWrite(value, super.otherAssocTOsSortColumnIndex, () {
      super.otherAssocTOsSortColumnIndex = value;
    });
  }

  final _$otherAssocTOsSortColumnNameAtom = Atom(name: '_TestTestActorOtherAssocTOsTablePageStore.otherAssocTOsSortColumnName');

  @override
  String get otherAssocTOsSortColumnName {
    _$otherAssocTOsSortColumnNameAtom.reportRead();
    return super.otherAssocTOsSortColumnName;
  }

  @override
  set otherAssocTOsSortColumnName(String value) {
    _$otherAssocTOsSortColumnNameAtom.reportWrite(value, super.otherAssocTOsSortColumnName, () {
      super.otherAssocTOsSortColumnName = value;
    });
  }

  final _$otherAssocTOsSortAscAtom = Atom(name: '_TestTestActorOtherAssocTOsTablePageStore.otherAssocTOsSortAsc');

  @override
  bool get otherAssocTOsSortAsc {
    _$otherAssocTOsSortAscAtom.reportRead();
    return super.otherAssocTOsSortAsc;
  }

  @override
  set otherAssocTOsSortAsc(bool value) {
    _$otherAssocTOsSortAscAtom.reportWrite(value, super.otherAssocTOsSortAsc, () {
      super.otherAssocTOsSortAsc = value;
    });
  }

  final _$testActorOtherAssocTOsStoreFutureAtom = Atom(name: '_TestTestActorOtherAssocTOsTablePageStore.testActorOtherAssocTOsStoreFuture');

  @override
  ObservableFuture<dynamic> get testActorOtherAssocTOsStoreFuture {
    _$testActorOtherAssocTOsStoreFutureAtom.reportRead();
    return super.testActorOtherAssocTOsStoreFuture;
  }

  @override
  set testActorOtherAssocTOsStoreFuture(ObservableFuture<dynamic> value) {
    _$testActorOtherAssocTOsStoreFutureAtom.reportWrite(value, super.testActorOtherAssocTOsStoreFuture, () {
      super.testActorOtherAssocTOsStoreFuture = value;
    });
  }

  final _$createOtherAssocTOsAsyncAction = AsyncAction('_TestTestActorOtherAssocTOsTablePageStore.createOtherAssocTOs');

  @override
  Future<TestOtherAssocTOStore> createOtherAssocTOs(TestOtherAssocTOStore targetStore) {
    return _$createOtherAssocTOsAsyncAction.run(() => super.createOtherAssocTOs(targetStore));
  }

  final _$getOtherAssocTOsAsyncAction = AsyncAction('_TestTestActorOtherAssocTOsTablePageStore.getOtherAssocTOs');

  @override
  Future<List<TestOtherAssocTOStore>> getOtherAssocTOs({int queryLimit, bool isNext}) {
    return _$getOtherAssocTOsAsyncAction.run(() => super.getOtherAssocTOs(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteOtherAssocTOAsyncAction = AsyncAction('_TestTestActorOtherAssocTOsTablePageStore.deleteOtherAssocTO');

  @override
  Future<void> deleteOtherAssocTO(TestOtherAssocTOStore targetStore) {
    return _$deleteOtherAssocTOAsyncAction.run(() => super.deleteOtherAssocTO(targetStore));
  }

  final _$updateOtherAssocTOAsyncAction = AsyncAction('_TestTestActorOtherAssocTOsTablePageStore.updateOtherAssocTO');

  @override
  Future<void> updateOtherAssocTO(TestOtherAssocTOStore newTargetStore) {
    return _$updateOtherAssocTOAsyncAction.run(() => super.updateOtherAssocTO(newTargetStore));
  }

  final _$_TestTestActorOtherAssocTOsTablePageStoreActionController = ActionController(name: '_TestTestActorOtherAssocTOsTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo =
        _$_TestTestActorOtherAssocTOsTablePageStoreActionController.startAction(name: '_TestTestActorOtherAssocTOsTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_TestTestActorOtherAssocTOsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo =
        _$_TestTestActorOtherAssocTOsTablePageStoreActionController.startAction(name: '_TestTestActorOtherAssocTOsTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_TestTestActorOtherAssocTOsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setOtherAssocTOsQueryLimit(double queryLimit) {
    final _$actionInfo =
        _$_TestTestActorOtherAssocTOsTablePageStoreActionController.startAction(name: '_TestTestActorOtherAssocTOsTablePageStore.setOtherAssocTOsQueryLimit');
    try {
      return super.setOtherAssocTOsQueryLimit(queryLimit);
    } finally {
      _$_TestTestActorOtherAssocTOsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void otherAssocTOsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo =
        _$_TestTestActorOtherAssocTOsTablePageStoreActionController.startAction(name: '_TestTestActorOtherAssocTOsTablePageStore.otherAssocTOsSetSort');
    try {
      return super.otherAssocTOsSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_TestTestActorOtherAssocTOsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
otherAssocTOsQueryLimit: ${otherAssocTOsQueryLimit},
otherAssocTOsStoreList: ${otherAssocTOsStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
otherAssocTOsSortColumnIndex: ${otherAssocTOsSortColumnIndex},
otherAssocTOsSortColumnName: ${otherAssocTOsSortColumnName},
otherAssocTOsSortAsc: ${otherAssocTOsSortAsc},
testActorOtherAssocTOsStoreFuture: ${testActorOtherAssocTOsStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
