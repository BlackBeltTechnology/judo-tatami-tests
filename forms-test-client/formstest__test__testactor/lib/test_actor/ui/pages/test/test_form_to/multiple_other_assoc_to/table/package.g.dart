// GENERATED CODE - DO NOT MODIFY BY HAND

part of test_actor.ui.pages.test.test_form_to.multiple_other_assoc_to.table;

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic

mixin _$TestTestFormTOMultipleOtherAssocTOTablePageStore on _TestTestFormTOMultipleOtherAssocTOTablePageStore, Store {
  Computed<int> _$getPlusRowSizeComputed;

  @override
  int get getPlusRowSize =>
      (_$getPlusRowSizeComputed ??= Computed<int>(() => super.getPlusRowSize, name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.getPlusRowSize')).value;
  Computed<int> _$pageTableItemsRangeStartComputed;

  @override
  int get pageTableItemsRangeStart => (_$pageTableItemsRangeStartComputed ??=
          Computed<int>(() => super.pageTableItemsRangeStart, name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.pageTableItemsRangeStart'))
      .value;
  Computed<bool> _$previousButtonEnableComputed;

  @override
  bool get previousButtonEnable => (_$previousButtonEnableComputed ??=
          Computed<bool>(() => super.previousButtonEnable, name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.previousButtonEnable'))
      .value;
  Computed<int> _$multipleOtherAssocTOTableForRangeItemsRangeStartComputed;

  @override
  int get multipleOtherAssocTOTableForRangeItemsRangeStart =>
      (_$multipleOtherAssocTOTableForRangeItemsRangeStartComputed ??= Computed<int>(() => super.multipleOtherAssocTOTableForRangeItemsRangeStart,
              name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.multipleOtherAssocTOTableForRangeItemsRangeStart'))
          .value;
  Computed<int> _$multipleOtherAssocTOTableForRangeItemsRangeEndComputed;

  @override
  int get multipleOtherAssocTOTableForRangeItemsRangeEnd =>
      (_$multipleOtherAssocTOTableForRangeItemsRangeEndComputed ??= Computed<int>(() => super.multipleOtherAssocTOTableForRangeItemsRangeEnd,
              name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.multipleOtherAssocTOTableForRangeItemsRangeEnd'))
          .value;
  Computed<bool> _$nextButtonEnableForMultipleOtherAssocTORangeComputed;

  @override
  bool get nextButtonEnableForMultipleOtherAssocTORange =>
      (_$nextButtonEnableForMultipleOtherAssocTORangeComputed ??= Computed<bool>(() => super.nextButtonEnableForMultipleOtherAssocTORange,
              name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.nextButtonEnableForMultipleOtherAssocTORange'))
          .value;
  Computed<bool> _$previousButtonEnableForMultipleOtherAssocTORangeComputed;

  @override
  bool get previousButtonEnableForMultipleOtherAssocTORange =>
      (_$previousButtonEnableForMultipleOtherAssocTORangeComputed ??= Computed<bool>(() => super.previousButtonEnableForMultipleOtherAssocTORange,
              name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.previousButtonEnableForMultipleOtherAssocTORange'))
          .value;

  final _$errorMessageAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.errorMessage');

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

  final _$targetStoreAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.targetStore');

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

  final _$pageMaxColAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.pageMaxCol');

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

  final _$availableFilterListAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.availableFilterList');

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

  final _$multipleOtherAssocTOQueryLimitAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.multipleOtherAssocTOQueryLimit');

  @override
  int get multipleOtherAssocTOQueryLimit {
    _$multipleOtherAssocTOQueryLimitAtom.reportRead();
    return super.multipleOtherAssocTOQueryLimit;
  }

  @override
  set multipleOtherAssocTOQueryLimit(int value) {
    _$multipleOtherAssocTOQueryLimitAtom.reportWrite(value, super.multipleOtherAssocTOQueryLimit, () {
      super.multipleOtherAssocTOQueryLimit = value;
    });
  }

  final _$nextButtonEnableAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.nextButtonEnable');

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

  final _$nextPageCounterAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.nextPageCounter');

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

  final _$nextPageIsEmptyAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.nextPageIsEmpty');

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

  final _$multipleOtherAssocTOSortColumnIndexAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.multipleOtherAssocTOSortColumnIndex');

  @override
  int get multipleOtherAssocTOSortColumnIndex {
    _$multipleOtherAssocTOSortColumnIndexAtom.reportRead();
    return super.multipleOtherAssocTOSortColumnIndex;
  }

  @override
  set multipleOtherAssocTOSortColumnIndex(int value) {
    _$multipleOtherAssocTOSortColumnIndexAtom.reportWrite(value, super.multipleOtherAssocTOSortColumnIndex, () {
      super.multipleOtherAssocTOSortColumnIndex = value;
    });
  }

  final _$multipleOtherAssocTOSortColumnNameAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.multipleOtherAssocTOSortColumnName');

  @override
  String get multipleOtherAssocTOSortColumnName {
    _$multipleOtherAssocTOSortColumnNameAtom.reportRead();
    return super.multipleOtherAssocTOSortColumnName;
  }

  @override
  set multipleOtherAssocTOSortColumnName(String value) {
    _$multipleOtherAssocTOSortColumnNameAtom.reportWrite(value, super.multipleOtherAssocTOSortColumnName, () {
      super.multipleOtherAssocTOSortColumnName = value;
    });
  }

  final _$multipleOtherAssocTOSortAscAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.multipleOtherAssocTOSortAsc');

  @override
  bool get multipleOtherAssocTOSortAsc {
    _$multipleOtherAssocTOSortAscAtom.reportRead();
    return super.multipleOtherAssocTOSortAsc;
  }

  @override
  set multipleOtherAssocTOSortAsc(bool value) {
    _$multipleOtherAssocTOSortAscAtom.reportWrite(value, super.multipleOtherAssocTOSortAsc, () {
      super.multipleOtherAssocTOSortAsc = value;
    });
  }

  final _$testFormTOMultipleOtherAssocTOStoreFutureAtom =
      Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.testFormTOMultipleOtherAssocTOStoreFuture');

  @override
  ObservableFuture<dynamic> get testFormTOMultipleOtherAssocTOStoreFuture {
    _$testFormTOMultipleOtherAssocTOStoreFutureAtom.reportRead();
    return super.testFormTOMultipleOtherAssocTOStoreFuture;
  }

  @override
  set testFormTOMultipleOtherAssocTOStoreFuture(ObservableFuture<dynamic> value) {
    _$testFormTOMultipleOtherAssocTOStoreFutureAtom.reportWrite(value, super.testFormTOMultipleOtherAssocTOStoreFuture, () {
      super.testFormTOMultipleOtherAssocTOStoreFuture = value;
    });
  }

  final _$testFormTOMultipleOtherAssocTOStoreRangeFutureAtom =
      Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.testFormTOMultipleOtherAssocTOStoreRangeFuture');

  @override
  ObservableFuture<dynamic> get testFormTOMultipleOtherAssocTOStoreRangeFuture {
    _$testFormTOMultipleOtherAssocTOStoreRangeFutureAtom.reportRead();
    return super.testFormTOMultipleOtherAssocTOStoreRangeFuture;
  }

  @override
  set testFormTOMultipleOtherAssocTOStoreRangeFuture(ObservableFuture<dynamic> value) {
    _$testFormTOMultipleOtherAssocTOStoreRangeFutureAtom.reportWrite(value, super.testFormTOMultipleOtherAssocTOStoreRangeFuture, () {
      super.testFormTOMultipleOtherAssocTOStoreRangeFuture = value;
    });
  }

  final _$multipleOtherAssocTOSortColumnIndexRangeAtom =
      Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.multipleOtherAssocTOSortColumnIndexRange');

  @override
  int get multipleOtherAssocTOSortColumnIndexRange {
    _$multipleOtherAssocTOSortColumnIndexRangeAtom.reportRead();
    return super.multipleOtherAssocTOSortColumnIndexRange;
  }

  @override
  set multipleOtherAssocTOSortColumnIndexRange(int value) {
    _$multipleOtherAssocTOSortColumnIndexRangeAtom.reportWrite(value, super.multipleOtherAssocTOSortColumnIndexRange, () {
      super.multipleOtherAssocTOSortColumnIndexRange = value;
    });
  }

  final _$multipleOtherAssocTOSortColumnNameRangeAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.multipleOtherAssocTOSortColumnNameRange');

  @override
  String get multipleOtherAssocTOSortColumnNameRange {
    _$multipleOtherAssocTOSortColumnNameRangeAtom.reportRead();
    return super.multipleOtherAssocTOSortColumnNameRange;
  }

  @override
  set multipleOtherAssocTOSortColumnNameRange(String value) {
    _$multipleOtherAssocTOSortColumnNameRangeAtom.reportWrite(value, super.multipleOtherAssocTOSortColumnNameRange, () {
      super.multipleOtherAssocTOSortColumnNameRange = value;
    });
  }

  final _$multipleOtherAssocTOSortAscRangeAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.multipleOtherAssocTOSortAscRange');

  @override
  bool get multipleOtherAssocTOSortAscRange {
    _$multipleOtherAssocTOSortAscRangeAtom.reportRead();
    return super.multipleOtherAssocTOSortAscRange;
  }

  @override
  set multipleOtherAssocTOSortAscRange(bool value) {
    _$multipleOtherAssocTOSortAscRangeAtom.reportWrite(value, super.multipleOtherAssocTOSortAscRange, () {
      super.multipleOtherAssocTOSortAscRange = value;
    });
  }

  final _$multipleOtherAssocTOStoreRangeListAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.multipleOtherAssocTOStoreRangeList');

  @override
  List<TestOtherAssocTOStore> get multipleOtherAssocTOStoreRangeList {
    _$multipleOtherAssocTOStoreRangeListAtom.reportRead();
    return super.multipleOtherAssocTOStoreRangeList;
  }

  @override
  set multipleOtherAssocTOStoreRangeList(List<TestOtherAssocTOStore> value) {
    _$multipleOtherAssocTOStoreRangeListAtom.reportWrite(value, super.multipleOtherAssocTOStoreRangeList, () {
      super.multipleOtherAssocTOStoreRangeList = value;
    });
  }

  final _$nextPageCounterForMultipleOtherAssocTORangeAtom =
      Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.nextPageCounterForMultipleOtherAssocTORange');

  @override
  int get nextPageCounterForMultipleOtherAssocTORange {
    _$nextPageCounterForMultipleOtherAssocTORangeAtom.reportRead();
    return super.nextPageCounterForMultipleOtherAssocTORange;
  }

  @override
  set nextPageCounterForMultipleOtherAssocTORange(int value) {
    _$nextPageCounterForMultipleOtherAssocTORangeAtom.reportWrite(value, super.nextPageCounterForMultipleOtherAssocTORange, () {
      super.nextPageCounterForMultipleOtherAssocTORange = value;
    });
  }

  final _$nextPageIsEmptyForMultipleOtherAssocTORangeAtom =
      Atom(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.nextPageIsEmptyForMultipleOtherAssocTORange');

  @override
  bool get nextPageIsEmptyForMultipleOtherAssocTORange {
    _$nextPageIsEmptyForMultipleOtherAssocTORangeAtom.reportRead();
    return super.nextPageIsEmptyForMultipleOtherAssocTORange;
  }

  @override
  set nextPageIsEmptyForMultipleOtherAssocTORange(bool value) {
    _$nextPageIsEmptyForMultipleOtherAssocTORangeAtom.reportWrite(value, super.nextPageIsEmptyForMultipleOtherAssocTORange, () {
      super.nextPageIsEmptyForMultipleOtherAssocTORange = value;
    });
  }

  final _$createMultipleOtherAssocTOAsyncAction = AsyncAction('_TestTestFormTOMultipleOtherAssocTOTablePageStore.createMultipleOtherAssocTO');

  @override
  Future<TestOtherAssocTOStore> createMultipleOtherAssocTO(TestTestFormTOStore ownerStore, TestOtherAssocTOStore targetStore) {
    return _$createMultipleOtherAssocTOAsyncAction.run(() => super.createMultipleOtherAssocTO(ownerStore, targetStore));
  }

  final _$addMultipleOtherAssocTOAsyncAction = AsyncAction('_TestTestFormTOMultipleOtherAssocTOTablePageStore.addMultipleOtherAssocTO');

  @override
  Future<List<TestOtherAssocTOStore>> addMultipleOtherAssocTO(TestTestFormTOStore ownerStore, List<TestOtherAssocTOStore> selectedStore) {
    return _$addMultipleOtherAssocTOAsyncAction.run(() => super.addMultipleOtherAssocTO(ownerStore, selectedStore));
  }

  final _$removeMultipleOtherAssocTOAsyncAction = AsyncAction('_TestTestFormTOMultipleOtherAssocTOTablePageStore.removeMultipleOtherAssocTO');

  @override
  Future<void> removeMultipleOtherAssocTO(TestTestFormTOStore ownerStore, TestOtherAssocTOStore selectedStore) {
    return _$removeMultipleOtherAssocTOAsyncAction.run(() => super.removeMultipleOtherAssocTO(ownerStore, selectedStore));
  }

  final _$getMultipleOtherAssocTOAsyncAction = AsyncAction('_TestTestFormTOMultipleOtherAssocTOTablePageStore.getMultipleOtherAssocTO');

  @override
  Future<List<TestOtherAssocTOStore>> getMultipleOtherAssocTO(TestTestFormTOStore ownerStore, {int queryLimit, bool isNext}) {
    return _$getMultipleOtherAssocTOAsyncAction.run(() => super.getMultipleOtherAssocTO(ownerStore, queryLimit: queryLimit, isNext: isNext));
  }

  final _$getRangeForMultipleOtherAssocTOAsyncAction = AsyncAction('_TestTestFormTOMultipleOtherAssocTOTablePageStore.getRangeForMultipleOtherAssocTO');

  @override
  Future<List<TestOtherAssocTOStore>> getRangeForMultipleOtherAssocTO(TestTestFormTOStore ownerStore,
      {List<FilterStore> filterStoreList, int queryLimit, String mask, bool isNext}) {
    return _$getRangeForMultipleOtherAssocTOAsyncAction
        .run(() => super.getRangeForMultipleOtherAssocTO(ownerStore, filterStoreList: filterStoreList, queryLimit: queryLimit, mask: mask, isNext: isNext));
  }

  final _$setMultipleOtherAssocTOAsyncAction = AsyncAction('_TestTestFormTOMultipleOtherAssocTOTablePageStore.setMultipleOtherAssocTO');

  @override
  Future<void> setMultipleOtherAssocTO(TestTestFormTOStore ownerStore, List<TestOtherAssocTOStore> selectedStore) {
    return _$setMultipleOtherAssocTOAsyncAction.run(() => super.setMultipleOtherAssocTO(ownerStore, selectedStore));
  }

  final _$deleteOtherAssocTOAsyncAction = AsyncAction('_TestTestFormTOMultipleOtherAssocTOTablePageStore.deleteOtherAssocTO');

  @override
  Future<void> deleteOtherAssocTO(TestOtherAssocTOStore targetStore, TestTestFormTOStore ownerStore) {
    return _$deleteOtherAssocTOAsyncAction.run(() => super.deleteOtherAssocTO(targetStore, ownerStore));
  }

  final _$updateOtherAssocTOAsyncAction = AsyncAction('_TestTestFormTOMultipleOtherAssocTOTablePageStore.updateOtherAssocTO');

  @override
  Future<void> updateOtherAssocTO(TestTestFormTOStore ownerStore, TestOtherAssocTOStore newTargetStore) {
    return _$updateOtherAssocTOAsyncAction.run(() => super.updateOtherAssocTO(ownerStore, newTargetStore));
  }

  final _$_TestTestFormTOMultipleOtherAssocTOTablePageStoreActionController = ActionController(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore');

  @override
  void setPageMaxCol(int maxCol) {
    final _$actionInfo = _$_TestTestFormTOMultipleOtherAssocTOTablePageStoreActionController.startAction(
        name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.setPageMaxCol');
    try {
      return super.setPageMaxCol(maxCol);
    } finally {
      _$_TestTestFormTOMultipleOtherAssocTOTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo =
        _$_TestTestFormTOMultipleOtherAssocTOTablePageStoreActionController.startAction(name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_TestTestFormTOMultipleOtherAssocTOTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setMultipleOtherAssocTOQueryLimit(double queryLimit) {
    final _$actionInfo = _$_TestTestFormTOMultipleOtherAssocTOTablePageStoreActionController.startAction(
        name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.setMultipleOtherAssocTOQueryLimit');
    try {
      return super.setMultipleOtherAssocTOQueryLimit(queryLimit);
    } finally {
      _$_TestTestFormTOMultipleOtherAssocTOTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void multipleOtherAssocTOSetSort(TestTestFormTOStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc) {
    final _$actionInfo = _$_TestTestFormTOMultipleOtherAssocTOTablePageStoreActionController.startAction(
        name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.multipleOtherAssocTOSetSort');
    try {
      return super.multipleOtherAssocTOSetSort(ownerStore, context, sortColumnName, sortColumnIndex, asc);
    } finally {
      _$_TestTestFormTOMultipleOtherAssocTOTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void multipleOtherAssocTOSetSortRange(TestTestFormTOStore ownerStore, BuildContext context, String sortColumnName, int sortColumnIndex, bool asc,
      {List<FilterStore> filterStoreList, String mask}) {
    final _$actionInfo = _$_TestTestFormTOMultipleOtherAssocTOTablePageStoreActionController.startAction(
        name: '_TestTestFormTOMultipleOtherAssocTOTablePageStore.multipleOtherAssocTOSetSortRange');
    try {
      return super.multipleOtherAssocTOSetSortRange(ownerStore, context, sortColumnName, sortColumnIndex, asc, filterStoreList: filterStoreList, mask: mask);
    } finally {
      _$_TestTestFormTOMultipleOtherAssocTOTablePageStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
errorMessage: ${errorMessage},
targetStore: ${targetStore},
pageMaxCol: ${pageMaxCol},
availableFilterList: ${availableFilterList},
multipleOtherAssocTOQueryLimit: ${multipleOtherAssocTOQueryLimit},
nextButtonEnable: ${nextButtonEnable},
nextPageCounter: ${nextPageCounter},
nextPageIsEmpty: ${nextPageIsEmpty},
multipleOtherAssocTOSortColumnIndex: ${multipleOtherAssocTOSortColumnIndex},
multipleOtherAssocTOSortColumnName: ${multipleOtherAssocTOSortColumnName},
multipleOtherAssocTOSortAsc: ${multipleOtherAssocTOSortAsc},
testFormTOMultipleOtherAssocTOStoreFuture: ${testFormTOMultipleOtherAssocTOStoreFuture},
testFormTOMultipleOtherAssocTOStoreRangeFuture: ${testFormTOMultipleOtherAssocTOStoreRangeFuture},
multipleOtherAssocTOSortColumnIndexRange: ${multipleOtherAssocTOSortColumnIndexRange},
multipleOtherAssocTOSortColumnNameRange: ${multipleOtherAssocTOSortColumnNameRange},
multipleOtherAssocTOSortAscRange: ${multipleOtherAssocTOSortAscRange},
multipleOtherAssocTOStoreRangeList: ${multipleOtherAssocTOStoreRangeList},
nextPageCounterForMultipleOtherAssocTORange: ${nextPageCounterForMultipleOtherAssocTORange},
nextPageIsEmptyForMultipleOtherAssocTORange: ${nextPageIsEmptyForMultipleOtherAssocTORange},
getPlusRowSize: ${getPlusRowSize},
pageTableItemsRangeStart: ${pageTableItemsRangeStart},
previousButtonEnable: ${previousButtonEnable},
multipleOtherAssocTOTableForRangeItemsRangeStart: ${multipleOtherAssocTOTableForRangeItemsRangeStart},
multipleOtherAssocTOTableForRangeItemsRangeEnd: ${multipleOtherAssocTOTableForRangeItemsRangeEnd},
nextButtonEnableForMultipleOtherAssocTORange: ${nextButtonEnableForMultipleOtherAssocTORange},
previousButtonEnableForMultipleOtherAssocTORange: ${previousButtonEnableForMultipleOtherAssocTORange}
    ''';
  }
}

mixin _$TestTestFormTOMultipleOtherAssocTOTableDialogStore on _TestTestFormTOMultipleOtherAssocTOTableDialogStore, Store {
  Computed<double> _$getInputWidgetsHeightComputed;

  @override
  double get getInputWidgetsHeight => (_$getInputWidgetsHeightComputed ??=
          Computed<double>(() => super.getInputWidgetsHeight, name: '_TestTestFormTOMultipleOtherAssocTOTableDialogStore.getInputWidgetsHeight'))
      .value;
  Computed<bool> _$searchButtonEnabledComputed;

  @override
  bool get searchButtonEnabled => (_$searchButtonEnabledComputed ??=
          Computed<bool>(() => super.searchButtonEnabled, name: '_TestTestFormTOMultipleOtherAssocTOTableDialogStore.searchButtonEnabled'))
      .value;
  Computed<double> _$filterWidgetsColumnHeightComputed;

  @override
  double get filterWidgetsColumnHeight => (_$filterWidgetsColumnHeightComputed ??=
          Computed<double>(() => super.filterWidgetsColumnHeight, name: '_TestTestFormTOMultipleOtherAssocTOTableDialogStore.filterWidgetsColumnHeight'))
      .value;

  final _$availableFilterListAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOTableDialogStore.availableFilterList');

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

  final _$numberOfColumnsAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOTableDialogStore.numberOfColumns');

  @override
  int get numberOfColumns {
    _$numberOfColumnsAtom.reportRead();
    return super.numberOfColumns;
  }

  @override
  set numberOfColumns(int value) {
    _$numberOfColumnsAtom.reportWrite(value, super.numberOfColumns, () {
      super.numberOfColumns = value;
    });
  }

  final _$numberOfColumnsAfterFilterHorizontalAtom = Atom(name: '_TestTestFormTOMultipleOtherAssocTOTableDialogStore.numberOfColumnsAfterFilterHorizontal');

  @override
  int get numberOfColumnsAfterFilterHorizontal {
    _$numberOfColumnsAfterFilterHorizontalAtom.reportRead();
    return super.numberOfColumnsAfterFilterHorizontal;
  }

  @override
  set numberOfColumnsAfterFilterHorizontal(int value) {
    _$numberOfColumnsAfterFilterHorizontalAtom.reportWrite(value, super.numberOfColumnsAfterFilterHorizontal, () {
      super.numberOfColumnsAfterFilterHorizontal = value;
    });
  }

  final _$_TestTestFormTOMultipleOtherAssocTOTableDialogStoreActionController = ActionController(name: '_TestTestFormTOMultipleOtherAssocTOTableDialogStore');

  @override
  void addNewFilter(FilterStore newFilterStore) {
    final _$actionInfo = _$_TestTestFormTOMultipleOtherAssocTOTableDialogStoreActionController.startAction(
        name: '_TestTestFormTOMultipleOtherAssocTOTableDialogStore.addNewFilter');
    try {
      return super.addNewFilter(newFilterStore);
    } finally {
      _$_TestTestFormTOMultipleOtherAssocTOTableDialogStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
availableFilterList: ${availableFilterList},
numberOfColumns: ${numberOfColumns},
numberOfColumnsAfterFilterHorizontal: ${numberOfColumnsAfterFilterHorizontal},
getInputWidgetsHeight: ${getInputWidgetsHeight},
searchButtonEnabled: ${searchButtonEnabled},
filterWidgetsColumnHeight: ${filterWidgetsColumnHeight}
    ''';
  }
}
