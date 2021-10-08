// GENERATED CODE - DO NOT MODIFY BY HAND

part of test_actor.ui.pages.test.test_actor.tests.update;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$TestTestActorTestsUpdatePageStore on _TestTestActorTestsUpdatePageStore, Store {
  Computed<int> _$multipleOthersTableItemsRangeStartComputed;

  @override
  int get multipleOthersTableItemsRangeStart => (_$multipleOthersTableItemsRangeStartComputed ??=
          Computed<int>(() => super.multipleOthersTableItemsRangeStart, name: '_TestTestActorTestsUpdatePageStore.multipleOthersTableItemsRangeStart'))
      .value;
  Computed<int> _$multipleOthersTableItemsRangeEndComputed;

  @override
  int get multipleOthersTableItemsRangeEnd => (_$multipleOthersTableItemsRangeEndComputed ??=
          Computed<int>(() => super.multipleOthersTableItemsRangeEnd, name: '_TestTestActorTestsUpdatePageStore.multipleOthersTableItemsRangeEnd'))
      .value;
  Computed<bool> _$multipleOthersTablePreviousEnableComputed;

  @override
  bool get multipleOthersTablePreviousEnable => (_$multipleOthersTablePreviousEnableComputed ??=
          Computed<bool>(() => super.multipleOthersTablePreviousEnable, name: '_TestTestActorTestsUpdatePageStore.multipleOthersTablePreviousEnable'))
      .value;
  Computed<bool> _$multipleOthersTableNextEnableComputed;

  @override
  bool get multipleOthersTableNextEnable => (_$multipleOthersTableNextEnableComputed ??=
          Computed<bool>(() => super.multipleOthersTableNextEnable, name: '_TestTestActorTestsUpdatePageStore.multipleOthersTableNextEnable'))
      .value;
  Computed<List<TestOtherTOStore>> _$multipleOthersTablePagingListComputed;

  @override
  List<TestOtherTOStore> get multipleOthersTablePagingList => (_$multipleOthersTablePagingListComputed ??=
          Computed<List<TestOtherTOStore>>(() => super.multipleOthersTablePagingList, name: '_TestTestActorTestsUpdatePageStore.multipleOthersTablePagingList'))
      .value;

  final _$errorMessageAtom = Atom(name: '_TestTestActorTestsUpdatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_TestTestActorTestsUpdatePageStore.targetStore');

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

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_TestTestActorTestsUpdatePageStore.validationAttributeErrorMessageMap');

  @override
  ObservableMap<String, ErrorMessage> get validationAttributeErrorMessageMap {
    _$validationAttributeErrorMessageMapAtom.reportRead();
    return super.validationAttributeErrorMessageMap;
  }

  @override
  set validationAttributeErrorMessageMap(ObservableMap<String, ErrorMessage> value) {
    _$validationAttributeErrorMessageMapAtom.reportWrite(value, super.validationAttributeErrorMessageMap, () {
      super.validationAttributeErrorMessageMap = value;
    });
  }

  final _$multipleOthersQueryLimitAtom = Atom(name: '_TestTestActorTestsUpdatePageStore.multipleOthersQueryLimit');

  @override
  int get multipleOthersQueryLimit {
    _$multipleOthersQueryLimitAtom.reportRead();
    return super.multipleOthersQueryLimit;
  }

  @override
  set multipleOthersQueryLimit(int value) {
    _$multipleOthersQueryLimitAtom.reportWrite(value, super.multipleOthersQueryLimit, () {
      super.multipleOthersQueryLimit = value;
    });
  }

  final _$multipleOthersTablePageNumberAtom = Atom(name: '_TestTestActorTestsUpdatePageStore.multipleOthersTablePageNumber');

  @override
  int get multipleOthersTablePageNumber {
    _$multipleOthersTablePageNumberAtom.reportRead();
    return super.multipleOthersTablePageNumber;
  }

  @override
  set multipleOthersTablePageNumber(int value) {
    _$multipleOthersTablePageNumberAtom.reportWrite(value, super.multipleOthersTablePageNumber, () {
      super.multipleOthersTablePageNumber = value;
    });
  }

  final _$oneOtherQueryLimitAtom = Atom(name: '_TestTestActorTestsUpdatePageStore.oneOtherQueryLimit');

  @override
  int get oneOtherQueryLimit {
    _$oneOtherQueryLimitAtom.reportRead();
    return super.oneOtherQueryLimit;
  }

  @override
  set oneOtherQueryLimit(int value) {
    _$oneOtherQueryLimitAtom.reportWrite(value, super.oneOtherQueryLimit, () {
      super.oneOtherQueryLimit = value;
    });
  }

  final _$multipleOthersSortColumnIndexAtom = Atom(name: '_TestTestActorTestsUpdatePageStore.multipleOthersSortColumnIndex');

  @override
  int get multipleOthersSortColumnIndex {
    _$multipleOthersSortColumnIndexAtom.reportRead();
    return super.multipleOthersSortColumnIndex;
  }

  @override
  set multipleOthersSortColumnIndex(int value) {
    _$multipleOthersSortColumnIndexAtom.reportWrite(value, super.multipleOthersSortColumnIndex, () {
      super.multipleOthersSortColumnIndex = value;
    });
  }

  final _$multipleOthersSortColumnNameAtom = Atom(name: '_TestTestActorTestsUpdatePageStore.multipleOthersSortColumnName');

  @override
  String get multipleOthersSortColumnName {
    _$multipleOthersSortColumnNameAtom.reportRead();
    return super.multipleOthersSortColumnName;
  }

  @override
  set multipleOthersSortColumnName(String value) {
    _$multipleOthersSortColumnNameAtom.reportWrite(value, super.multipleOthersSortColumnName, () {
      super.multipleOthersSortColumnName = value;
    });
  }

  final _$multipleOthersSortAscAtom = Atom(name: '_TestTestActorTestsUpdatePageStore.multipleOthersSortAsc');

  @override
  bool get multipleOthersSortAsc {
    _$multipleOthersSortAscAtom.reportRead();
    return super.multipleOthersSortAsc;
  }

  @override
  set multipleOthersSortAsc(bool value) {
    _$multipleOthersSortAscAtom.reportWrite(value, super.multipleOthersSortAsc, () {
      super.multipleOthersSortAsc = value;
    });
  }

  final _$multipleOthersSortCompareAtom = Atom(name: '_TestTestActorTestsUpdatePageStore.multipleOthersSortCompare');

  @override
  Comparator<dynamic> get multipleOthersSortCompare {
    _$multipleOthersSortCompareAtom.reportRead();
    return super.multipleOthersSortCompare;
  }

  @override
  set multipleOthersSortCompare(Comparator<dynamic> value) {
    _$multipleOthersSortCompareAtom.reportWrite(value, super.multipleOthersSortCompare, () {
      super.multipleOthersSortCompare = value;
    });
  }

  final _$testFormTOMultipleOthersStoreFutureAtom = Atom(name: '_TestTestActorTestsUpdatePageStore.testFormTOMultipleOthersStoreFuture');

  @override
  ObservableFuture<dynamic> get testFormTOMultipleOthersStoreFuture {
    _$testFormTOMultipleOthersStoreFutureAtom.reportRead();
    return super.testFormTOMultipleOthersStoreFuture;
  }

  @override
  set testFormTOMultipleOthersStoreFuture(ObservableFuture<dynamic> value) {
    _$testFormTOMultipleOthersStoreFutureAtom.reportWrite(value, super.testFormTOMultipleOthersStoreFuture, () {
      super.testFormTOMultipleOthersStoreFuture = value;
    });
  }

  final _$testFormTOOneOtherStoreFutureAtom = Atom(name: '_TestTestActorTestsUpdatePageStore.testFormTOOneOtherStoreFuture');

  @override
  ObservableFuture<dynamic> get testFormTOOneOtherStoreFuture {
    _$testFormTOOneOtherStoreFutureAtom.reportRead();
    return super.testFormTOOneOtherStoreFuture;
  }

  @override
  set testFormTOOneOtherStoreFuture(ObservableFuture<dynamic> value) {
    _$testFormTOOneOtherStoreFutureAtom.reportWrite(value, super.testFormTOOneOtherStoreFuture, () {
      super.testFormTOOneOtherStoreFuture = value;
    });
  }

  final _$refreshTestFormTOAsyncAction = AsyncAction('_TestTestActorTestsUpdatePageStore.refreshTestFormTO');

  @override
  Future<void> refreshTestFormTO(TestTestFormTOStore targetStore) {
    return _$refreshTestFormTOAsyncAction.run(() => super.refreshTestFormTO(targetStore));
  }

  final _$validateAsyncAction = AsyncAction('_TestTestActorTestsUpdatePageStore.validate');

  @override
  Future<TestTestFormTOStore> validate(TestTestFormTOStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$_TestTestActorTestsUpdatePageStoreActionController = ActionController(name: '_TestTestActorTestsUpdatePageStore');

  @override
  void initSortAggregatedLists() {
    final _$actionInfo = _$_TestTestActorTestsUpdatePageStoreActionController.startAction(name: '_TestTestActorTestsUpdatePageStore.initSortAggregatedLists');
    try {
      return super.initSortAggregatedLists();
    } finally {
      _$_TestTestActorTestsUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void multipleOthersTableNextPage() {
    final _$actionInfo =
        _$_TestTestActorTestsUpdatePageStoreActionController.startAction(name: '_TestTestActorTestsUpdatePageStore.multipleOthersTableNextPage');
    try {
      return super.multipleOthersTableNextPage();
    } finally {
      _$_TestTestActorTestsUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void multipleOthersTablePreviousPage() {
    final _$actionInfo =
        _$_TestTestActorTestsUpdatePageStoreActionController.startAction(name: '_TestTestActorTestsUpdatePageStore.multipleOthersTablePreviousPage');
    try {
      return super.multipleOthersTablePreviousPage();
    } finally {
      _$_TestTestActorTestsUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void multipleOthersSetSort(
      BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, TestTestFormTOStore store) {
    final _$actionInfo = _$_TestTestActorTestsUpdatePageStoreActionController.startAction(name: '_TestTestActorTestsUpdatePageStore.multipleOthersSetSort');
    try {
      return super.multipleOthersSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_TestTestActorTestsUpdatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
validationAttributeErrorMessageMap: ${validationAttributeErrorMessageMap},
multipleOthersQueryLimit: ${multipleOthersQueryLimit},
multipleOthersTablePageNumber: ${multipleOthersTablePageNumber},
oneOtherQueryLimit: ${oneOtherQueryLimit},
multipleOthersSortColumnIndex: ${multipleOthersSortColumnIndex},
multipleOthersSortColumnName: ${multipleOthersSortColumnName},
multipleOthersSortAsc: ${multipleOthersSortAsc},
multipleOthersSortCompare: ${multipleOthersSortCompare},
testFormTOMultipleOthersStoreFuture: ${testFormTOMultipleOthersStoreFuture},
testFormTOOneOtherStoreFuture: ${testFormTOOneOtherStoreFuture},
multipleOthersTableItemsRangeStart: ${multipleOthersTableItemsRangeStart},
multipleOthersTableItemsRangeEnd: ${multipleOthersTableItemsRangeEnd},
multipleOthersTablePreviousEnable: ${multipleOthersTablePreviousEnable},
multipleOthersTableNextEnable: ${multipleOthersTableNextEnable},
multipleOthersTablePagingList: ${multipleOthersTablePagingList}
    ''';
  }
}
