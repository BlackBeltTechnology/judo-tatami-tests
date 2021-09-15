// GENERATED CODE - DO NOT MODIFY BY HAND

part of test_actor.ui.pages.test.test_actor.tests.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$TestTestActorTestsTablePageStore on _TestTestActorTestsTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_TestTestActorTestsTablePageStore.getPlusRowSize')).value;
  Computed<bool> _$nextButtonEnableComputed;

  @override
  bool get nextButtonEnable =>
      (_$nextButtonEnableComputed ??= Computed<bool>(() => super.nextButtonEnable, name: '_TestTestActorTestsTablePageStore.nextButtonEnable')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_TestTestActorTestsTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable =>
      (_$previousButtonEnableComputed ??= Computed<bool>(() => super.previousButtonEnable, name: '_TestTestActorTestsTablePageStore.previousButtonEnable'))
          .value;

  final _$errorMessageAtom = Atom(name: '_TestTestActorTestsTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_TestTestActorTestsTablePageStore.targetStore');

  @override
  TestTestFormTOStore get targetStore {
    _$targetStoreAtom.reportRead();
    return super.targetStore;
  }

  @override
  set targetStore(TestTestFormTOStore value) {
    _$targetStoreAtom.reportWrite(value, super.targetStore, () {
      super.targetStore = value;
    });
  }

  final _$pageMaxColAtom = Atom(name: '_TestTestActorTestsTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_TestTestActorTestsTablePageStore.availableFilterList');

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

  final _$testsQueryLimitAtom = Atom(name: '_TestTestActorTestsTablePageStore.testsQueryLimit');

  @override
  int get testsQueryLimit {
    _$testsQueryLimitAtom.reportRead();
    return super.testsQueryLimit;
  }

  @override
  set testsQueryLimit(int value) {
    _$testsQueryLimitAtom.reportWrite(value, super.testsQueryLimit, () {
      super.testsQueryLimit = value;
    });
  }

  final _$testsStoreListAtom = Atom(name: '_TestTestActorTestsTablePageStore.testsStoreList');

  @override
  List<TestTestFormTOStore> get testsStoreList {
    _$testsStoreListAtom.reportRead();
    return super.testsStoreList;
  }

  @override
  set testsStoreList(List<TestTestFormTOStore> value) {
    _$testsStoreListAtom.reportWrite(value, super.testsStoreList, () {
      super.testsStoreList = value;
    });
  }

  final _$nextPageCounterAtom = Atom(name: '_TestTestActorTestsTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_TestTestActorTestsTablePageStore.nextPageIsEmpty');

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

  final _$testsSortColumnIndexAtom = Atom(name: '_TestTestActorTestsTablePageStore.testsSortColumnIndex');

  @override
  int get testsSortColumnIndex {
    _$testsSortColumnIndexAtom.reportRead();
    return super.testsSortColumnIndex;
  }

  @override
  set testsSortColumnIndex(int value) {
    _$testsSortColumnIndexAtom.reportWrite(value, super.testsSortColumnIndex, () {
      super.testsSortColumnIndex = value;
    });
  }

  final _$testsSortColumnNameAtom = Atom(name: '_TestTestActorTestsTablePageStore.testsSortColumnName');

  @override
  String get testsSortColumnName {
    _$testsSortColumnNameAtom.reportRead();
    return super.testsSortColumnName;
  }

  @override
  set testsSortColumnName(String value) {
    _$testsSortColumnNameAtom.reportWrite(value, super.testsSortColumnName, () {
      super.testsSortColumnName = value;
    });
  }

  final _$testsSortAscAtom = Atom(name: '_TestTestActorTestsTablePageStore.testsSortAsc');

  @override
  bool get testsSortAsc {
    _$testsSortAscAtom.reportRead();
    return super.testsSortAsc;
  }

  @override
  set testsSortAsc(bool value) {
    _$testsSortAscAtom.reportWrite(value, super.testsSortAsc, () {
      super.testsSortAsc = value;
    });
  }

  final _$testActorTestsStoreFutureAtom = Atom(name: '_TestTestActorTestsTablePageStore.testActorTestsStoreFuture');

  @override
  ObservableFuture<dynamic> get testActorTestsStoreFuture {
    _$testActorTestsStoreFutureAtom.reportRead();
    return super.testActorTestsStoreFuture;
  }

  @override
  set testActorTestsStoreFuture(ObservableFuture<dynamic> value) {
    _$testActorTestsStoreFutureAtom.reportWrite(value, super.testActorTestsStoreFuture, () {
      super.testActorTestsStoreFuture = value;
    });
  }

  final _$createTestsAsyncAction = AsyncAction('_TestTestActorTestsTablePageStore.createTests');

  @override
  Future<TestTestFormTOStore> createTests(TestTestFormTOStore targetStore) {
    return _$createTestsAsyncAction.run(() => super.createTests(targetStore));
  }

  final _$getTestsAsyncAction = AsyncAction('_TestTestActorTestsTablePageStore.getTests');

  @override
  Future<List<TestTestFormTOStore>> getTests({int queryLimit, bool isNext}) {
    return _$getTestsAsyncAction.run(() => super.getTests(queryLimit: queryLimit, isNext: isNext));
  }

  final _$deleteTestFormTOAsyncAction = AsyncAction('_TestTestActorTestsTablePageStore.deleteTestFormTO');

  @override
  Future<void> deleteTestFormTO(TestTestFormTOStore targetStore) {
    return _$deleteTestFormTOAsyncAction.run(() => super.deleteTestFormTO(targetStore));
  }

  final _$updateTestFormTOAsyncAction = AsyncAction('_TestTestActorTestsTablePageStore.updateTestFormTO');

  @override
  Future<TestTestFormTOStore> updateTestFormTO(TestTestFormTOStore targetStore) {
    return _$updateTestFormTOAsyncAction.run(() => super.updateTestFormTO(targetStore));
  }

  final _$_TestTestActorTestsTablePageStoreActionController = ActionController(name: '_TestTestActorTestsTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_TestTestActorTestsTablePageStoreActionController.startAction(name: '_TestTestActorTestsTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_TestTestActorTestsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_TestTestActorTestsTablePageStoreActionController.startAction(name: '_TestTestActorTestsTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_TestTestActorTestsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setTestsQueryLimit(double queryLimit) {
    final _$actionInfo = _$_TestTestActorTestsTablePageStoreActionController.startAction(name: '_TestTestActorTestsTablePageStore.setTestsQueryLimit');
    try {
      return super.setTestsQueryLimit(queryLimit);
    } finally {
      _$_TestTestActorTestsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void testsSetSort(BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_TestTestActorTestsTablePageStoreActionController.startAction(name: '_TestTestActorTestsTablePageStore.testsSetSort');
    try {
      return super.testsSetSort(context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_TestTestActorTestsTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
testsQueryLimit: ${testsQueryLimit},
testsStoreList: ${testsStoreList},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
testsSortColumnIndex: ${testsSortColumnIndex},
testsSortColumnName: ${testsSortColumnName},
testsSortAsc: ${testsSortAsc},
testActorTestsStoreFuture: ${testActorTestsStoreFuture},
getPlusRowSize: ${getPlusRowSize},
nextButtonEnable: ${nextButtonEnable},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable}
    ''';
  }
}
