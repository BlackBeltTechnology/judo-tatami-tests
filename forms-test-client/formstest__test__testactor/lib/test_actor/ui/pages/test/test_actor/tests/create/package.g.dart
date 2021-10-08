// GENERATED CODE - DO NOT MODIFY BY HAND

part of test_actor.ui.pages.test.test_actor.tests.create;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$TestTestActorTestsCreatePageStore on _TestTestActorTestsCreatePageStore, Store {
  Computed<int> _$multipleOthersTableItemsRangeStartComputed;

  @override
  int get multipleOthersTableItemsRangeStart => (_$multipleOthersTableItemsRangeStartComputed ??=
          Computed<int>(() => super.multipleOthersTableItemsRangeStart, name: '_TestTestActorTestsCreatePageStore.multipleOthersTableItemsRangeStart'))
      .value;
  Computed<int> _$multipleOthersTableItemsRangeEndComputed;

  @override
  int get multipleOthersTableItemsRangeEnd => (_$multipleOthersTableItemsRangeEndComputed ??=
          Computed<int>(() => super.multipleOthersTableItemsRangeEnd, name: '_TestTestActorTestsCreatePageStore.multipleOthersTableItemsRangeEnd'))
      .value;
  Computed<bool> _$multipleOthersTablePreviousEnableComputed;

  @override
  bool get multipleOthersTablePreviousEnable => (_$multipleOthersTablePreviousEnableComputed ??=
          Computed<bool>(() => super.multipleOthersTablePreviousEnable, name: '_TestTestActorTestsCreatePageStore.multipleOthersTablePreviousEnable'))
      .value;
  Computed<bool> _$multipleOthersTableNextEnableComputed;

  @override
  bool get multipleOthersTableNextEnable => (_$multipleOthersTableNextEnableComputed ??=
          Computed<bool>(() => super.multipleOthersTableNextEnable, name: '_TestTestActorTestsCreatePageStore.multipleOthersTableNextEnable'))
      .value;
  Computed<List<TestOtherTOStore>> _$multipleOthersTablePagingListComputed;

  @override
  List<TestOtherTOStore> get multipleOthersTablePagingList => (_$multipleOthersTablePagingListComputed ??=
          Computed<List<TestOtherTOStore>>(() => super.multipleOthersTablePagingList, name: '_TestTestActorTestsCreatePageStore.multipleOthersTablePagingList'))
      .value;

  final _$errorMessageAtom = Atom(name: '_TestTestActorTestsCreatePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_TestTestActorTestsCreatePageStore.targetStore');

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

  final _$validationAttributeErrorMessageMapAtom = Atom(name: '_TestTestActorTestsCreatePageStore.validationAttributeErrorMessageMap');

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

  final _$multipleOthersQueryLimitAtom = Atom(name: '_TestTestActorTestsCreatePageStore.multipleOthersQueryLimit');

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

  final _$multipleOthersTablePageNumberAtom = Atom(name: '_TestTestActorTestsCreatePageStore.multipleOthersTablePageNumber');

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

  final _$oneOtherQueryLimitAtom = Atom(name: '_TestTestActorTestsCreatePageStore.oneOtherQueryLimit');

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

  final _$multipleOthersSortColumnIndexAtom = Atom(name: '_TestTestActorTestsCreatePageStore.multipleOthersSortColumnIndex');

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

  final _$multipleOthersSortColumnNameAtom = Atom(name: '_TestTestActorTestsCreatePageStore.multipleOthersSortColumnName');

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

  final _$multipleOthersSortAscAtom = Atom(name: '_TestTestActorTestsCreatePageStore.multipleOthersSortAsc');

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

  final _$multipleOthersSortCompareAtom = Atom(name: '_TestTestActorTestsCreatePageStore.multipleOthersSortCompare');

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

  final _$testFormTOMultipleOthersStoreFutureAtom = Atom(name: '_TestTestActorTestsCreatePageStore.testFormTOMultipleOthersStoreFuture');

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

  final _$testFormTOOneOtherStoreFutureAtom = Atom(name: '_TestTestActorTestsCreatePageStore.testFormTOOneOtherStoreFuture');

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

  final _$getDefaultsAsyncAction = AsyncAction('_TestTestActorTestsCreatePageStore.getDefaults');

  @override
  Future<TestTestFormTOStore> getDefaults() {
    return _$getDefaultsAsyncAction.run(() => super.getDefaults());
  }

  final _$validateAsyncAction = AsyncAction('_TestTestActorTestsCreatePageStore.validate');

  @override
  Future<TestTestFormTOStore> validate(TestTestFormTOStore targetStore) {
    return _$validateAsyncAction.run(() => super.validate(targetStore));
  }

  final _$_TestTestActorTestsCreatePageStoreActionController = ActionController(name: '_TestTestActorTestsCreatePageStore');

  @override
  void multipleOthersTableNextPage() {
    final _$actionInfo =
        _$_TestTestActorTestsCreatePageStoreActionController.startAction(name: '_TestTestActorTestsCreatePageStore.multipleOthersTableNextPage');
    try {
      return super.multipleOthersTableNextPage();
    } finally {
      _$_TestTestActorTestsCreatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void multipleOthersTablePreviousPage() {
    final _$actionInfo =
        _$_TestTestActorTestsCreatePageStoreActionController.startAction(name: '_TestTestActorTestsCreatePageStore.multipleOthersTablePreviousPage');
    try {
      return super.multipleOthersTablePreviousPage();
    } finally {
      _$_TestTestActorTestsCreatePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void multipleOthersSetSort(
      BuildContext context, String sortColumnName, int sortColumnIndex, bool asc, Comparator<dynamic> sortCompare, TestTestFormTOStore store) {
    final _$actionInfo = _$_TestTestActorTestsCreatePageStoreActionController.startAction(name: '_TestTestActorTestsCreatePageStore.multipleOthersSetSort');
    try {
      return super.multipleOthersSetSort(context, sortColumnName, sortColumnIndex, asc, sortCompare, store);
    } finally {
      _$_TestTestActorTestsCreatePageStoreActionController.endAction(_$actionInfo);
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
